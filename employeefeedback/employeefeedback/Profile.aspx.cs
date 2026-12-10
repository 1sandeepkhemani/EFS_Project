using QRCoder;
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing.Imaging;
using System.IO;
using System.Web.UI;

namespace employeefeedback
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            FunctionFile.PageLoad(Response, Session); // Check session validity etc.

            if (!IsPostBack)
            {
                if (Session["EmployeeID"] != null)
                {
                    int empId = Convert.ToInt32(Session["EmployeeID"]);
                    LoadEmployeeDetails(empId);
                }
                else
                {
                    Response.Redirect("Login.aspx"); // Session expired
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

                    string query = @"SELECT EmployeeID, Name, Mobile, Address, Role, Photo, QRCode 
                                     FROM Employee WHERE EmployeeID = @EmployeeID";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@EmployeeID", empId);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Set labels
                                lblEmployeeID.Text = reader["EmployeeID"].ToString();
                                lblName.Text = reader["Name"]?.ToString() ?? "N/A";
                                lblMobile.Text = reader["Mobile"]?.ToString() ?? "N/A";
                                lblAddress.Text = reader["Address"]?.ToString() ?? "N/A";

                                // Get and convert role
                                int roleId = reader["Role"] != DBNull.Value ? Convert.ToInt32(reader["Role"]) : 0;
                                lblPosition.Text = FunctionFile.GetRoleNameById(roleId);

                                // Employee photo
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

                                // Set name for QR display
                                lblemplname.Text = reader["Name"]?.ToString() ?? "";

                                // QR Code check
                                string qrCodeFile = reader["QRCode"]?.ToString();
                                string serverQrPath = !string.IsNullOrEmpty(qrCodeFile) ? Server.MapPath(qrCodeFile) : "";

                                if (!string.IsNullOrEmpty(qrCodeFile) && File.Exists(serverQrPath))
                                {
                                    qrImage.Src = qrCodeFile;
                                }
                                else
                                {
                                    string newQrPath = GenerateQRCode(empId); // Regenerate and update DB
                                    qrImage.Src = newQrPath;
                                }
                            }
                            else
                            {
                                Response.Redirect("ErrorPage.aspx");
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblName.Text = "Error loading profile: " + ex.Message;
                }
            }
        }

        private string GenerateQRCode(int empId)
        {
            string feedbackUrl = $"{Request.Url.GetLeftPart(UriPartial.Authority)}/FeedbackForm.aspx?empId={empId}";

            // Folder creation
            string folderPath = Server.MapPath("~/Images/QRCodes/");
            if (!Directory.Exists(folderPath))
                Directory.CreateDirectory(folderPath);

            // Generate new QR filename
            string qrFileName = $"QR_{Guid.NewGuid()}.png";
            string qrFilePath = Path.Combine(folderPath, qrFileName);

            // Generate QR image
            using (QRCodeGenerator qrGenerator = new QRCodeGenerator())
            {
                QRCodeData qrCodeData = qrGenerator.CreateQrCode(feedbackUrl, QRCodeGenerator.ECCLevel.Q);
                using (QRCode qrCode = new QRCode(qrCodeData))
                {
                    using (System.Drawing.Bitmap qrBitmap = qrCode.GetGraphic(20))
                    {
                        qrBitmap.Save(qrFilePath, ImageFormat.Png);
                    }
                }
            }

            // Save new QR code path to DB
            string relativePath = "~/Images/QRCodes/" + qrFileName;
            UpdateQRCodeInDatabase(empId, relativePath);

            return relativePath;
        }

        private void UpdateQRCodeInDatabase(int empId, string qrPath)
        {
            string connStr = ConfigurationManager.ConnectionStrings["FeedbackDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                string updateQuery = "UPDATE Employee SET QRCode = @QRCodePath WHERE EmployeeID = @EmployeeID";
                using (SqlCommand cmd = new SqlCommand(updateQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@QRCodePath", qrPath);
                    cmd.Parameters.AddWithValue("@EmployeeID", empId);
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}
