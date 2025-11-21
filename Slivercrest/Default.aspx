<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="SilvercrestPortal.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Silvercrest University - Employee Portal</title>
    <style>
        /* Global Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #000000;
            color: #FFFFFF;
            line-height: 1.6;
        }
        
        /* Header Styles */
        header {
            background-color: #450028;
            color: #D6A354;
            padding: 0.5rem 0;
        }
        
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .header-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo-container {
            border: 2px solid #D6A354;
            padding: 0.4rem 0.8rem;
            border-radius: 5px;
            text-align: center;
        }
        
        .logo {
            font-size: 1.5rem;
            font-weight: bold;
            color: #D6A354;
        }
        
        .university-name {
            font-size: 1.2rem;
            font-weight: 600;
            color: #D6A354;
            margin-bottom: 0.1rem;
        }
        
        .portal-subtitle {
            font-size: 0.9rem;
            color: #FFFFFF;
            font-weight: 400;
        }
        
        nav ul {
            display: flex;
            list-style: none;
        }
        
        nav ul li {
            margin-left: 1rem;
        }
        
        nav ul li a {
            color: #FFFFFF;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
            padding: 0.4rem 0.6rem;
            border-radius: 3px;
            font-size: 0.9rem;
        }
        
        nav ul li a:hover {
            color: #D6A354;
            background-color: rgba(0, 0, 0, 0.2);
        }
        
        /* Main Content Styles */
        main {
            padding: 2rem 0;
        }
        
        .welcome-section {
            background-color: #000000;
            padding: 2rem;
            border-radius: 8px;
            border: 2px solid #D6A354;
            margin-bottom: 2rem;
        }
        
        .welcome-section h1 {
            color: #D6A354;
            margin-bottom: 1rem;
            font-size: 2rem;
        }
        
        .welcome-section p {
            font-size: 1.1rem;
            color: #FFFFFF;
        }
        
        .role-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
        }
        
        .role-card {
            background-color: #000000;
            border-radius: 8px;
            padding: 1.5rem;
            border: 2px solid #D6A354;
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .role-card:hover {
            transform: translateY(-5px);
        }
        
        .role-card h3 {
            color: #D6A354;
            margin-bottom: 1rem;
            font-size: 1.4rem;
        }
        
        .role-card p {
            color: #FFFFFF;
            margin-bottom: 1.5rem;
        }
        
        .btn {
            display: inline-block;
            color: #FFFFFF;
            padding: 0.7rem 1.5rem;
            border-radius: 4px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
            font-size: 1rem;
        }
        
        .btn-lecturer {
            background-color: #E3C176;
            color: #000000;
        }
        
        .btn-lecturer:hover {
            background-color: #D6A354;
            color: #000000;
        }
        
        .btn-coordinator {
            background-color: #7A1C2D;
            color: #FFFFFF;
        }
        
        .btn-coordinator:hover {
            background-color: #9A2C42;
            color: #FFFFFF;
        }
        
        .btn-manager {
            background-color: transparent;
            border: 2px solid #D6A354;
            color: #D6A354;
        }
        
        .btn-manager:hover {
            background-color: #D6A354;
            color: #000000;
        }
        
        /* Footer Styles */
        footer {
            background-color: #000000;
            color: #FFFFFF;
            text-align: center;
            padding: 1.5rem 0;
            margin-top: 2rem;
            border-top: 2px solid #D6A354;
        }
        
        .footer-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .copyright {
            font-size: 0.9rem;
        }
        
        /* Responsive Styles */
        @media (max-width: 768px) {
            .header-top {
                flex-direction: column;
                text-align: center;
            }
            
            .logo-container {
                margin-bottom: 0.8rem;
            }
            
            nav ul {
                justify-content: center;
                flex-wrap: wrap;
            }
            
            nav ul li {
                margin: 0.3rem;
            }
            
            .footer-content {
                flex-direction: column;
                text-align: center;
            }
            
            .footer-content p {
                margin-bottom: 0.5rem;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <div class="container">
                <div class="header-top">
                    <div class="logo-container">
                        <div class="logo">Silvercrest</div>
                        <div class="university-name">Silvercrest University</div>
                        <div class="portal-subtitle">Employee Portal</div>
                    </div>
                    <nav>
                        <ul>
                            <li><a href="Default.aspx">Home</a></li>
                            <li><a href="About.aspx">About</a></li>
                            <li><a href="Contact.aspx">Contact</a></li>
                            <li><a href="LecturerClaimsForm.aspx">Lecturer Claims Form</a></li>
                            <li><a href="CoordinatorDashboard.aspx">Coordinator Dashboard</a></li>
                            <li><a href="AcademicManagerDashboard.aspx">Academic Manager Dashboard</a></li>
                            <li><a href="HRDashboard.aspx">HRDashboard</a></li>
                        </ul>
                    </nav>
                </div>
            </div>
        </header>
        
        <main>
            <div class="container">
                <section class="welcome-section">
                    <h1>Welcome, Silvercrest Staff</h1>
                    <p>This employee portal allows Lecturers to submit monthly claims, Programme Coordinators to review and fact-check claims, and the Academic Manager to approve or decline with reasoning. Use the buttons to proceed.</p>
                </section>
                
                <section class="role-section">
                    <div class="role-card">
                        <h3>Lecturers</h3>
                        <p>Submit and manage your monthly claims for approval.</p>
                        <asp:Button ID="btnLecturer" runat="server" Text="Access Lecturer Portal" CssClass="btn btn-lecturer" OnClick="btnLecturer_Click" />
                    </div>
                    
                    <div class="role-card">
                        <h3>Programme Coordinator</h3>
                        <p>Review and fact-check claims submitted by lecturers.</p>
                        <asp:Button ID="btnCoordinator" runat="server" Text="Access Coordinator Dashboard" CssClass="btn btn-coordinator" OnClick="btnCoordinator_Click" />
                    </div>
                    
                    <div class="role-card">
                        <h3>Academic Manager</h3>
                        <p>Approve or decline claims with detailed reasoning.</p>
                        <asp:Button ID="btnManager" runat="server" Text="Access Manager Dashboard" CssClass="btn btn-manager" OnClick="btnManager_Click" />
                    </div>
                </section>
            </div>
        </main>
        
        <footer>
            <div class="container">
                <div class="footer-content">
                    <p class="copyright">&copy; 2023 Silvercrest University. All rights reserved.</p>
                    <p>Employee Portal System</p>
                </div>
            </div>
        </footer>
    </form>
</body>
</html>