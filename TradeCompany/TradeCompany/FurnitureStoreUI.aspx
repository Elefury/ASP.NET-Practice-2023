<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FurnitureStoreUI.aspx.cs" Inherits="TradeCompany.TadeCompany_UI" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" AutoGenerateSelectButton="True" DataKeyNames="Id" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="Id" />
                    <asp:BoundField DataField="Surname" HeaderText="Фамилия" SortExpression="Surname" />
                    <asp:BoundField DataField="Name" HeaderText="Имя" SortExpression="Name" />
                    <asp:BoundField DataField="Patronymic" HeaderText="Отчество" SortExpression="Patronymic" />
                    <asp:BoundField DataField="Birthdate" HeaderText="Дата рождения" SortExpression="Birthdate" />
                </Columns>
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:TradeCompanyDBConnectionString %>" SelectCommand="SELECT * FROM [Customers]" InsertCommand="Insert into Customers (Surname, Name, Patronymic, Birthdate) values (@Surname, @Name, @Patronymic, @Birthdate)" DeleteCommand="DELETE from Customers where ID=@ID" UpdateCommand="Update Customers set Surname=@Surname, Name=@Name, Patronymic =  @Patronymic, Birthdate = @Birthdate where ID=@ID">
                <DeleteParameters>
                    <asp:ControlParameter ControlID="GridView1" Name="ID" PropertyName="SelectedValue" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:ControlParameter ControlID="TextBox4" Name="Surname" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox5" Name="Name" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox6" Name="Patronymic" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox7" Name="Birthdate" PropertyName="Text" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:ControlParameter ControlID="GridView1" Name="Surname" PropertyName="SelectedValue" />
                    <asp:ControlParameter ControlID="GridView1" Name="Name" PropertyName="SelectedValue" />
                    <asp:ControlParameter ControlID="GridView1" Name="Patronymic" PropertyName="SelectedValue" />
                    <asp:ControlParameter ControlID="GridView1" Name="Birthdate" PropertyName="SelectedValue" />
                    <asp:ControlParameter ControlID="GridView1" Name="ID" PropertyName="SelectedValue" />
                </UpdateParameters>
            </asp:SqlDataSource>
            <br />
        <asp:Button ID="Button6" runat="server" BorderStyle="Outset" Font-Bold="True" Font-Names="Arial" Font-Overline="False" Font-Size="14pt" Font-Strikeout="False" Font-Underline="False" OnClick="Button6_Click" Text="+" Width="32px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="Button7" runat="server" BorderStyle="Outset" Font-Bold="True" Font-Names="Verdana" Font-Overline="False" Font-Size="14pt" Font-Strikeout="False" Font-Underline="False" OnClick="Button7_Click" Text="-" Width="32px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="Button8" runat="server" BorderStyle="Outset" Font-Bold="True" Font-Names="Arial" Font-Overline="False" Font-Size="14pt" Font-Strikeout="False" Font-Underline="False" OnClick="Button8_Click" Text="=" Width="32px" />
            <br />
            <br />
            <asp:Panel ID="Panel2" runat="server" Visible="False" Width="242px">
                Фамилия
                <br />
                <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                <br />
                Имя<br />
                <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
                <br />
                Отчество<br />
                <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
                <br />
                Дата рождения
                <br />
                <asp:TextBox ID="TextBox7" runat="server"></asp:TextBox>
                <br />
                <br />
                <asp:Button ID="Button9" runat="server" OnClick="Button9_Click" Text="Добавить" />
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="Button10" runat="server" OnClick="Button10_Click" Text="Отменить" />
            </asp:Panel>
            <br />
            <br />
        </div>
        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" DataKeyNames="Id" DataSourceID="SqlDataSource2" OnSelectedIndexChanged="GridView2_SelectedIndexChanged">
            <Columns>
                <asp:BoundField DataField="Id" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="Id" />
                <asp:BoundField DataField="Name" HeaderText="Наименование" SortExpression="Name" />
                <asp:BoundField DataField="Customer_ID" HeaderText="ID заказчика" SortExpression="Customer_ID" ReadOnly="True" />
                <asp:BoundField DataField="Price" HeaderText="Цена" SortExpression="Price" />
                <asp:BoundField DataField="Quantity" HeaderText="Кол-во" SortExpression="Quantity" />
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:TradeCompanyDBConnectionString %>" InsertCommand="Insert into Orders (Name, Customer_ID, Price, Quantity) values (@Title, @Customer_ID, @Price, @Quantity)" SelectCommand="SELECT * FROM [Orders] WHERE ([Customer_ID] = @Customer_ID)" UpdateCommand="Update Orders set Name=@Name, Customer_ID=@Customer_ID, Price=@Price, Quantity =  @Quantity where ID=@ID" DeleteCommand="DELETE from Orders where ID=@ID">
            <DeleteParameters>
                <asp:ControlParameter ControlID="GridView2" Name="ID" PropertyName="SelectedValue" />
            </DeleteParameters>
            <InsertParameters>
                <asp:ControlParameter ControlID="TextBox1" Name="Title" PropertyName="Text" />
                <asp:ControlParameter ControlID="GridView1" Name="Customer_ID" PropertyName="SelectedValue" />
                <asp:ControlParameter ControlID="TextBox2" Name="Price" PropertyName="Text" />
                <asp:ControlParameter ControlID="TextBox3" Name="Quantity" PropertyName="Text" />
            </InsertParameters>
            <SelectParameters>
                <asp:ControlParameter ControlID="GridView1" Name="Customer_ID" PropertyName="SelectedValue" Type="Int32" />
            </SelectParameters>
            <UpdateParameters>
                <asp:ControlParameter ControlID="GridView2" Name="Name" PropertyName="SelectedValue" />
                <asp:ControlParameter ControlID="GridView1" Name="Customer_ID" PropertyName="SelectedValue" />
                <asp:ControlParameter ControlID="GridView2" Name="Price" PropertyName="SelectedValue" />
                <asp:ControlParameter ControlID="GridView2" Name="Quantity" PropertyName="SelectedValue" />
                <asp:ControlParameter ControlID="GridView2" Name="ID" PropertyName="SelectedValue" />
            </UpdateParameters>
        </asp:SqlDataSource>
        <br />
        <asp:Button ID="Button1" runat="server" BorderStyle="Outset" Font-Bold="True" Font-Names="Arial" Font-Overline="False" Font-Size="14pt" Font-Strikeout="False" Font-Underline="False" OnClick="Button1_Click" Text="+" Width="32px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="Button2" runat="server" BorderStyle="Outset" Font-Bold="True" Font-Names="Verdana" Font-Overline="False" Font-Size="14pt" Font-Strikeout="False" Font-Underline="False" OnClick="Button2_Click" Text="-" Width="32px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="Button3" runat="server" BorderStyle="Outset" Font-Bold="True" Font-Names="Arial" Font-Overline="False" Font-Size="14pt" Font-Strikeout="False" Font-Underline="False" OnClick="Button3_Click" Text="=" Width="32px" />
        <br />
        <br />
        <asp:Panel ID="Panel1" runat="server" Height="123px" Visible="False" Width="251px">
            Наименование&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            Цена товара&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            <br />
            Количество&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            <br />
            <br />
            <asp:Button ID="Button4" runat="server" OnClick="Button4_Click" Text="Добавить" />
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="Button5" runat="server" Text="Отменить" OnClick="Button5_Click" />
        </asp:Panel>
    </form>
</body>
</html>
