<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm3.aspx.cs" Inherits="registr.WebForm3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Label ID="Label8" runat="server" BorderStyle="Ridge" Font-Bold="True" Text="Welcome! Pass this test." BackColor="#66CCFF" BorderColor="#3399FF" Width="165px"></asp:Label>
        <br />
        <br />
        <br />
        List Box:<br />
        <asp:ListBox ID="ListBox1" runat="server">
            <asp:ListItem Selected="True">Element 1</asp:ListItem>
            <asp:ListItem>Element 2</asp:ListItem>
            <asp:ListItem>Element 3</asp:ListItem>
            <asp:ListItem>Element 4</asp:ListItem>
            <asp:ListItem>Element 5</asp:ListItem>
            <asp:ListItem>Element 6</asp:ListItem>
        </asp:ListBox>
        <br />
        <br />
        <br />
        Drop Down List:<br />
        <asp:DropDownList ID="DropDownList1" runat="server">
            <asp:ListItem>Option 1</asp:ListItem>
            <asp:ListItem>Option 2</asp:ListItem>
            <asp:ListItem>Option 3</asp:ListItem>
            <asp:ListItem>Option 4</asp:ListItem>
        </asp:DropDownList>
        <br />
        <br />
        <br />
        Radio Button List:<br />
        <asp:RadioButtonList ID="RadioButtonList1" runat="server">
            <asp:ListItem Selected="True">Opt 1</asp:ListItem>
            <asp:ListItem>Opt 2</asp:ListItem>
            <asp:ListItem>Opt 3</asp:ListItem>
            <asp:ListItem>Opt 4</asp:ListItem>
        </asp:RadioButtonList>
        <br />
        <br />
        Radio Buttons:<br />
        <asp:RadioButton ID="RadioButton1" runat="server" Text="Check 1" />
        <br />
        <asp:RadioButton ID="RadioButton2" runat="server" Text="Check 2" />
        <br />
        <asp:RadioButton ID="RadioButton3" runat="server" Text="Check 3" />
        <br />
        <asp:RadioButton ID="RadioButton4" runat="server" Text="Check 4" />
        <br />
        <br />
        <br />
        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Confirm" />
        <br />
        <br />
        <br />
        <asp:Label ID="Label1" runat="server" Text="LB res" BorderStyle="Outset"></asp:Label>
&nbsp;&nbsp;
        <asp:Label ID="Label2" runat="server" Text="DDL res" BorderStyle="Outset"></asp:Label>
        &nbsp;&nbsp;
        <asp:Label ID="Label7" runat="server" BorderStyle="Outset">RBL res</asp:Label>
        <br />
        <br />
        <asp:Label ID="Label3"  runat="server" BorderStyle="Outset" Font-Overline="False" Font-Strikeout="False" Font-Underline="False" Width="20px" EnableTheming="True" Font-Bold="True"><center>1</center></asp:Label>
&nbsp;<asp:Label ID="Label4" runat="server" BorderStyle="Outset" Width="20px" Font-Bold="True"><center>2</center></asp:Label>
&nbsp;<asp:Label ID="Label5" runat="server" BorderStyle="Outset" Width="20px" Font-Bold="True"><center>3</center></asp:Label>
&nbsp;<asp:Label ID="Label6" runat="server" BorderStyle="Outset" Font-Italic="False" Font-Overline="False" Font-Strikeout="False" Width="20px" Font-Bold="True"><center>4</center></asp:Label>
        <br />
        <br />
    </form>
</body>
</html>
