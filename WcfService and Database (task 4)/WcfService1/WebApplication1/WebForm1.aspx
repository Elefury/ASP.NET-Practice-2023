<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="WebApplication1.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body style="height: 32px">
    <form id="form1" runat="server">
        <div>
            <asp:TextBox ID="TextBox1" runat="server" Height="16px" Width="45px"></asp:TextBox>
&nbsp;&nbsp;&nbsp;
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Вызов" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <b style="font-size: 24px">→</b>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Label ID="Label1" runat="server" BorderStyle="Outset" Height="16px" Width="134px"></asp:Label>
&nbsp;<br />
            <br />
        </div>
        <p>
            &nbsp;</p>
        <p>
            <asp:Label ID="Label2" runat="server" BorderStyle="Outset" Height="16px" Width="660px" Visible="False">В WcfService1 - App_Data добавить сущ. элемент TradeCompany.mdf (из папки моих документов)</asp:Label>
        </p>
        <p>
<connectionStrings>
        <add name="WindowsFormsApp1.Properties.Settings.TradeCompanyDBConnectionString"
            connectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\rusla\source\repos\WcfService1\WcfService1\App_Data\TradeCompanyDB.mdf;Integrated Security=True"
            providerName="System.Data.SqlClient" />&nbsp;<add name="WindowsFormsApp1.Properties.Settings.TradeCompanyDBConnectionString"
            connectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\rusla\source\repos\WcfService1\WcfService1\App_Data\TradeCompanyDB.mdf;Integrated Security=True"
            providerName="System.Data.SqlClient" /><asp:Label ID="Label3" runat="server" BorderStyle="Outset" Height="112px" Width="655px" Visible="False">Создаем Новый псевдопроект &quot;Приложение Windows Forms (.NET Framework)), там Вид - другие окна - источники данных - БД - набор данных - TradeCompanyDB.mdf - далее - онли табл; далее в App.config копируем всё поле от и до {connectionStrings}{/connectionStrings} и с этим идем в WcfService1 - Web.config, вставляем перед appSettings, нужно сделать ренейм (после add name) на &quot;WcfDB&quot;; WebApp1 - ServiceReference1 - обновить ссылку на службу  </asp:Label>
    </connectionStrings>
    
        </p>
    </form>
</body>
</html>
