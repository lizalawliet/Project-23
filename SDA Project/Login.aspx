<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Page</title>
    <style>
        /* General styling */
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #265757, #3eb0b0);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        /* Container styling */
        .login-container {
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.1);
            padding: 30px;
            width: 300px;
            text-align: center;
        }

        /* Header styling */
        .login-header {
            color: #2E7D7D;
            font-size: 24px;
            margin-bottom: 20px;
        }

        /* Form label and input styling */
        .login-form label {
            display: block;
            text-align: left;
            font-size: 14px;
            color: #555;
            margin-bottom: 5px;
        }

        .login-form input {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }

        /* Button styling */
        .login-form btnLogin {
             background: linear-gradient(90deg, #3eb0b0, #265757);
            color: #ffffff;
            border: none;
            padding: 10px; 
            font-size: 1rem;
            font-weight: bold;
            border-radius: 5px;
            cursor: pointer;
            text-transform: uppercase;
            transition: 0.3s;
            width: 100%;
        }
        .login-form btnLogin:hover{
            background: linear-gradient(90deg, #265757, #3eb0b0);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        /* Footer text styling */
        .footer-text {
            font-size: 12px;
            color: #888;
            margin-top: 15px;
        }

        .footer-text a {
            color: #2E7D7D;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h2 class="login-header">Login</h2>

            <div class="login-form">
                <asp:Label ID="lblUsername" runat="server" Text="Username" AssociatedControlID="txtUsername"></asp:Label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username"></asp:TextBox>

                <asp:Label ID="lblPassword" runat="server" Text="Password" AssociatedControlID="txtPassword"></asp:Label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter your password"></asp:TextBox>

                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-primary" style="color: #FFFFFF; background: linear-gradient(90deg, #265757, #3eb0b0); cursor: pointer; border-radius:5px; font-weight:bold" OnClick="btnLogin_Click"  />

                <p class="footer-text">
                    Don't have an account? <a href="Register.aspx">Register</a>
                </p>
            </div>
        </div>
    </form>
</body>
</html>
