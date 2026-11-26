using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Portfolio_Task
{
    public partial class Landing_Page : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                rptProjects.DataSource = obj.Fn_Table("select * from Projects where Is_Published = 1 order by Project_ID desc");
                rptProjects.DataBind();
            }
        }
    }
}