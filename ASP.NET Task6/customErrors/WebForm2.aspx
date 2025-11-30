<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm2.aspx.cs" Inherits="customErrors.WebForm2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <center><asp:Label ID="Label1" runat="server" Text="Error 404! (Page not found)" Font-Size="25pt" ForeColor="Red"></asp:Label></center>
        </div>
        <p>
            <p>
            <center><asp:Button ID="Button1" runat="server" Text="Вернуться" OnClick="Button1_Click" Font-Names="Consolas" Font-Size="15pt" Height="40px" Width="150px" /></center>
        </p>
    </form>
</body>
</html>
