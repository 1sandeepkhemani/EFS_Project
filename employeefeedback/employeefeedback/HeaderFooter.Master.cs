using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace employeefeedback
{
    public partial class HeaderFooter : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            FunctionFile.PageLoad(Response, Session);

            if (!IsPostBack)
            {
                bool isAdmin = FunctionFile.Visible(Session);

                if (!isAdmin)
                {
                   ContactList.Visible = false;
                    EmployeeList.Visible = false; // Or any control name you want to hide
                }
            }

        }

        protected void lbLogout_Click(object sender, EventArgs e)
        {
            FunctionFile.Logout(Response, Session, Request);
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            FunctionFile.Home(Response, Session);
        }

        protected void LinkButton2_Click(object sender, EventArgs e)
        {
            FunctionFile.About(Response);
        }

        protected void LinkButton3_Click(object sender, EventArgs e)
        {
            FunctionFile.CurrentEmployee(Response, Session);
        }

        protected void LinkButton5_Click(object sender, EventArgs e)
        {
            FunctionFile.PreviousEmployee(Response, Session);
        }

        protected void LinkButton7_Click(object sender, EventArgs e)
        {
            FunctionFile.PreviousContact(Response, Session);
        }

        protected void LinkButton6_Click(object sender, EventArgs e)
        {
            FunctionFile.CurrentContact(Response, Session);
        }
    }
}