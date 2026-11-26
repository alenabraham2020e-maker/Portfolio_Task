<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Edit_Project_Page.aspx.cs" Inherits="Portfolio_Task.Edit_Project_Page" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Edit Project</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container py-4" style="max-width:600px;">
            <a href="Manage_Projects_Page.aspx">&larr; Back to Manage Projects</a>
            <h2 class="my-3">Edit Project</h2>

            <div class="mb-3">
                <label class="form-label">Title</label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label class="form-label">Category</label>
                <asp:TextBox ID="txtCategory" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label class="form-label">Description</label>
                <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label class="form-label">Current Image</label><br />
                <asp:Image ID="imgCurrent" runat="server" Width="120" />
            </div>
            <div class="mb-3">
                <label class="form-label">Change Image (optional)</label>
                <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
            </div>
            <div class="form-check mb-3">
                <asp:CheckBox ID="chkPublished" runat="server" Text="Published" />
            </div>
            <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" CssClass="btn btn-primary" />
            <div class="mt-3"><asp:Label ID="lblMsg" runat="server"></asp:Label></div>
        </div>
    </form>
</body>
</html>