<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DBUI.aspx.cs" Inherits="DataBaseUIOfASMX.DBUI" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Button ID="Button3" runat="server" OnClick="Button3_Click" Text="Заполнить кэш" />
        &nbsp;
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Посмотреть данные" />
        &nbsp;
            <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Очистить кэш" />
            <br />
            <br />
        </div>
        <asp:GridView ID="GridView1" runat="server">
        </asp:GridView>
    </form>
</body>
</html>
