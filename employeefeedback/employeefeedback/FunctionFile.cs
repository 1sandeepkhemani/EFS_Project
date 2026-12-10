using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.Security;
using System.Web.SessionState;

namespace employeefeedback
{
    public class FunctionFile
    {
        public static void PreviousEmployee(HttpResponse Response, HttpSessionState Session)
        {
            string sessionRole = Session["Role"]?.ToString();
            int roleId = GetRoleIdByName(sessionRole);

            if (roleId == 1)
            {
                Response.Redirect("PreviousEmployeeList.aspx");
            }
            else
            {
                Response.Write("<script>alert('Access Denied! Only administrators are allowed to perform this action.'); window.location='EmployeeDashboard.aspx';</script>");
                Response.End();
            }
        }

        public static void CurrentEmployee(HttpResponse Response, HttpSessionState Session)
        {
            string sessionRole = Session["Role"]?.ToString();
            int roleId = GetRoleIdByName(sessionRole);

            if (roleId == 1)
            {
                Response.Redirect("EmployeeList.aspx");
            }
            else
            {
                Response.Write("<script>alert('Access Denied! Only administrators are allowed to perform this action.'); window.location='EmployeeDashboard.aspx';</script>");
                Response.End();
            }
        }


        public static void PreviousContact(HttpResponse Response, HttpSessionState Session)
        {
            string sessionRole = Session["Role"]?.ToString();
            int roleId = GetRoleIdByName(sessionRole);

            if (roleId == 1)
            {
                Response.Redirect("PreviousContactList.aspx");
            }
            else
            {
                Response.Write("<script>alert('Access Denied! Only administrators are allowed to perform this action.'); window.location='EmployeeDashboard.aspx';</script>");
                Response.End();
                
            }
        }

        public static void CurrentContact(HttpResponse Response, HttpSessionState Session)
        {
            string sessionRole = Session["Role"]?.ToString();
            int roleId = GetRoleIdByName(sessionRole);

            if (roleId == 1)
            {
                Response.Redirect("CurrentContactList.aspx");
            }
            else
            {
                Response.Write("<script>alert('Access Denied! Only administrators are allowed to perform this action.'); window.location='EmployeeDashboard.aspx';</script>");
                Response.End();
            }
        }


        public static void Home(HttpResponse Response, HttpSessionState Session)
        {
            string sessionRole = Session["Role"]?.ToString();
            int roleId = GetRoleIdByName(sessionRole);

            if (roleId == 1)
            {
                Response.Redirect("Dashboard.aspx");
            }
            else
            {
                Response.Redirect("EmployeeDashboard.aspx");
            }
        }

        public static void About(HttpResponse Response)
        {
            Response.Redirect("About.aspx");
        }

        public static void Logout(HttpResponse Response, HttpSessionState Session, HttpRequest Request)
        {
            Session.Abandon();
            Session.Clear();

            if (Request.Cookies["ASP.NET_SessionId"] != null)
            {
                HttpCookie sessionCookie = new HttpCookie("ASP.NET_SessionId");
                sessionCookie.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(sessionCookie);
            }

            if (Request.Cookies["UserAuth"] != null)
            {
                HttpCookie authCookie = new HttpCookie("UserAuth");
                authCookie.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(authCookie);
            }


            // Prevent caching on logout
            FormsAuthentication.SignOut();
            Response.Cache.SetExpires(DateTime.Now.AddSeconds(-1));
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.AppendHeader("Pragma", "no-cache");
            Response.AppendHeader("Cache-Control", "no-cache, no-store, must-revalidate, private, max-age=0");
            Response.AppendHeader("Expires", "0");

            // Redirect to login page after logout
            Response.Redirect("~/Default.aspx", false);
            HttpContext.Current?.ApplicationInstance?.CompleteRequest();

        }


        public static void PageLoad(HttpResponse Response, HttpSessionState Session)
        {
            Response.Cache.SetExpires(DateTime.Now.AddSeconds(-1));
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.AppendHeader("Pragma", "no-cache");
            Response.AppendHeader("Cache-Control", "no-cache, no-store, must-revalidate, private, max-age=0");
            Response.AppendHeader("Expires", "0");

            // If the user is not logged in, redirect to the login page
            if (Session["UserName"] == null || Session["Role"] == null || Session["EmployeeID"] == null)
            {
                Response.Redirect("~/Default.aspx", true);
            }
        }

        public static void RequireAdmin(HttpResponse Response, HttpSessionState Session)
        {
            PageLoad(Response, Session);

            string sessionRole = Session["Role"]?.ToString();
            if (!string.Equals(sessionRole, "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/EmployeeDashboard.aspx", true);
            }
        }

        public static string EscapeCsvField(string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return "";
            }

            string clean = value.Replace("\r", " ").Replace("\n", " ").Trim();
            if (clean.StartsWith("=") || clean.StartsWith("+") || clean.StartsWith("-") || clean.StartsWith("@") || clean.StartsWith("\t"))
            {
                clean = "'" + clean;
            }

            if (clean.Contains(",") || clean.Contains("\""))
            {
                clean = "\"" + clean.Replace("\"", "\"\"") + "\"";
            }

            return clean;
        }

        public static string SaveValidatedPhoto(HttpPostedFile file, HttpServerUtility server, string fallbackPath, out string errorMessage)
        {
            errorMessage = null;
            if (file == null || file.ContentLength == 0)
            {
                return fallbackPath;
            }

            const int maxBytes = 2 * 1024 * 1024; // 2 MB
            if (file.ContentLength > maxBytes)
            {
                errorMessage = "Photo size must be 2 MB or less.";
                return null;
            }

            string ext = Path.GetExtension(file.FileName)?.ToLowerInvariant();
            if (ext != ".jpg" && ext != ".jpeg" && ext != ".png")
            {
                errorMessage = "Only .jpg, .jpeg, and .png image files are allowed.";
                return null;
            }

            string folderPath = server.MapPath("~/Images/Employees/");
            if (!Directory.Exists(folderPath))
            {
                Directory.CreateDirectory(folderPath);
            }

            string fileName = "Photo_" + Guid.NewGuid().ToString() + ext;
            file.SaveAs(Path.Combine(folderPath, fileName));
            return "Images/Employees/" + fileName;
        }


        public static string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes)
                {
                    sb.Append(b.ToString("x2"));
                }
                return sb.ToString();
            }
        }

        public static string GetRoleNameById(int roleId)
        {
            try
            {
                string jsonFilePath = HttpContext.Current.Server.MapPath("~/roles.json");
                string jsonData = File.ReadAllText(jsonFilePath);
                List<Role> roles = JsonConvert.DeserializeObject<List<Role>>(jsonData) ?? new List<Role>();
                Role role = roles.Find(r => r.RoleId == roleId);

                return role?.RoleName ?? "Unknown";
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error loading roles: {ex.Message}");
                return "Unknown";
            }
        }

        public static int GetRoleIdByName(string roleName)
        {
            if (string.IsNullOrEmpty(roleName))
            {
                return -1;
            }

            try
            {
                string jsonFilePath = HttpContext.Current.Server.MapPath("~/roles.json");
                string jsonData = File.ReadAllText(jsonFilePath);
                List<Role> roles = JsonConvert.DeserializeObject<List<Role>>(jsonData) ?? new List<Role>();
                Role role = roles.Find(r => r.RoleName.Equals(roleName, StringComparison.OrdinalIgnoreCase));

                return role?.RoleId ?? -1;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error loading roles: {ex.Message}");
                return -1;
            }
        }

        public static bool Visible(HttpSessionState Session)
        {
            string sessionRole = Session["Role"]?.ToString();
            int roleId = GetRoleIdByName(sessionRole);

            return roleId == 1; // true if Admin
        }

    }
}
