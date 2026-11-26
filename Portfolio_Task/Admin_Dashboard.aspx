<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin_Dashboard.aspx.cs" Inherits="Portfolio_Task.Admin_Dashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container py-5" style="max-width:700px;">
            <h2>Admin Dashboard</h2>
            <p class="text-muted"><asp:Label ID="lblWelcome" runat="server"></asp:Label></p>

            <div class="row g-3 my-3">
                <div class="col-md-4">
                    <a href="Add_Project_Page.aspx" class="btn btn-primary w-100 py-3">Add Project</a>
                </div>
                <div class="col-md-4">
                    <a href="Manage_Projects_Page.aspx" class="btn btn-secondary w-100 py-3">Manage Projects</a>
                </div>
                <div class="col-md-4">
                    <a href="Landing_Page.aspx" class="btn btn-success w-100 py-3">View Website</a>
                </div>
            </div>

            <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" CssClass="btn btn-outline-danger" />
        </div>
    </form>
</body>
</html>