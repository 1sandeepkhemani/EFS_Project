using System;
using System.Data;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace employeefeedback
{
    public partial class CurrentContactList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            FunctionFile.RequireAdmin(Response, Session);

            if (!IsPostBack)
            {
                LoadContacts();
            }
        }

        private void LoadContacts()
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT Id, Name, Mobile, Email, Comments, Date
                    FROM Contact 
                    WHERE Active = 1 
                    ORDER BY Date DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    DataTable dt = new DataTable();
                    new SqlDataAdapter(cmd).Fill(dt);
                    gvContacts.DataSource = dt;
                    gvContacts.DataBind();
                }
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            int Id = Convert.ToInt32(btn.CommandArgument);

            string updatedBy = Session["UserName"]?.ToString() ?? "Unknown";

            SoftDeleteContact(Id, updatedBy);
            LoadContacts();
        }

        private void SoftDeleteContact(int Id, string updatedBy)
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = @"
                    UPDATE Contact 
                    SET Active = 0, UpdatedBy = @UpdatedBy, UpdatedAt = GETDATE() 
                    WHERE Id = @Id";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Id", Id);
                    cmd.Parameters.AddWithValue("@UpdatedBy", updatedBy);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void btnDownloadExcel_Click(object sender, EventArgs e)
        {
            Response.Clear();
            Response.Buffer = true;
            Response.ContentType = "text/csv";
            Response.AddHeader("content-disposition", "attachment;filename=CurrentContactData.csv");

            Response.Write("Sl No,Name,Mobile,Email,Comments,Date\n");

            for (int i = 0; i < gvContacts.Rows.Count; i++)
            {
                GridViewRow row = gvContacts.Rows[i];
                Response.Write((i + 1) + ",");

                for (int j = 2; j < row.Cells.Count; j++) // Skip hidden ID column (index 0)
                {
                    string cellText = FunctionFile.EscapeCsvField(row.Cells[j].Text);
                    Response.Write(cellText + (j < row.Cells.Count - 1 ? "," : ""));
                }

                Response.Write("\n");
            }

            Response.End();
        }

        private void LoadGrid(string search = "")
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"
            SELECT Id, Name, Mobile, Email, Comments, Date 
            FROM Contact
            WHERE Active = 1 AND (
                @search = '' OR 
                Name LIKE '%' + @search + '%' OR 
                Mobile LIKE '%' + @search + '%' OR 
                Email LIKE '%' + @search + '%' OR 
                Comments LIKE '%' + @search + '%' OR
                CONVERT(VARCHAR, Date, 120) LIKE '%' + @search + '%'
            )
            ORDER BY Date DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@search", search);
                    conn.Open();
                    DataTable dt = new DataTable();
                    new SqlDataAdapter(cmd).Fill(dt);
                    gvContacts.DataSource = dt;
                    gvContacts.DataBind();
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
