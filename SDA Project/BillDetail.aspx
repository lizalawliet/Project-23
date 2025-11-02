<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BillDetail.aspx.cs" Inherits="BillDetail" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hospital Bill Details</title>
    <style>
        /* Add your CSS here, similar to the previous one */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #265757, #3eb0b0);
        }

        .container {
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
            background: #ffffff;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }

        /* Header Styling */
        .bill-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .bill-header h1 {
            font-size: 28px;
            color: #004f6d;
            margin-bottom: 10px;
        }

        .bill-header p {
            font-size: 14px;
            color: #555;
        }

        /* Bill details */
        .bill-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }

        .bill-details p {
            font-size: 16px;
            margin: 5px 0;
            color: #333;
        }

        .bill-details .total {
            font-size: 22px;
            font-weight: bold;
            color: #3eb0b0;
            grid-column: span 2;
        }

        /* Search container */
        .search-container {
            text-align: center;
            margin-bottom: 20px;
        }

        .search-container input[type="text"] {
            padding: 8px;
            font-size: 16px;
            width: 50%;
            margin-right: 10px;
            border: 1px solid #ddd;
            border-radius: 8px;
        }

        .search-container button {
            padding: 8px 15px;
            background-color: #3eb0b0;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }

        .search-container button:hover {
            background-color: #265757;
        }

    </style>
</head>
<body>
    <div class="container">
        <!-- Bill Header Section -->
        <div class="bill-header">
            <h1>Hospital Bill</h1>
            <p>Generated on: <%= DateTime.Now.ToString("dd/MM/yyyy hh:mm tt") %></p>
        </div>

        <!-- Bill Details Section -->
        <div class="bill-details">
            <p><strong>Patient ID:</strong> <%= Request.QueryString["patientID"] %></p>
            <p><strong>Patient Name:</strong> <%= Request.QueryString["patientName"] %></p>
            <p><strong>Bill Date:</strong> <%= Request.QueryString["billDate"] %></p>
            <p><strong>Room Fee:</strong> <%= Request.QueryString["roomFee"] %> USD</p>
            <p><strong>Medicine Bill:</strong> <%= Request.QueryString["medicineBill"] %> USD</p>
            <p class="total"><strong>Total Amount:</strong> <%= Request.QueryString["totalAmount"] %> USD</p>
        </div>
    </div>
</body>
</html>
