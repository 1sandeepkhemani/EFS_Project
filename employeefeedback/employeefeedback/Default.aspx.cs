using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace employeefeedback
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Prevent browser caching
            Response.Cache.SetExpires(DateTime.Now.AddSeconds(-1));
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.AppendHeader("Pragma", "no-cache");
            Response.AppendHeader("Cache-Control", "no-cache, no-store, must-revalidate, private, max-age=0");
            Response.AppendHeader("Expires", "0");

            if (!IsPostBack)
            {
                // If user already logged in, redirect to appropriate dashboard
                if (Session["UserName"] != null && Session["Role"] != null)
                {
                    string role = Session["Role"].ToString();
                    int empId = Convert.ToInt32(Session["EmployeeID"]);

                    if (role == "Admin")
                    {
                        Response.Redirect("Dashboard.aspx");
                    }
                    else if (role == "Employee")
                    {
                        Response.Redirect("EmployeeDashboard.aspx?EmployeeID=" + empId);
                    }
                }

                lblMessage.Text = "";
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Username and Password are required!";
                return;
            }

            string hashedPassword = FunctionFile.HashPassword(password);
            string connString = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();

                string query = "SELECT EmployeeID, UserName, Password, Role, Active FROM Employee WHERE UserName = @UserName";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserName", username);

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        string storedPasswordHash = reader["Password"].ToString();
                        int roleId = Convert.ToInt32(reader["Role"]);
                        int active = Convert.ToInt32(reader["Active"]);
                        int empId = Convert.ToInt32(reader["EmployeeID"]);

                        if (storedPasswordHash == hashedPassword)
                        {
                            if (active == 0)
                            {
                                lblMessage.Text = "Your account is deactivated.";
                                return;
                            }

                            string roleName = FunctionFile.GetRoleNameById(roleId);

                            if (roleName != "Admin" && roleName != "Employee")
                            {
                                lblMessage.Text = "Invalid user role configuration.";
                                return;
                            }

                            // Save to session
                            Session["UserName"] = username;
                            Session["Role"] = roleName;
                            Session["EmployeeID"] = empId;

                            // Redirect based on role
                            if (roleName == "Admin")
                            {
                                Response.Redirect("Dashboard.aspx", false);
                            }
                            else
                            {
                                Response.Redirect("EmployeeDashboard.aspx?EmployeeID=" + empId, false);
                            }
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        else
                        {
                            lblMessage.Text = "Invalid username or password.";
                        }
                    }
                    else
                    {
                        lblMessage.Text = "Invalid username or password.";
                    }
                }
            }
        }

        private void Refresh()
        {
            txtUsername.Text = "";
            txtPassword.Text = "";
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Read form inputs
            string name = txtName.Text.Trim();
            string mobile = txtMobile.Text.Trim();
            string email = txtEmail.Text.Trim();
            string comments = txtComments.Text.Trim();

            // Get current UTC time
            DateTime utcTime = DateTime.UtcNow;

            // Convert UTC to IST
            TimeZoneInfo istTimeZone = TimeZoneInfo.FindSystemTimeZoneById("India Standard Time");
            DateTime istTime = TimeZoneInfo.ConvertTimeFromUtc(utcTime, istTimeZone);

            string istTimeFormatted = istTime.ToString("yyyy-MM-dd HH:mm:ss");

            // Database connection string
            string connString = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;

            // Insert query
            string query = "INSERT INTO Contact (Name, Mobile, Email, Comments, Date, Active) VALUES (@Name, @Mobile, @Email, @Comments, @Date, 1)";

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Name", name);
                        cmd.Parameters.AddWithValue("@Mobile", mobile);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Comments", comments);
                        cmd.Parameters.AddWithValue("@Date", istTimeFormatted); // Passing DateTime, not string

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }

                // Clear form fields
                txtName.Text = "";
                txtMobile.Text = "";
                txtEmail.Text = "";
                txtComments.Text = "";

                // Show success message
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Thank you for contacting us! We have received your message and will get back to you as soon as possible.');", true);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Contact submit error: " + ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Unable to submit your message right now. Please try again later.');", true);
            }
        }
    }
}
