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
            Response.Cache.SetExpires(DateTime.Now.AddSeconds(-1));
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.AppendHeader("Pragma", "no-cache");
            Response.AppendHeader("Cache-Control", "no-cache, no-store, must-revalidate, private, max-age=0");
            Response.AppendHeader("Expires", "0");

            // Redirect to login page after logout
            Response.Redirect("~/Logout.aspx");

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
              
                Response.Redirect("~/Default.aspx");
            }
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
                string jsonFilePath = HttpContext.Current.Server.MapPath("roles.json");
                string jsonData = File.ReadAllText(jsonFilePath);  // Read the file content
                List<Role> roles = JsonConvert.DeserializeObject<List<Role>>(jsonData);
                Role role = roles.Find(r => r.RoleId == roleId);

                return role?.RoleName ?? "Unknown";
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Error loading roles: {ex.Message}");
                return "Unknown";
            }
        }

        public static int GetRoleIdByName(string roleName)
        {
            try
            {
                string jsonFilePath = HttpContext.Current.Server.MapPath("roles.json");
                string jsonData = File.ReadAllText(jsonFilePath);  // Read the file content
                List<Role> roles = JsonConvert.DeserializeObject<List<Role>>(jsonData);
                Role role = roles.Find(r => r.RoleName.Equals(roleName, StringComparison.OrdinalIgnoreCase));

                return role?.RoleId ?? -1;
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Error loading roles: {ex.Message}");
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
