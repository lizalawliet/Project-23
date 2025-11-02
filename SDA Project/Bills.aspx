<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Bills.aspx.cs" Inherits="Bills" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bill Management</title>
    <style>
        /* General Body Styling */
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to bottom, #1b4965, #3eb0b0);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #ffffff;
        }

        /* Form Container */
        .container {
            background: #ffffff;
            width: 500px;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
            color: #1b4965;
        }

        /* Form Grid */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px 30px;
        }

        .form-group {
            text-align: left;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #1b4965;
        }

        .form-group input, 
        .form-group select {
            width: 100%;
            padding: 10px;
            border: 1px solid #3eb0b0;
            border-radius: 8px;
            background: #f4f9fc;
            font-size: 14px;
            color: #333;
            transition: all 0.3s ease;
        }

        .form-group input:focus, 
        .form-group select:focus {
            border-color: #1b4965;
            outline: none;
            background: #ffffff;
        }

        /* Buttons */
        .buttons {
            margin-top: 20px;
            text-align: center;
        }

        .buttons button, 
        .buttons .asp-button {
            width: 100%;
            background: linear-gradient(to right, #1b4965, #3eb0b0);
            color: #ffffff;
            font-weight: bold;
            font-size: 15px;
            padding: 12px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .buttons button:hover, 
        .buttons .asp-button:hover {
            background: linear-gradient(to right, #3eb0b0, #1b4965);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
        }

        /* Responsive Design */
        @media (max-width: 600px) {
            .container {
                width: 95%;
            }
            .form-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <!-- Header -->
            <div class="header">
                <h2>Bill Management</h2>
                <p>Generate bills for patients</p>
            </div>

            <!-- Generate Bill Section -->
            <div class="form-grid">
                <div class="form-group">
                    <label for="txtPatientID">Patient ID:</label>
                    <asp:TextBox ID="txtPatientID" runat="server" Placeholder="Enter Patient ID"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtPatientName">Patient Name:</label>
                    <asp:TextBox ID="txtPatientName" runat="server" Placeholder="Enter Patient Name"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtRoomFee">Room Fee:</label>
                    <asp:TextBox ID="txtRoomFee" runat="server" Placeholder="Enter Room Fee"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtMedicineBill">Medicine Bill:</label>
                    <asp:TextBox ID="txtMedicineBill" runat="server" Placeholder="Enter Medicine Bill"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtBillDate">Bill Date:</label>
                    <asp:TextBox ID="txtBillDate" runat="server" Placeholder="Select Date" TextMode="DateTimeLocal"></asp:TextBox>
                </div>
                
                
            </div>
            <div class="buttons">
                <asp:Button ID="btnGenerateBill" runat="server" Text="Generate Bill" CssClass="asp-button" OnClick="btnGenerateBill_Click" />
            </div>
        </div>
    </form>
</body>
</html>
