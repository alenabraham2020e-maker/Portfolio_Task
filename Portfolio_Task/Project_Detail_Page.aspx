<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Project_Detail_Page.aspx.cs" Inherits="Portfolio_Task.Project_Detail_Page" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Project Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container py-5" style="max-width:800px;">
            <a href="Landing_Page.aspx#portfolio">&larr; Back to projects</a>
            <h2 class="mt-3"><asp:Label ID="lblTitle" runat="server"></asp:Label></h2>
            <p class="text-muted"><asp:Label ID="lblCategory" runat="server"></asp:Label></p>
            <asp:Image ID="imgProject" runat="server" CssClass="img-fluid rounded mb-4" style="max-height:500px;" />
            <p><asp:Label ID="lblDescription" runat="server"></asp:Label></p>
        </div>
    </form>
</body>
</html>