using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;

namespace employeefeedback
{
    public partial class EmployeeFeedbackDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            FunctionFile.PageLoad(Response, Session);

            if (!IsPostBack)
            {
                int empId = 0;
                if (!Int32.TryParse(Request.QueryString["empId"], out empId))
                {
                    Response.Redirect("ErrorPage.aspx", true);
                    return;
                }

                string userRole = Session["Role"]?.ToString();
                int sessionEmpId = Convert.ToInt32(Session["EmployeeID"]);
                if (!string.Equals(userRole, "Admin", StringComparison.OrdinalIgnoreCase) && empId != sessionEmpId)
                {
                    Response.Redirect("EmployeeDashboard.aspx", true);
                    return;
                }

                LoadEmployeeFeedback(empId);

                if (string.Equals(userRole, "Admin", StringComparison.OrdinalIgnoreCase))
                {
                    EmployeeName.NavigateUrl = $"EmployeeDetail.aspx?empId={empId}";
                }
            }
        }

        private void LoadEmployeeFeedback(int empId)
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Validate if Employee ID exists
                string empQuery = "SELECT Name FROM Employee WHERE EmployeeID = @EmployeeID";
                using (SqlCommand cmdEmp = new SqlCommand(empQuery, conn))
                {
                    cmdEmp.Parameters.AddWithValue("@EmployeeID", empId);
                    object result = cmdEmp.ExecuteScalar();

                    if (result == null) // Employee ID not found
                    {
                        Response.Redirect("ErrorPage.aspx");
                        return;
                    }

                    EmployeeName.Text = result.ToString();

                }

                // Get feedback for the employee
                using (SqlCommand cmd = new SqlCommand("SELECT CustomerName, CustomerMobile,  Rating, Comments, FeedbackDate FROM Feedback WHERE EmployeeID = @EmployeeID ORDER BY FeedbackDate DESC", conn))
                {
                    cmd.Parameters.AddWithValue("@EmployeeID", empId);
                    DataTable dt = new DataTable();
                    new SqlDataAdapter(cmd).Fill(dt);
                    gvFeedback.DataSource = dt;
                    gvFeedback.DataBind();
                }
            }
        }



        protected void gvFeedback_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void btnDownloadExcel_Click(object sender, EventArgs e)
        {

            Response.Clear();
            Response.Buffer = true;
            Response.ContentType = "text/csv";
            Response.AddHeader("content-disposition", "attachment;filename=FeedbackData.csv");
           

            // Write CSV Header
            Response.Write("Sl No,Customer Name,Mobile No,Rating,Comments,Date\n");

            // Loop through GridView rows and extract data
            for (int i = 0; i < gvFeedback.Rows.Count; i++)
            {
                GridViewRow row = gvFeedback.Rows[i];

                Response.Write((i + 1) + ",");
                Response.Write(FunctionFile.EscapeCsvField(row.Cells[1].Text) + ",");
                Response.Write(FunctionFile.EscapeCsvField(row.Cells[2].Text) + ",");
                string Rating = gvFeedback.DataKeys[i].Values["Rating"].ToString();
                Response.Write(FunctionFile.EscapeCsvField(Rating) + ",");
                Response.Write(FunctionFile.EscapeCsvField(row.Cells[4].Text) + ",");
                Response.Write(FunctionFile.EscapeCsvField(row.Cells[5].Text));
                Response.Write("\n");

            }

            Response.End();
        }

        private void LoadGrid(int empId, string search ="")
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Validate Employee ID
                string empQuery = "SELECT Name FROM Employee WHERE EmployeeID = @EmployeeID";
                using (SqlCommand cmdEmp = new SqlCommand(empQuery, conn))
                {
                    cmdEmp.Parameters.AddWithValue("@EmployeeID", empId);
                    object result = cmdEmp.ExecuteScalar();

                    if (result == null)
                    {
                        Response.Redirect("ErrorPage.aspx");
                        return;
                    }

                    EmployeeName.Text = result.ToString();
                }

                // Get filtered feedback
                string feedbackQuery = @"
                    SELECT CustomerName, CustomerMobile, Rating, Comments, FeedbackDate 
                    FROM Feedback 
                    WHERE EmployeeID = @EmployeeID 
                      AND (@Search = '' 
                           OR CustomerName LIKE '%' + @Search + '%' 
                           OR CustomerMobile LIKE '%' + @Search + '%'
                           OR Comments LIKE '%' + @Search + '%' 
                           OR CAST(Rating AS VARCHAR) LIKE '%' + @Search + '%'
                           OR CONVERT(VARCHAR, FeedbackDate, 120) LIKE '%' + @Search + '%')
                    ORDER BY FeedbackDate DESC";

                using (SqlCommand cmd = new SqlCommand(feedbackQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@EmployeeID", empId);
                    cmd.Parameters.AddWithValue("@Search", search);

                    DataTable dt = new DataTable();
                    new SqlDataAdapter(cmd).Fill(dt);
                    gvFeedback.DataSource = dt;
                    gvFeedback.DataBind();
                }
            }
        }

        private bool TryGetAuthorizedEmpId(out int empId)
        {
            empId = 0;
            if (!Int32.TryParse(Request.QueryString["empId"], out empId))
            {
                return false;
            }

            string userRole = Session["Role"]?.ToString();
            int sessionEmpId = Convert.ToInt32(Session["EmployeeID"]);
            return string.Equals(userRole, "Admin", StringComparison.OrdinalIgnoreCase) || empId == sessionEmpId;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (TryGetAuthorizedEmpId(out int empId))
            {
                LoadGrid(empId, txtSearch.Text);
            }
            else
            {
                Response.Redirect("EmployeeDashboard.aspx", true);
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            if (TryGetAuthorizedEmpId(out int empId))
            {
                LoadGrid(empId, txtSearch.Text);
            }
            else
            {
                Response.Redirect("EmployeeDashboard.aspx", true);
            }
        }
    }
}