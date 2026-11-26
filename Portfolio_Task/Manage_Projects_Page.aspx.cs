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
    public partial class Manage_Projects_Page : System.Web.UI.Page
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
                BindGrid();
            }
        }

        void BindGrid()
        {
            gvProjects.DataSource = obj.Fn_Table("select * from Projects order by Project_ID desc"); gvProjects.DataBind();
        }

        protected void gvProjects_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int index = Convert.ToInt32(e.CommandArgument);
            int id = Convert.ToInt32(gvProjects.DataKeys[index].Value);

            if (e.CommandName == "Toggle")
            {
                obj.Fn_NonQuery("update Projects set Is_Published = case when Is_Published = 1 then 0 else 1 end where Project_ID = " + id);
            }
            else if (e.CommandName == "Remove")
            {
                obj.Fn_NonQuery("delete from Projects where Project_ID = " + id);
            }
            BindGrid();
        }
    }
}