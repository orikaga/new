<%@ Page Language="C#" AutoEventWireup="true" CodeFile="GridWiewBind.aspx.cs" Inherits="GridWiewBind" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" AllowSorting="True" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowCommand="GridView1_RowCommand" OnRowEditing="GridView1_RowEditing" OnSorting="GridView1_Sorting">
            <Columns>
                <asp:BoundField DataField="UserId" HeaderText="UserId" ReadOnly="True" />
                <asp:BoundField DataField="FirstName" HeaderText="FirstName" SortExpression="FirstName" />
                <asp:BoundField DataField="LastName" HeaderText="LastName" />
                <asp:BoundField DataField="Phone" HeaderText="Phone" />
                <asp:TemplateField HeaderText="Address">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("Address") %>'></asp:TextBox>
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%# Bind("Address") %>'></asp:Label>
                        <asp:Label ID="Label3" runat="server" Text='<%# Bind("State") %>'></asp:Label>
                        <asp:Label ID="Label4" runat="server" Text='<%# Bind("Zip") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="CityId" HeaderText="CityId" />
                <asp:BoundField DataField="State" HeaderText="State" />
                <asp:BoundField DataField="Zip" HeaderText="ZipCode" />
                <asp:BoundField DataField="Picture" HeaderText="Picture" />
                <asp:ButtonField CommandName="shownumber" Text="Button" />
                <asp:CommandField />
                <asp:CommandField ShowEditButton="True" />
            </Columns>
        </asp:GridView>
        <asp:Label ID="Label1" runat="server" Text="show number"></asp:Label>
        <p>
            <asp:Label ID="Label2" runat="server" Text="show name"></asp:Label>
        </p>
    </form>
</body>
</html>
