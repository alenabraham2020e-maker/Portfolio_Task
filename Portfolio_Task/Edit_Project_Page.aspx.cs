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
    public partial class Edit_Project_Page : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Admin"] == null)
            {
                Response.Redirect("Login_Page.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];
                DataTable dt = obj.Fn_Table("select * from Projects where Project_ID = " + Convert.ToInt32(id));
                if (dt.Rows.Count > 0)
                {
                    txtTitle.Text = dt.Rows[0]["Title"].ToString();
                    txtCategory.Text = dt.Rows[0]["Category"].ToString();
                    txtDescription.Text = dt.Rows[0]["Description"].ToString();
                    imgCurrent.ImageUrl = dt.Rows[0]["Image_Path"].ToString();
                    chkPublished.Checked = Convert.ToBoolean(dt.Rows[0]["Is_Published"]);
                }
            }
        }
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(Request.QueryString["id"]);
            string imageSql = "";

            if (fuImage.HasFile)
            {
                string folder = Server.MapPath("~/Project_Images/");
                System.IO.Directory.CreateDirectory(folder);
                string fileName = Guid.NewGuid().ToString() + System.IO.Path.GetExtension(fuImage.FileName);
                fuImage.SaveAs(folder + fileName);
                imageSql = ", Image_Path = 'Project_Images/" + fileName + "'";
            }

            int published = chkPublished.Checked ? 1 : 0;

            string q = "update Projects set Title = '" + txtTitle.Text.Replace("'", "''")
                + "', Category = '" + txtCategory.Text.Replace("'", "''")
                + "', Description = '" + txtDescription.Text.Replace("'", "''")
                + "', Is_Published = " + published
                + imageSql
                + " where Project_ID = " + id;

            obj.Fn_NonQuery(q);
            Response.Redirect("Manage_Projects_Page.aspx");
        }
    }
}

