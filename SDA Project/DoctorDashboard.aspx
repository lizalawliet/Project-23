<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DoctorDashboard.aspx.cs" Inherits="DoctorDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hospital Management Dashboard</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background-color: #f0f4f8;
            color: #333;
        }

        /* Dashboard Layout */
        #form1 {
            display: flex;
            height: 100vh;
        }

        /* Sidebar Navigation */
        .sidebar {
            width: 250px;
            background-color: #265757;
            color: #fff;
            padding: 20px;
            display: flex;
            flex-direction: column;
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 20px;
            font-size: 1.5em;
        }

        .sidebar a {
            color: #fff;
            padding: 10px;
            text-decoration: none;
            display: block;
            border-radius: 4px;
            margin-bottom: 10px;
            transition: background-color 0.3s ease;
        }

        .sidebar a:hover {
            background-color: #3eb0b0;
        }

        .sidebar a.active {
            background-color: #3eb0b0;
        }

        /* Main Content Area */
        .main-content {
            flex: 1;
            padding: 20px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #ccc;
        }

        .header h1 {
            font-size: 2em;
            color: #3eb0b0;
        }

        .header .user-info {
            font-size: 1em;
            color: #555;
        }

        /* Cards Section */
        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .card {
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .card h3 {
            margin-bottom: 10px;
            font-size: 1.2em;
        }

        .card p {
            color: #777;
        }

        .card a {
            text-decoration: none;
            color: #3eb0b0;
            font-weight: bold;
            display: inline-block;
            margin-top: 10px;
        }

        .card a:hover {
            color: #265757;
        }
        .auto-style1 {
            color: #006666;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>Hospital Management</h2>
            <a href="Dashboard.aspx" class="active">Dashboard</a>
            <a href="Medicine.aspx">Add Medicine</a>
            <a href="Dr_Patient.aspx">Patients</a>
            <a href="Home.aspx">Logout</a>
        </div>
        <div class="main-content">
            <div class="header">
                <h1 class="auto-style1">Welcome to Doctor Dashboard</h1>
                <div class="user-info">
                    <span>Logged in as: <strong>Doctor</strong></span>
                </div>
            </div>

            <!-- Cards Section -->
            <div class="cards">
                <div class="card">
                    <h3>Total Patients</h3>
                    <p>View all registered patients</p>
                    <a href="Dr_Patient.aspx">View Patients</a>
                </div>
                <div class="card">
                    <h3>Upcoming Appointments</h3>
                    <p>Add appointments</p>
                    <a href="Appointment.aspx">View Appointments</a>
                </div>
                <div class="card">
                    <h3>Doctors</h3>
                    <p>Manage doctors' profiles</p>
                    <a href="Doctor.aspx">View Doctors</a>
                </div>
                
            </div>
        </div>
    </form>
</body>
</html>
