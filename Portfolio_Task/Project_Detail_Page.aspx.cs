using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Portfolio_Task
{
    public partial class Project_Detail_Page : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id;
                if (!int.TryParse(Request.QueryString["id"], out id))
                {
                    Response.Redirect("Portfolio_Page.aspx");
                    return;
                }

                DataTable dt = obj.Fn_Table("select * from Projects where Is_Published = 1 and Project_ID = " + id);
                if (dt.Rows.Count > 0)
                {
                    lblTitle.Text = dt.Rows[0]["Title"].ToString();
                    lblCategory.Text = dt.Rows[0]["Category"].ToString();
                    lblDescription.Text = dt.Rows[0]["Description"].ToString();
                    imgProject.ImageUrl = dt.Rows[0]["Image_Path"].ToString();
                }
                else
                {
                    Response.Redirect("Portfolio_Page.aspx");
                }
            }
        }
    }
}