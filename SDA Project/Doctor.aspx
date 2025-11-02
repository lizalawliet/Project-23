<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Doctor.aspx.cs" Inherits="Doctor" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Doctor Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right,  #265757, #3eb0b0);
            overflow: hidden;
        }
        .container {
            align-content:center;
            margin:20px auto;
            width: 90%;
            background-color: white;
            border-radius: 8px;
            padding: 10px 20px;
            padding-bottom:5px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            display: flex;
            justify-content: space-between;
        }
        .form-section {
            width: 40%;
        }
        .grid-section {
            width: 60%;
        }
        .form-section h2 {
            color: #2c6975;
            margin-top:5px;
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .form-group input,
        .form-group textarea {
            width: 90%;
            padding: 8px;
            border: 1px solid #68b2a0;
            border-radius: 5px;
        }
        .form-group textarea {
            resize: none;
            height: 80px;
        }
        .btn-primary {
            background-color: #2c6975;
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn-primary:hover {
            background-color: #68b2a0;
        }
        .search-container {
            display: flex;
            align-items: center;
            margin-bottom: 30px;
            margin-top: 10px;
        }
        .search-container input {
            padding: 8px;
            border: 1px solid #68b2a0;
            border-radius: 5px 5px 5px 5px;
            width: 70%;
        }
        .search-container button {
            background-color: #2c6975;
            color: white;
            border: none;
            padding: 6px 10px;
            margin-left: 5px;
            border-radius: 5px;
            cursor: pointer;
        }
        .search-container button:hover {
            background-color: #68b2a0;
        }
        .grid-view {
            margin-top: 15px;
            width: 100%;
            overflow:auto;
        }
        .grid-view BoundField{
            align-items:center;
        }
        .auto-style1 {
            text-align: center;
        }
        .btn-container {
            display: flex;
            gap: 15px;
            margin-top: 15px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <!-- Form Section -->
            <div class="form-section">
                <h2>Doctor Management</h2>
                <div class="form-group">
                    <label for="txtLicense">License</label>
                    <asp:TextBox ID="txtLicense" runat="server"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtName">Name</label>
                    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtPhone">Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtEmail">Email</label>
                    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtSpecialization">Specialization</label>
                    <asp:TextBox ID="TxtSpecialization" runat="server"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtAddress">Address</label>
                    <asp:TextBox ID="txtAddress"  runat="server"></asp:TextBox>
                </div>
                <asp:Button ID="btnAddDoctor" runat="server" Text="Add Doctor" CssClass="btn-primary" OnClick="btnAddDoctor_Click" />
            </div>

            <!-- Grid Section -->
            <div class="grid-section">
                <div class="search-container">
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by License"></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-primary" OnClick="btnSearch_Click" />
                </div>
                <div class="auto-style1">
                <asp:GridView ID="gvDoctors" runat="server" CssClass="grid-view" AutoGenerateColumns="False" >
                    <Columns>
                        <asp:BoundField DataField="License" HeaderText="License" />
                        <asp:BoundField DataField="Name" HeaderText="Name" />
                        <asp:BoundField DataField="Phone_Number" HeaderText="Phone Number" />
                        <asp:BoundField DataField="Email" HeaderText="Email" />
                        <asp:BoundField DataField="Specialization" HeaderText="Specialization" />
                        <asp:BoundField DataField="Address" HeaderText="Address" />
                    </Columns>
                </asp:GridView>
                </div>
                
            </div>
        </div>
    </form>
</body>
</html>
