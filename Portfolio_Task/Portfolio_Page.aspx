<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Portfolio_Page.aspx.cs" Inherits="Portfolio_Task.Portfolio_Page" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Portfolio</title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>My Projects</h2>
        <asp:Repeater ID="rptProjects" runat="server">
            <ItemTemplate>
                <div style="display:inline-block; width:220px; margin:10px; vertical-align:top;">
                    <a href='Project_Detail_Page.aspx?id=<%# Eval("Project_ID") %>'>
                        <img src='<%# Eval("Image_Path") %>' width="200" /><br />
                        <b><%# Eval("Title") %></b>
                    </a><br />
                    <%# Eval("Category") %>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </form>
</body>
</html>