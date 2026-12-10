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
                if (Int32.TryParse(Request.QueryString["empId"], out empId))
                {
                    LoadEmployeeFeedback(empId);
                  
                    
                }

                string userRole = Session["Role"]?.ToString();


                if (userRole == "Admin")
                {
                    EmployeeName.NavigateUrl = $"EmployeeDetail.aspx?empId={empId}";
                }
                else
                {
                   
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

                // SL No (Serial Number)
                Response.Write((i + 1) + ",");

                // Customer Name
                string customerName = row.Cells[1].Text.Trim(); // Prevent issues with commas
                Response.Write(customerName + ",");

                // Mobile No
                string mobileNo = row.Cells[2].Text.Trim();
                Response.Write(mobileNo + ",");

                // Extract Rating from the TemplateField (Using JavaScript rendered text)
                string Rating = gvFeedback.DataKeys[i].Values["Rating"].ToString();
                Response.Write(Rating + ",");

                // Comments
                string comments = row.Cells[4].Text.Trim();
                Response.Write(comments+ ",");

                // Date
                string feedbackDate = row.Cells[5].Text.Trim();
                Response.Write(feedbackDate);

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

        protected void btnSearch_Click(object sender, EventArgs e)
        {
           LoadGrid(Convert.ToInt32(Request.QueryString["empId"]), txtSearch.Text);
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadGrid(Convert.ToInt32(Request.QueryString["empId"]), txtSearch.Text);
        }
    }
}