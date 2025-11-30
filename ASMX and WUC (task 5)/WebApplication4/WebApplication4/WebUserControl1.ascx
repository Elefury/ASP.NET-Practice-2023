<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="WebUserControl1.ascx.cs" Inherits="WebApplication4.WebUserControl1" %>
<asp:RadioButtonList ID="RadioButtonList1" runat="server">
    <asp:ListItem Selected="True"> Сумма</asp:ListItem>
    <asp:ListItem> Разность</asp:ListItem>
    <asp:ListItem> Умножение</asp:ListItem>
    <asp:ListItem> Деление</asp:ListItem>
</asp:RadioButtonList>
<br />
<asp:TextBox ID="TextBox1" runat="server" OnTextChanged="TextBox1_TextChanged"></asp:TextBox>
<p>
    <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
</p>
<asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Посчитать" />
<p>
    &nbsp;</p>
<p>
    Результат:
    <asp:Label ID="Label1" runat="server"></asp:Label>
</p>

