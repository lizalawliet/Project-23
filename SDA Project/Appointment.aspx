 <%@ Page Language="C#" AutoEventWireup="true" CodeFile="Appointment.aspx.cs" Inherits="Patients" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Patient Registration</title>
    <style>
        /* General Styling */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #265757, #3eb0b0);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; 
            color: #ffffff;
            overflow: hidden; 
        }

        form {
            width: 100%;
            max-width: 400px; 
            background-color: #ffffff;
            padding: 5px 20px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            color: #265757;
            box-sizing: border-box; 
        }

        h1 {
            text-align: center;
            color: #2E7D7D;
            margin-bottom: 10px;
            font-size: 1.5rem;
        }

        .form-group {
            margin-bottom: 5px; 
            position: relative;
        }

        .form-group label {
            font-weight: bold;
            font-size: 0.9rem;
            display: block;
            margin-bottom: 3px;
        }

        .form-group input, 
        .form-group select, 
        .form-group textarea {
            width: 95%;
            padding: 5px; 
            border: 1px solid #3eb0b0;
            border-radius: 5px;
            font-size: 0.9rem;
            background-color: #f9f9f9;
            color: #265757;
            transition: 0.3s;
        }

        .form-group input:focus, 
        .form-group select:focus, 
        .form-group textarea:focus {
            border-color: #265757;
            outline: none;
            box-shadow: 0 0 5px rgba(62, 176, 176, 0.6);
        }

        .btn-submit {
            background: linear-gradient(90deg, #3eb0b0, #265757);
            color: #ffffff;
            border: none;
            padding: 6px; 
            font-size: 1rem;
            font-weight: bold;
            border-radius: 5px;
            cursor: pointer;
            text-transform: uppercase;
            transition: 0.3s;
            width: 100%;
        }

        .btn-submit:hover {
            background: linear-gradient(90deg, #265757, #3eb0b0);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        .form-group input[type="datetime-local"] {
            padding-right: 10px;
        }

        .form-footer {
            margin-top: 5px;
            text-align: center;
            font-size: 0.8rem;
            color: #3eb0b0;
        }

        /* Responsive Design */
        @media (max-width: 600px) {
            form {
                padding: 6px; /* Reduced padding for smaller screens */
            }

            h1 {
                font-size: 1.2rem;
            }

            .btn-submit {
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Appointment Registration</h1>

        <!-- ID -->
        <div class="form-group">
            <label for="txtID">ID</label>
            <asp:TextBox ID="TxtID" runat="server" CssClass="form-control" Placeholder="Enter patient ID"></asp:TextBox>
        </div>

        <!-- Name -->
        <div class="form-group">
            <label for="txtName">Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" Placeholder="Enter patient name"></asp:TextBox>
        </div>

        <!-- Age -->
        <div class="form-group">
            <label for="txtAge">Age</label>
            <asp:TextBox ID="txtAge" runat="server" CssClass="form-control" Placeholder="Enter patient age"></asp:TextBox>
        </div>

        <!-- Gender -->
        <div class="form-group">
            <label for="ddlGender">Gender</label>
            <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                <asp:ListItem Text="Select Gender" Value="" />
                <asp:ListItem Text="Male" Value="Male" />
                <asp:ListItem Text="Female" Value="Female" />
                <asp:ListItem Text="Other" Value="Other" />
            </asp:DropDownList>
        </div>

        <!-- Weight -->
        <div class="form-group">
            <label for="txtWeight">Weight</label>
            <asp:TextBox ID="txtWeight" runat="server" CssClass="form-control" Placeholder="Enter Weight"></asp:TextBox>
        </div>

        <!-- PhNo -->
        <div class="form-group">
            <label for="txtPhNo">Phone Number</label>
            <asp:TextBox ID="TxtPhNo" runat="server" CssClass="form-control" Placeholder="Enter patient Phone Number"></asp:TextBox>
        </div>

        <!-- Date and Time -->
        <div class="form-group">
            <label for="txtDateTime">Date and Time</label>
            <asp:TextBox ID="txtDateTime" runat="server" CssClass="form-control" TextMode="DateTimeLocal" Placeholder="Select date and time"></asp:TextBox>
        </div>

        <!-- Submit Button -->
        <div>
            <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn-submit" OnClick="btnSubmit_Click" />
        </div>

        <div class="form-footer">
            <p>Hospital Management System</p>
        </div>
    </form>
</body>
</html>
