<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Patients.aspx.cs" Inherits="Patients" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Patient Management</title>
    <style>
        /* General Styling */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #255d6b, #3eb0b0);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #ffffff;
            overflow: hidden;
        }

        form {
            width: 90%;
            max-width: 900px;
            height: 90%; 
            background-color: #ffffff;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
            color: #255d6b;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        h1 {
            text-align: center;
            color: #3eb0b0;
            margin-bottom: 20px;
            font-size: 1.8rem;
        }

        /* Search Box Styling */
        .search-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .search-box {
            flex: 1;
            padding: 10px;
            font-size: 1rem;
            border: 2px solid #3eb0b0;
            border-radius: 5px;
        }

        .search-button {
            padding: 10px 15px;
            font-size: 1rem;
            background-color: #3eb0b0;
            color: #ffffff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-left: 10px;
            text-transform: uppercase;
            transition: background-color 0.3s ease;
        }

        .search-button:hover {
            background-color: #255d6b;
        }

        /* GridView Styling */
        .gridview-container {
            margin-top: 20px;
            max-height: 400px;
            overflow-y: auto;
            overflow-x: auto;
            border: 1px solid #3eb0b0;
        }

        .gridview {
            width: 100%;
            border-collapse: collapse;
            border: 1px solid #3eb0b0;
            margin: 0 auto;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        .gridview th,
        .gridview td {
            padding: 10px;
            text-align: center;
            border: 1px solid #3eb0b0;
        }

        .gridview th {
            background-color: #255d6b;
            color: #ffffff;
            font-size: 1rem;
        }

        .gridview td {
            background-color: #f9f9f9;
            color: #255d6b;
            font-size: 0.9rem;
        }

        /* Unique Button Styling */
        .btn-container {
            display: flex;
            justify-content: space-evenly;
            gap: 15px;
            margin-top: 20px;
        }

        .btn-edit {
            padding: 8px 20px;
            font-size: 0.9rem;
            background-color: #3eb0b0;
            color: #ffffff;
            border: 2px solid #3eb0b0;
            border-radius: 10px;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
            box-shadow: 0 5px 10px rgba(0, 0, 0, 0.2);
        }

        .btn-edit:hover {
            background-color: #ffffff;
            color: #3eb0b0;
            border-color: #255d6b;
        }

        .btn-delete {
            padding: 8px 20px;
            font-size: 0.9rem;
            background-color: #ff6b6b;
            color: #ffffff;
            border: 2px solid #ff6b6b;
            border-radius: 10px;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
            box-shadow: 0 5px 10px rgba(0, 0, 0, 0.2);
        }

        .btn-delete:hover {
            background-color: #ffffff;
            color: #ff6b6b;
            border-color: #d64545;
        }

        /* Responsive Design */
        @media (max-width: 600px) {
            h1 {
                font-size: 1.5rem;
            }

            .gridview th,
            .gridview td {
                padding: 8px;
                font-size: 0.8rem;
            }

            .btn-edit,
            .btn-delete {
                font-size: 0.8rem;
                padding: 5px 15px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Patient Management</h1>
        
        <!-- Search Section -->
        <div class="search-container">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-box" placeholder="Search by Name"></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="search-button" OnClick="btnSearch_Click" />
        </div>

        <!-- GridView Section -->
        <div class="gridview-container">
            <asp:GridView ID="gvPatients" runat="server" CssClass="gridview" AutoGenerateColumns="False" >
                
                <Columns>
                    <asp:TemplateField>
            <ItemTemplate>
                <asp:CheckBox ID="chkSelect" runat="server" />
            </ItemTemplate>
        </asp:TemplateField>
                    <asp:BoundField DataField="ID" HeaderText="ID" />
                    <asp:BoundField DataField="Name" HeaderText="Name" />
                    <asp:BoundField DataField="Age" HeaderText="Age" />
                    <asp:BoundField DataField="Gender" HeaderText="Gender" />
                    <asp:BoundField DataField="Weight" HeaderText="Weight" />
                    <asp:BoundField DataField="PhNo" HeaderText="Phone Number" />
                    <asp:BoundField DataField="DateTime" HeaderText="DateTime" />
                </Columns>
            </asp:GridView>
        </div>

        <!-- Action Buttons Section -->
        <div class="btn-container">
            <asp:Button ID="btnEditSelected" runat="server" Text="Appointment" CssClass="btn-edit" OnClick="btnEditSelected_Click"  />
            <asp:Button ID="btnDeleteSelected" runat="server" Text="Delete Patient" CssClass="btn-delete" OnClick="btnDeleteSelected_Click"  />
        </div>

        <!-- Hidden Field to store the selected patient ID -->
        <asp:HiddenField ID="hfSelectedPatientId" runat="server" />
    </form>
</body>
</html>
