using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Windows.Controls;
using Newtonsoft.Json;
using System.Web.Services;
using System.Collections.Generic;

namespace employeefeedback
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

         FunctionFile.PageLoad(Response, Session);

            if (!IsPostBack)
            { 

                LoadDashboard();
                
            }
        }

        private void LoadDashboard()
        {
            
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {

                string query = @"
                            SELECT e.EmployeeID, e.Name, e.Role, e.Active, e.CreatedAt, e.UpdateAt,
                                   ISNULL(f.TotalFeedback, 0) AS TotalFeedback,
                                   ISNULL(f.AverageRating, 0) AS AverageRating,
                                   CASE 
                                        WHEN e.Active = 1 THEN 
                                            CASE 
                                                WHEN DATEDIFF(DAY, e.CreatedAt, GETDATE()) = 0 THEN 'Today' 
                                                WHEN DATEDIFF(DAY, e.CreatedAt, GETDATE()) = 1 THEN 'Yesterday' 
                                                ELSE CAST(DATEDIFF(DAY, e.CreatedAt, GETDATE()) AS VARCHAR) + ' Days' 
                                            END
                                        ELSE       
                                                CAST(DATEDIFF(DAY, e.CreatedAt, e.UpdateAt) AS VARCHAR) + ' Days'
                                   END AS Duration
                            FROM Employee e
                            LEFT JOIN 
                            (
                                SELECT EmployeeID, COUNT(*) AS TotalFeedback, ROUND(AVG(CAST(Rating AS FLOAT)), 1) AS AverageRating
                                FROM Feedback
                                GROUP BY EmployeeID
                            ) f ON e.EmployeeID = f.EmployeeID
                            WHERE e.Role = 2
                            ORDER BY e.EmployeeID";



                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    DataTable dt = new DataTable();
                    new SqlDataAdapter(cmd).Fill(dt);

                    
                    dt.Columns.Add("Status", typeof(string));
                    dt.Columns.Add("RoleName", typeof(string));
                    foreach (DataRow row in dt.Rows)
                    {
                        row["Status"] = (Convert.ToInt32(row["Active"]) == 1) ? "Current" : "Previous";
                        int roleId = Convert.ToInt32(row["Role"]);
                        row["RoleName"] = FunctionFile.GetRoleNameById(roleId); // Convert RoleID to RoleName

                    }

                   
                    gvDashboard.DataSource = dt;
                    gvDashboard.DataBind();
                }
            }
        }

        protected void gvDashboard_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                
                e.Row.Cells[5].Text = DataBinder.Eval(e.Row.DataItem, "Duration").ToString();
            }
        }

        protected void btnDownloadExcel_Click(object sender, EventArgs e)
        {
           
            Response.Clear();
            Response.Buffer = true;
            Response.ContentType = "application/csv";
            Response.AddHeader("content-disposition", "attachment;filename=EmployeeFeedbackRating.csv");

           
            Response.Write("SL No,Employee ID ,Employee Name,Role,Status,Duration,Rating\n");

           
            for (int i = 0; i < gvDashboard.Rows.Count; i++)
            {
                GridViewRow row = gvDashboard.Rows[i];

              
                Response.Write((i + 1) + ",");

                string employeeid = row.Cells[1].Text.Trim();
                Response.Write(employeeid + ",");

                string employeeName = ((HyperLink)row.Cells[2].Controls[0]).Text;  
                Response.Write(employeeName + ",");

               
                string role = row.Cells[3].Text;
                Response.Write(role + ",");

               
                string status = row.Cells[4].Text;
                Response.Write(status + ",");

                
                string duration = row.Cells[5].Text;
                Response.Write(duration + ",");


          
                string averageRating = gvDashboard.DataKeys[i].Values["AverageRating"].ToString();
                string totalFeedback = gvDashboard.DataKeys[i].Values["TotalFeedback"].ToString();

              
                string formattedRating = $"{averageRating}|{totalFeedback}";
                Response.Write(formattedRating);

                Response.Write("\n"); 
            }

            Response.End(); 
        }

        private void LoadGrid(string search = "")
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
            SELECT e.EmployeeID, e.Name, e.Role, e.Active, e.CreatedAt, e.UpdateAt,
                   ISNULL(f.TotalFeedback, 0) AS TotalFeedback,
                   ISNULL(f.AverageRating, 0) AS AverageRating,
                   CASE 
                        WHEN e.Active = 1 THEN 
                            CASE 
                                WHEN DATEDIFF(DAY, e.CreatedAt, GETDATE()) = 0 THEN 'Today' 
                                WHEN DATEDIFF(DAY, e.CreatedAt, GETDATE()) = 1 THEN 'Yesterday' 
                                ELSE CAST(DATEDIFF(DAY, e.CreatedAt, GETDATE()) AS VARCHAR) + ' Days' 
                            END
                        ELSE       
                            CAST(DATEDIFF(DAY, e.CreatedAt, ISNULL(e.UpdateAt, GETDATE())) AS VARCHAR) + ' Days'
                   END AS Duration
            FROM Employee e
            LEFT JOIN 
            (
                SELECT EmployeeID, COUNT(*) AS TotalFeedback, ROUND(AVG(CAST(Rating AS FLOAT)), 1) AS AverageRating
                FROM Feedback
                GROUP BY EmployeeID
            ) f ON e.EmployeeID = f.EmployeeID
            WHERE e.Role = 2
              AND (@search = '' OR 
                   CAST(e.EmployeeID AS VARCHAR) LIKE '%' + @search + '%' OR 
                   e.Name LIKE '%' + @search + '%' OR 
                   CAST(e.Role AS VARCHAR) LIKE '%' + @search + '%' OR
                   e.Mobile LIKE '%' + @search + '%' OR 
                   (CASE WHEN e.Active = 1 THEN 'Current' ELSE 'Previous' END) LIKE '%' + @search + '%' OR
                   CAST(ISNULL(f.AverageRating, 0) AS VARCHAR) LIKE '%' + @search + '%' OR 
                   CAST(ISNULL(f.TotalFeedback, 0) AS VARCHAR) LIKE '%' + @search + '%')
            ORDER BY e.EmployeeID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@search", search);

                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);

                        dt.Columns.Add("Status", typeof(string));
                        dt.Columns.Add("RoleName", typeof(string));

                        foreach (DataRow row in dt.Rows)
                        {
                            row["Status"] = (Convert.ToInt32(row["Active"]) == 1) ? "Current" : "Previous";
                            int roleId = Convert.ToInt32(row["Role"]);
                            row["RoleName"] = FunctionFile.GetRoleNameById(roleId);
                        }

                        gvDashboard.DataSource = dt;
                        gvDashboard.DataBind();
                    }
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadGrid(txtSearch.Text.Trim());
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadGrid(txtSearch.Text.Trim());
        }


    }
}
