using QRCoder;
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing.Imaging;
using System.Drawing;
using System.IO;
using System.Web;
using System.Web.UI;

namespace employeefeedback
{
    public partial class EmployeeDetail : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            FunctionFile.RequireAdmin(Response, Session);

            if (!IsPostBack)
            {
                if (int.TryParse(Request.QueryString["empId"], out int empId))
                {
                    LoadEmployeeDetails(empId);
                    hlFeedbackDetails.NavigateUrl = $"EmployeeFeedbackDetails.aspx?empId={empId}";
                }
            }
        }

        private void LoadEmployeeDetails(int empId)
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                try
                {
                    conn.Open();

                    // Query to load basic employee details
                    string employeeQuery = @"
                        SELECT EmployeeID, Name, Mobile, Address, Role, Photo, QRCode, Active, CreatedAt, UpdateAt 
                        FROM Employee 
                        WHERE EmployeeID = @EmployeeID";

                    using (SqlCommand cmd = new SqlCommand(employeeQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@EmployeeID", empId);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Handle possible NULL values safely
                                lblEmployeeID.Text = reader["EmployeeID"].ToString();
                                lblName.Text = reader["Name"] != DBNull.Value ? reader["Name"].ToString() : "N/A";
                                lblMobile.Text = reader["Mobile"] != DBNull.Value ? reader["Mobile"].ToString() : "N/A";
                                lblAddress.Text = reader["Address"] != DBNull.Value ? reader["Address"].ToString() : "N/A";

                                int roleId = reader["Role"] != DBNull.Value ? Convert.ToInt32(reader["Role"]) : 0;
                                lblPosition.Text = FunctionFile.GetRoleNameById(roleId);

                                string photoPath = reader["Photo"] != DBNull.Value ? reader["Photo"].ToString() : "";
                                string resolvedPhotoPath = "Images/Employees/userimage5.png"; // default fallback

                                if (!string.IsNullOrEmpty(photoPath))
                                {
                                    string serverPhotoPath = Server.MapPath("~/" + photoPath.TrimStart('~', '/'));

                                    if (File.Exists(serverPhotoPath))
                                    {
                                        resolvedPhotoPath = photoPath;
                                    }
                                }

                                imgPhoto.Src = resolvedPhotoPath;


                                int isActive = reader["Active"] != DBNull.Value ? Convert.ToInt32(reader["Active"]) : 0;
                                lblStatus.Text = isActive == 1 ? "Current" : "Previous";

                                lblJoiningDate.Text = reader["CreatedAt"] != DBNull.Value
                                    ? Convert.ToDateTime(reader["CreatedAt"]).ToString("dd-MM-yyyy")
                                    : "N/A";

                                if (isActive == 0 && reader["UpdateAt"] != DBNull.Value)
                                {
                                    lblLeavingDate.Text = Convert.ToDateTime(reader["UpdateAt"]).ToString("dd-MM-yyyy");
                                }
                                else
                                {
                                    leavingrow.Visible = false;
                                }

                                // Handle QR Code display
                                if (isActive == 1)
                                {
                                    lblemplname.Text = reader["Name"].ToString();

                                    string savedQrPath = reader["QRCode"]?.ToString();
                                    string serverFolderPath = Server.MapPath("~/Images/QRCodes/");

                                    string qrFileName = Path.GetFileName(savedQrPath);
                                    string qrFilePath = Path.Combine(serverFolderPath, qrFileName);

                                    // Regenerate QR if missing or invalid
                                    if (string.IsNullOrEmpty(savedQrPath) || !File.Exists(qrFilePath))
                                    {
                                        string newQrFileName = "QR_" + Guid.NewGuid().ToString() + ".png";
                                        string newQrPath = Path.Combine(serverFolderPath, newQrFileName);

                                        string qrText = $"https://{Request.Url.Host}:{Request.Url.Port}/FeedbackForm.aspx?empId={empId}";
                                        GenerateQRCode(qrText, newQrPath); // Make sure this method accepts path

                                        // Update DB with new QR code path (relative path for web)
                                        string relativePath = "~/Images/QRCodes/" + newQrFileName;
                                        UpdateEmployeeQRCode(empId, relativePath);
                                        savedQrPath = relativePath;
                                    }

                                    // Assign QR elements
                                    qrLink.HRef = $"https://{Request.Url.Host}:{Request.Url.Port}/FeedbackForm.aspx?empId={empId}";
                                    qrImage.Src = savedQrPath;
                                    openQrPopup.Attributes["class"] = "text-muted";
                                }
                                else
                                {
                                    leavingqrpopup.Visible = false; // Hide QR code popup if not available
                                }
                            }
                            else
                            {
                                Response.Redirect("ErrorPage.aspx");
                            }
                        }
                    }

                    // Query to get employee feedback details
                    string feedbackQuery = @"
                        SELECT COUNT(*) AS TotalFeedback, 
                               AVG(CAST(Rating AS FLOAT)) AS AverageRating
                        FROM Feedback
                        WHERE EmployeeID = @EmployeeID";

                    using (SqlCommand feedbackCmd = new SqlCommand(feedbackQuery, conn))
                    {
                        feedbackCmd.Parameters.AddWithValue("@EmployeeID", empId);
                        using (SqlDataReader feedbackReader = feedbackCmd.ExecuteReader())
                        {
                            if (feedbackReader.Read())
                            {
                                int totalFeedback = feedbackReader["TotalFeedback"] != DBNull.Value
                                    ? Convert.ToInt32(feedbackReader["TotalFeedback"])
                                    : 0;
                                double averageRating = feedbackReader["AverageRating"] != DBNull.Value
                                    ? Convert.ToDouble(feedbackReader["AverageRating"])
                                    : 0.0;

                                lblAverageRating.InnerText = averageRating.ToString("0.0");
                                lblTotalFeedback.InnerText = totalFeedback.ToString();

                                // Bind average rating to star control
                                starsRating.Attributes["data-rating"] = averageRating.ToString();
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblName.Text = "Error loading details: " + ex.Message;
                }
            }
        }

        private void GenerateQRCode(string text, string filePath)
        {
            using (QRCodeGenerator qrGenerator = new QRCodeGenerator())
            {
                QRCodeData qrCodeData = qrGenerator.CreateQrCode(text, QRCodeGenerator.ECCLevel.Q);
                using (QRCode qrCode = new QRCode(qrCodeData))
                {
                    using (Bitmap qrImage = qrCode.GetGraphic(20))
                    {
                        qrImage.Save(filePath, ImageFormat.Png);
                    }
                }
            }
        }

        private void UpdateEmployeeQRCode(int empId, string qrPath)
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string updateQuery = "UPDATE Employee SET QRCode = @QRCode WHERE EmployeeID = @EmployeeID";

                using (SqlCommand cmd = new SqlCommand(updateQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@QRCode", qrPath);
                    cmd.Parameters.AddWithValue("@EmployeeID", empId);
                    cmd.ExecuteNonQuery();
                }
            }
        }


    }
}
