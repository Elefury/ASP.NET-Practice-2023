<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="ASP.NET_Task6.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>


<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   
        <br />
   
        Утюг &quot;Самсунг&quot;<br />

<asp:Image ID="Image1" runat="server" ImageUrl=".\icon.png" />
        
        <asp:BulletedList ID="BulletedList1" runat="server" Width="226px">
            <asp:ListItem>Мощный</asp:ListItem>
            <asp:ListItem>Многофункциональный</asp:ListItem>
            <asp:ListItem>Прочный</asp:ListItem>
        </asp:BulletedList>

    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    
        $5.99
    </asp:Content>