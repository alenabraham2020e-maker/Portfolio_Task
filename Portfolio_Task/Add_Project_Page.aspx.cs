using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Portfolio_Task
{
    public partial class Add_Project_Page : System.Web.UI.Page
    {
        

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string imagePath = "";
            if (fuImage.HasFile)
            {
                string folder = Server.MapPath("~/Project_Images/");
                System.IO.Directory.CreateDirectory(folder);
                string fileName = Guid.NewGuid().ToString() + System.IO.Path.GetExtension(fuImage.FileName);
                fuImage.SaveAs(folder + fileName);
                imagePath = "Project_Images/" + fileName;
            }

            int published = chkPublished.Checked ? 1 : 0;

            string q = "insert into Projects(Title, Category, Description, Image_Path, Is_Published) values('"
                + txtTitle.Text.Replace("'", "''") + "','"
                + txtCategory.Text.Replace("'", "''") + "','"
                + txtDescription.Text.Replace("'", "''") + "','"
                + imagePath + "'," + published + ")";

            ConnectionClass obj = new ConnectionClass();
            obj.Fn_NonQuery(q);

            lblMsg.Text = "Project saved.";
            txtTitle.Text = txtCategory.Text = txtDescription.Text = "";
        }
    }
}