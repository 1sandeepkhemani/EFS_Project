using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Newtonsoft.Json;
using Org.BouncyCastle.Crypto.Digests;
using System.IO;

namespace employeefeedback
{
    public partial class EmployeeDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
          FunctionFile.PageLoad(Response, Session);

            if (!IsPostBack)
            {
              
                    int empId = Convert.ToInt32(Session["EmployeeID"]);
                    LoadDashboard(empId);
                LoadFeedbackChart(empId);  

            }
        }

        private void LoadDashboard(int empId)
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT e.EmployeeID, e.Name, e.Photo, e.Role,
                           ISNULL(f.TotalFeedback, 0) AS TotalFeedback,
                           ISNULL(f.AverageRating, 0) AS AverageRating
                    FROM Employee e
                    LEFT JOIN 
                    (
                        SELECT EmployeeID, COUNT(*) AS TotalFeedback, AVG(CAST(Rating AS FLOAT)) AS AverageRating
                        FROM Feedback
                        GROUP BY EmployeeID
                    ) f ON e.EmployeeID = f.EmployeeID
                    WHERE e.Active = 1 AND e.Role = 2 AND e.EmployeeID = @EmployeeID
                    ORDER BY e.EmployeeID";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@EmployeeID", empId);

                    conn.Open();

                    DataTable dt = new DataTable();
                    new SqlDataAdapter(cmd).Fill(dt);

                    dt.Columns.Add("RoleName", typeof(string));
                    foreach (DataRow row in dt.Rows)
                    {
                        int roleId = Convert.ToInt32(row["Role"]);
                        row["RoleName"] = FunctionFile.GetRoleNameById(roleId); // Convert RoleID to RoleName

                        // Handle missing or invalid photo
                        string photoPath = row["Photo"] != DBNull.Value ? row["Photo"].ToString() : "";
                        string serverPhotoPath = Server.MapPath("~/" + photoPath.TrimStart('~', '/'));

                        if (string.IsNullOrEmpty(photoPath) || !File.Exists(serverPhotoPath))
                        {
                            row["Photo"] = "Images/Employees/userimage5.png"; // Default image path
                        }
                    }

                    rptDashboard.DataSource = dt;
                    rptDashboard.DataBind();
                }
            }
        }



        private void LoadFeedbackChart(int empId)
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;

            // Step 1: Get feedback count and average per day
            DataTable summaryTable = new DataTable();
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = @"
            SELECT 
                CONVERT(Date, FeedbackDate) AS FeedbackDate, 
                COUNT(*) AS FeedbackCount,
                AVG(CAST(Rating AS FLOAT)) AS AverageRating
            FROM Feedback 
            WHERE EmployeeID = @EmployeeID
            GROUP BY CONVERT(Date, FeedbackDate)
            ORDER BY FeedbackDate";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@EmployeeID", empId);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    da.Fill(summaryTable);
                }
            }

            if (summaryTable.Rows.Count == 0)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "NoFeedback", "alert('No feedback data available for this employee.');", true);
                return;
            }

            // Prepare chart labels and datasets
            var labels = summaryTable.AsEnumerable()
                .Select(row => Convert.ToDateTime(row["FeedbackDate"]).ToString("dd-MM-yyyy"))
                .ToArray();

            var totalCounts = summaryTable.AsEnumerable()
                .Select(row => Convert.ToInt32(row["FeedbackCount"]))
                .ToArray();

            var avgRatings = summaryTable.AsEnumerable()
                .Select(row => Math.Round(Convert.ToDouble(row["AverageRating"]), 2))
                .ToArray();

            // Step 2: Get detailed ratings with customer names for each date
            DataTable rawRatingsTable = new DataTable();
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string detailQuery = @"
            SELECT 
                CONVERT(Date, FeedbackDate) AS FeedbackDate, 
                Rating, 
                CustomerName 
            FROM Feedback 
            WHERE EmployeeID = @EmployeeID 
            ORDER BY FeedbackDate";

                using (SqlCommand cmd = new SqlCommand(detailQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@EmployeeID", empId);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    da.Fill(rawRatingsTable);
                }
            }

            // Group by date with rating and customer name
            var ratingDetails = rawRatingsTable.AsEnumerable()
                .GroupBy(row => Convert.ToDateTime(row["FeedbackDate"]).ToString("dd-MM-yyyy"))
                .ToDictionary(
                    g => g.Key,
                    g => g.Select(row => new
                    {
                        Rating = row["Rating"].ToString(),
                        CustomerName = row["CustomerName"].ToString()
                    }).ToList()
                );

            // Serialize everything
            string labelsJson = JsonConvert.SerializeObject(labels);
            string countsJson = JsonConvert.SerializeObject(totalCounts);
            string avgRatingsJson = JsonConvert.SerializeObject(avgRatings);
            string ratingDetailsJson = JsonConvert.SerializeObject(ratingDetails);

            // Combine and render chart via JS
            string script = $"renderChart({labelsJson}, {countsJson}, {avgRatingsJson}, {ratingDetailsJson}, {empId});";
            ClientScript.RegisterStartupScript(this.GetType(), "RenderChart", script, true);
        }


    }
}