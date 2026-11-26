<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Manage_Projects_Page.aspx.cs" Inherits="Portfolio_Task.Manage_Projects_Page" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Manage Projects</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container py-4">
            <a href="Admin_Dashboard.aspx">&larr; Back to Dashboard</a>
            <h2 class="my-3">Manage Projects</h2>
            <asp:GridView ID="gvProjects" runat="server" AutoGenerateColumns="false"
                DataKeyNames="Project_ID" OnRowCommand="gvProjects_RowCommand"
                CssClass="table table-bordered align-middle" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="Project_ID" HeaderText="ID" />
                    <asp:BoundField DataField="Title" HeaderText="Title" />
                    <asp:BoundField DataField="Category" HeaderText="Category" />
                    <asp:TemplateField HeaderText="Image">
                        <ItemTemplate>
                            <asp:Image ID="imgProject" runat="server" ImageUrl='<%# Eval("Image_Path") %>' Width="80" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Is_Published" HeaderText="Published" />
                    <asp:HyperLinkField Text="Edit" DataNavigateUrlFields="Project_ID" DataNavigateUrlFormatString="Edit_Project_Page.aspx?id={0}" ControlStyle-CssClass="btn btn-sm btn-primary" />
                    <asp:ButtonField ButtonType="Button" CommandName="Toggle" Text="Publish/Unpublish" ControlStyle-CssClass="btn btn-sm btn-warning" />
                    <asp:ButtonField ButtonType="Button" CommandName="Remove" Text="Delete" ControlStyle-CssClass="btn btn-sm btn-danger" />
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>