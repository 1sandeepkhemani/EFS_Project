using System;
using System.Web;
using System.Web.Security;
using System.Web.UI;

namespace employeefeedback
{
    public partial class Logout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                // Clear session data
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
                Response.Redirect("~/Default.aspx");
            }
            catch (Exception ex)
            {
                // Log error if needed
                // You can log the exception or display a user-friendly message
                Response.Write("An error occurred while logging out: " + ex.Message);
            }

        }
    }
}
