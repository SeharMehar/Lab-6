<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Poshak-e-libas.aspx.cs" Inherits="Poshak_e_Labas.Poshak_e_libas" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Poshak-e-Libas - Bridal Wear Inventory Management</title>
    <style type="text/css">
        body { font-family: Arial, sans-serif; margin: 20px; background-color: #ffffff; }
        .form-title { color: #C2185B; font-size: 24px; font-weight: bold; margin-bottom: 20px; }
        .form-table { border-collapse: collapse; margin-bottom: 15px; }
        .form-table td { padding: 6px 10px; vertical-align: middle; }
        .label-cell { font-weight: bold; width: 160px; white-space: nowrap; color: #000000; }
        .input-box { width: 220px; padding: 5px; border: 1px solid #ccc; }
        .btn-save { padding: 6px 22px; background-color: #A52A2A; color: white; border: none; font-weight: bold; cursor: pointer; }
        .btn-save:hover { background-color: #800000; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <!-- Main Title Header -->
            <div class="form-title">
                Bridal Wear Inventory Management
            </div>

            <!-- Input Fields Form Table -->
            <table class="form-table">
                <tr>
                    <td class="label-cell">Product Name</td>
                    <td><asp:TextBox ID="txtProductName" runat="server" CssClass="input-box"></asp:TextBox></td>
                </tr>
                <tr>
                    <td class="label-cell">Category</td>
                    <td><asp:TextBox ID="txtCategory" runat="server" CssClass="input-box"></asp:TextBox></td>
                </tr>
                <tr>
                    <td class="label-cell">Fabric Type</td>
                    <td><asp:TextBox ID="txtFabricType" runat="server" CssClass="input-box"></asp:TextBox></td>
                </tr>
                <tr>
                    <td class="label-cell">Price</td>
                    <td><asp:TextBox ID="txtPrice" runat="server" CssClass="input-box"></asp:TextBox></td>
                </tr>
                <tr>
                    <td class="label-cell">Stock Quantity</td>
                    <td><asp:TextBox ID="txtStock" runat="server" CssClass="input-box"></asp:TextBox></td>
                </tr>
                <tr>
                    <td></td>
                    <td style="padding-top: 10px;">
                        <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" CssClass="btn-save" />
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td style="padding-top: 8px;">
                        &nbsp;</td>
                </tr>
            </table>

            <br />

            <!-- GridView Control -->
            <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False" DataKeyNames="ProductID" 
                DataSourceID="SqlDataSource1" CellPadding="6" Width="750px" AllowPaging="True" PageSize="5">
                
                <HeaderStyle BackColor="#A52A2A" Font-Bold="True" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle HorizontalAlign="Center" />
                <PagerStyle BackColor="#FFF8DC" ForeColor="#000000" HorizontalAlign="Center" />

                <Columns>
                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ButtonType="Button" HeaderText="Actions" />
                    <asp:BoundField DataField="ProductID" HeaderText="Id" ReadOnly="True" InsertVisible="False" />
                    <asp:BoundField DataField="ProductName" HeaderText="Name" />
                    <asp:BoundField DataField="Category" HeaderText="Category" />
                    <asp:BoundField DataField="FabricType" HeaderText="Fabric" />
                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="StockQuantity" HeaderText="Stock" />
                </Columns>
            </asp:GridView>

            <!-- SqlDataSource Control -->
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:BridalDBConnectionString %>" 
                SelectCommand="SELECT ProductID, ProductName, Category, FabricType, Price, StockQuantity FROM BridalProducts"
                UpdateCommand="UPDATE BridalProducts SET ProductName=@ProductName, Category=@Category, FabricType=@FabricType, Price=@Price, StockQuantity=@StockQuantity WHERE ProductID=@ProductID"
                DeleteCommand="DELETE FROM BridalProducts WHERE ProductID=@ProductID">
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>