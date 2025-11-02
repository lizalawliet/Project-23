<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Medicine.aspx.cs" Inherits="Medicine" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Medicine Stock Management</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #265757, #3eb0b0);
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            color: #ffffff;
        }

        .container {
            width: 100%;
            max-width: 1000px;
            background-color: #ffffff;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
            color: #265757;
            display: flex;
            justify-content: space-between;
        }

        .form-section, .grid-section {
            width: 48%;
        }

        h1 {
            text-align: center;
            color: #265757;
            margin-bottom: 20px;
        }

        .form-section h3 {
            color: #3eb0b0;
            margin-bottom: 15px;
        }

        .form-group {
            margin-bottom: 10px;
        }

        .form-group label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }

        .form-group input {
            width: 100%;
            padding: 8px;
            border: 1px solid #3eb0b0;
            border-radius: 5px;
            background-color: #f9f9f9;
            color: #265757;
            font-size: 14px;
        }

        .form-group input:focus {
            border-color: #265757;
            outline: none;
            box-shadow: 0 0 5px rgba(62, 176, 176, 0.6);
        }

        .btn-primary {
            background-color: #3eb0b0;
            color: #ffffff;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            font-size: 14px;
            cursor: pointer;
            text-transform: uppercase;
            transition: 0.3s ease;
        }

        .btn-primary:hover {
            background-color: #265757;
        }

        .grid-section h3 {
            color: #3eb0b0;
            margin-bottom: 10px;
        }

        .grid-view {
            width: 100%;
            border-collapse: collapse;
        }

        .grid-view th, .grid-view td {
            border: 1px solid #3eb0b0;
            padding: 8px;
            text-align: center;
        }

        .grid-view th {
            background-color: #265757;
            color: #ffffff;
        }

        .grid-view td {
            background-color: #f9f9f9;
            color: #265757;
        }

        .btn-delete {
            background-color: #ff6b6b;
            color: white;
            border: none;
            padding: 10px 15px;
            margin-top: 10px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .btn-delete:hover {
            background-color: #d64545;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <!-- Form Section -->
            <div class="form-section">
                <h3>Add Medicine</h3>
                <div class="form-group">
                    <label for="txtMedicineName">Medicine Name:</label>
                    <asp:TextBox ID="txtMedicineName" runat="server"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtBatchNo">Batch No:</label>
                    <asp:TextBox ID="txtBatchNo" runat="server"></asp:TextBox>
                </div>
                
                <div class="form-group">
                    <label for="txtQuantity">Quantity:</label>
                    <asp:TextBox ID="txtQuantity" runat="server"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtPrice">Price:</label>
                    <asp:TextBox ID="txtPrice" runat="server"></asp:TextBox>
                </div>
                <asp:Button ID="btnAddMedicine" runat="server" Text="Add Medicine" CssClass="btn-primary" OnClick="btnAddMedicine_Click"  />
                <asp:Button ID="btnDelete" runat="server" Text="Delete Selected" CssClass="btn-delete" OnClick="btnDelete_Click"  />
            </div>

            <!-- Grid Section -->
            <div class="grid-section">
                <h3>Medicine Stock</h3>
                <asp:GridView ID="gvMedicineStock" runat="server" CssClass="grid-view" AutoGenerateColumns="False">
                    <Columns>
                        <asp:TemplateField>
                            <ItemTemplate>
                                <asp:CheckBox ID="chkSelect" runat="server" />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="MedicineName" HeaderText="Medicine Name" />
                        <asp:BoundField DataField="BatchNo" HeaderText="Batch No" />
                        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" />
                    </Columns>
                </asp:GridView>
                
            </div>
        </div>
    </form>
</body>
</html>
