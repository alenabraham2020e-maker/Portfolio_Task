using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Portfolio_Task
{
    public partial class Login_Page : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            ConnectionClass cc = new ConnectionClass();

            string user = txtUsername.Text.Trim().Replace("'", "''");
            string pass = txtPassword.Text.Replace("'", "''");

            string query = "SELECT COUNT(*) FROM Admin_Login WHERE Username='" + user +
                           "' AND Password_Hash=CONVERT(VARCHAR(64), HASHBYTES('SHA2_256', '" + pass + "'), 2)";

            if (cc.Fn_Scalar(query) == "1")
            {
                Session["Admin"] = user;
                Response.Redirect("Admin_Dashboard.aspx");
            }
            else
            {
                lblMsg.Text = "Invalid username or password";
            }
        }
    }
}