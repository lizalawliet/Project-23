<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Home" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hospital Homepage</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Arial', sans-serif;
            background-color: #f4f4f4;
        }

        /* Header Section */
        .header {
            background-color: #00796b;
            color: white;
            padding: 20px;
            text-align: center;
        }

        .header h1 {
            margin: 0;
            font-size: 36px;
        }

        .header p {
            font-size: 18px;
            margin-top: 10px;
        }

        /* Navigation Bar */
        .navbar {
            display: flex;
            justify-content: space-between;
            background-color: #004d40;
            padding: 10px 20px;
            align-items: center;
        }

        .navbar .nav-links {
            display: flex;
            gap: 15px;
        }

        .navbar a {
            text-decoration: none;
            color: white;
            font-size: 16px;
            padding: 8px 15px;
            border-radius: 4px;
        }

        .navbar a:hover {
            background-color: #00695c;
        }

        /* Main Section */
        .main-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 50px;
            background-color: white;
        }

        .main-section .info {
            flex: 1;
            padding-right: 20px;
        }

        .main-section .info h2 {
            font-size: 32px;
            color: #00796b;
        }

        .main-section .info p {
            font-size: 18px;
            color: #555;
            margin: 20px 0;
        }

        .main-section .info .btn-group {
            display: flex;
            gap: 15px;
        }

        .main-section .info .btn-group a {
            text-decoration: none;
            background-color: #00796b;
            color: white;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 4px;
            display: inline-block;
        }

        .main-section .info .btn-group a:hover {
            background-color: #004d40;
        }

        .main-section .image {
            flex: 1;
        }

        .main-section .image img {
            max-width: 100%;
            border-radius: 10px;
        }

        /* Footer Section */
        footer {
            background-color: #004d40;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 50px;
        }

        footer p {
            margin: 0;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <h1>Welcome to Our Hospital</h1>
        <p>Providing Quality Care to the Community</p>
    </div>

    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="nav-links">
            <a href="#">Home</a>
            <a href="#">About Us</a>
            <a href="#">Services</a>
            <a href="#">Contact</a>
        </div>
        <div class="nav-links">
            <a href="#" onclick="document.location='Login.aspx'">Login as Doctor</a>
            <a href="#" onclick="document.location='Login.aspx'">Login as Admin</a>
        </div>
    </div>

    <!-- Main Section -->
    <div class="main-section">
        <div class="info">
            <h2>Compassionate Care, Advanced Medicine</h2>
            <p>
                Our hospital is dedicated to providing the highest quality medical care to our patients. 
                With state-of-the-art facilities and a team of highly skilled professionals, we are here for you every step of the way.
            </p>
            <div class="btn-group">
                <a href="Login.aspx">Doctor Login</a>
                <a href="Login.aspx">Admin Login</a>
            </div>
        </div>
        <div class="image">
            <img src="Hospital1.png" alt="Hospital">
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2024 Hospital Name. All Rights Reserved.</p>
    </footer>
</body>
</html>
