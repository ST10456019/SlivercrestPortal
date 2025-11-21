<%@ Page Title="HR Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="HRDashboard.aspx.cs" Inherits="SilvercrestPortal.HRDashboard" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .dashboard-container {
            background-color: #1a1a1a;
            padding: 2rem;
            border-radius: 8px;
            border: 2px solid #D6B161;
            box-shadow: 0 4px 20px rgba(214, 177, 97, 0.1);
            margin-bottom: 2rem;
        }
        
        .dashboard-title {
            color: #D6B161;
            text-align: center;
            margin-bottom: 2rem;
            font-size: 2.2rem;
            border-bottom: 1px solid #D6B161;
            padding-bottom: 1rem;
        }
        
        .stats-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 2rem;
        }
        
        .stat-card {
            background-color: #2a2a2a;
            padding: 1.5rem;
            border-radius: 6px;
            border: 1px solid #D6B161;
            text-align: center;
            cursor: pointer;
            transition: transform 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            border-color: #F4D03F;
        }
        
        .stat-number {
            color: #D6B161;
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 0.5rem;
        }
        
        .stat-label {
            color: #D6B161;
            font-size: 0.9rem;
        }
        
        .automation-section {
            background-color: #2a2a2a;
            padding: 1.5rem;
            border-radius: 6px;
            border: 1px solid #D6B161;
            margin-bottom: 1.5rem;
        }
        
        .section-title {
            color: #D6B161;
            margin-bottom: 1rem;
            font-size: 1.4rem;
            border-bottom: 1px solid #D6B161;
            padding-bottom: 0.5rem;
        }
        
        .automation-controls {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1rem;
            margin-bottom: 1rem;
        }
        
        .control-group {
            margin-bottom: 1rem;
        }
        
        .control-label {
            display: block;
            color: #D6B161;
            margin-bottom: 0.5rem;
            font-weight: bold;
        }
        
        .control-input {
            width: 100%;
            padding: 0.8rem;
            background-color: #1a1a1a;
            border: 1px solid #D6B161;
            border-radius: 4px;
            color: #D6B161;
        }
        
        .btn-automation {
            background-color: #D6B161;
            color: #000000;
            padding: 1rem 1.5rem;
            border: none;
            border-radius: 4px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
            margin-right: 0.5rem;
            margin-bottom: 0.5rem;
        }
        
        .btn-automation:hover {
            background-color: #F4D03F;
        }
        
        .btn-report {
            background-color: #17a2b8;
            color: white;
        }
        
        .btn-payment {
            background-color: #28a745;
            color: white;
        }
        
        .btn-management {
            background-color: #6f42c1;
            color: white;
        }
        
        .results-panel {
            background-color: #1a1a1a;
            border: 1px solid #D6B161;
            border-radius: 4px;
            padding: 1rem;
            margin-top: 1rem;
            max-height: 300px;
            overflow-y: auto;
        }
        
        .result-item {
            padding: 0.5rem;
            border-bottom: 1px solid #2a2a2a;
            color: #D6B161;
        }
        
        .report-preview {
            background-color: #2a2a2a;
            border: 1px solid #D6B161;
            border-radius: 4px;
            padding: 1rem;
            margin-top: 1rem;
        }
    </style>

    <div class="dashboard-container">
        <h1 class="dashboard-title">HR Management Dashboard</h1>
        
        <!-- Statistics Section -->
        <div class="stats-section">
            <div class="stat-card" onclick="showSection('payments')">
                <div class="stat-number" id="totalApprovedClaims" runat="server">0</div>
                <div class="stat-label">Approved Claims</div>
            </div>
            <div class="stat-card" onclick="showSection('payments')">
                <div class="stat-number" id="totalPaymentAmount" runat="server">R 0.00</div>
                <div class="stat-label">Total Payment Due</div>
            </div>
            <div class="stat-card" onclick="showSection('reports')">
                <div class="stat-number" id="pendingReports" runat="server">0</div>
                <div class="stat-label">Pending Reports</div>
            </div>
            <div class="stat-card" onclick="showSection('management')">
                <div class="stat-number" id="activeLecturers" runat="server">0</div>
                <div class="stat-label">Active Lecturers</div>
            </div>
        </div>
        
        <!-- Payment Processing Automation -->
        <div class="automation-section" id="paymentsSection">
            <h2 class="section-title">Payment Processing Automation</h2>
            
            <div class="automation-controls">
                <div class="control-group">
                    <label class="control-label">Payment Period:</label>
                    <asp:DropDownList ID="ddlPaymentPeriod" runat="server" CssClass="control-input">
                        <asp:ListItem Value="current">Current Month</asp:ListItem>
                        <asp:ListItem Value="previous">Previous Month</asp:ListItem>
                        <asp:ListItem Value="quarter">This Quarter</asp:ListItem>
                        <asp:ListItem Value="custom">Custom Range</asp:ListItem>
                    </asp:DropDownList>
                </div>
                
                <div class="control-group">
                    <label class="control-label">Payment Batch:</label>
                    <asp:TextBox ID="txtBatchReference" runat="server" CssClass="control-input" 
                        placeholder="e.g., PAY-2024-01"></asp:TextBox>
                </div>
            </div>
            
            <asp:Button ID="btnGeneratePayments" runat="server" Text="Generate Payment Batch" 
                CssClass="btn-automation btn-payment" OnClick="btnGeneratePayments_Click" />
            <asp:Button ID="btnExportPayroll" runat="server" Text="Export to Payroll" 
                CssClass="btn-automation btn-payment" OnClick="btnExportPayroll_Click" />
            <asp:Button ID="btnProcessPayments" runat="server" Text="Mark as Paid" 
                CssClass="btn-automation btn-payment" OnClick="btnProcessPayments_Click" />
            
            <asp:Panel ID="pnlPaymentResults" runat="server" CssClass="results-panel" Visible="false">
                <asp:Label ID="lblPaymentResults" runat="server" Text=""></asp:Label>
            </asp:Panel>
        </div>
        
        <!-- Report Generation Automation -->
        <div class="automation-section" id="reportsSection">
            <h2 class="section-title">Report Generation Automation</h2>
            
            <div class="automation-controls">
                <div class="control-group">
                    <label class="control-label">Report Type:</label>
                    <asp:DropDownList ID="ddlReportType" runat="server" CssClass="control-input">
                        <asp:ListItem Value="monthly">Monthly Claims Summary</asp:ListItem>
                        <asp:ListItem Value="faculty">Faculty-wise Breakdown</asp:ListItem>
                        <asp:ListItem Value="payment">Payment Schedule</asp:ListItem>
                        <asp:ListItem Value="audit">Audit Trail</asp:ListItem>
                    </asp:DropDownList>
                </div>
                
                <div class="control-group">
                    <label class="control-label">Date Range:</label>
                    <div style="display: flex; gap: 0.5rem;">
                        <asp:TextBox ID="txtReportStartDate" runat="server" CssClass="control-input" 
                            TextMode="Date" style="flex: 1;"></asp:TextBox>
                        <asp:TextBox ID="txtReportEndDate" runat="server" CssClass="control-input" 
                            TextMode="Date" style="flex: 1;"></asp:TextBox>
                    </div>
                </div>
            </div>
            
            <asp:Button ID="btnGenerateReport" runat="server" Text="Generate Report" 
                CssClass="btn-automation btn-report" OnClick="btnGenerateReport_Click" />
            <asp:Button ID="btnExportExcel" runat="server" Text="Export to Excel" 
                CssClass="btn-automation btn-report" OnClick="btnExportExcel_Click" />
            <asp:Button ID="btnExportPDF" runat="server" Text="Export to PDF" 
                CssClass="btn-automation btn-report" OnClick="btnExportPDF_Click" />
            
            <asp:Panel ID="pnlReportPreview" runat="server" CssClass="report-preview" Visible="false">
                <asp:GridView ID="gvReportData" runat="server" CssClass="claims-table" 
                    AutoGenerateColumns="true" Visible="false">
                </asp:GridView>
                <asp:Label ID="lblReportSummary" runat="server" Text=""></asp:Label>
            </asp:Panel>
        </div>
        
        <!-- Lecturer Management Automation -->
        <div class="automation-section" id="managementSection">
            <h2 class="section-title">Lecturer Data Management</h2>
            
            <div class="automation-controls">
                <div class="control-group">
                    <label class="control-label">Search Lecturer:</label>
                    <asp:TextBox ID="txtSearchLecturer" runat="server" CssClass="control-input" 
                        placeholder="Search by name or employee ID"></asp:TextBox>
                </div>
                
                <div class="control-group">
                    <label class="control-label">Faculty Filter:</label>
                    <asp:DropDownList ID="ddlFacultyFilter" runat="server" CssClass="control-input">
                        <asp:ListItem Value="">All Faculties</asp:ListItem>
                        <asp:ListItem Value="Science">Science</asp:ListItem>
                        <asp:ListItem Value="Arts">Arts</asp:ListItem>
                        <asp:ListItem Value="Business">Business</asp:ListItem>
                        <asp:ListItem Value="Engineering">Engineering</asp:ListItem>
                        <asp:ListItem Value="Law">Law</asp:ListItem>
                        <asp:ListItem Value="Medicine">Medicine</asp:ListItem>
                        <asp:ListItem Value="Education">Education</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            
            <asp:Button ID="btnSearchLecturers" runat="server" Text="Search Lecturers" 
                CssClass="btn-automation btn-management" OnClick="btnSearchLecturers_Click" />
            <asp:Button ID="btnExportLecturerData" runat="server" Text="Export Lecturer Data" 
                CssClass="btn-automation btn-management" OnClick="btnExportLecturerData_Click" />
            <asp:Button ID="btnGenerateContracts" runat="server" Text="Generate Contract Reports" 
                CssClass="btn-automation btn-management" OnClick="btnGenerateContracts_Click" />
            
            <asp:Panel ID="pnlLecturerResults" runat="server" CssClass="results-panel" Visible="false">
                <asp:GridView ID="gvLecturers" runat="server" CssClass="claims-table" 
                    AutoGenerateColumns="true" Visible="false">
                </asp:GridView>
                <asp:Label ID="lblManagementResults" runat="server" Text=""></asp:Label>
            </asp:Panel>
        </div>
    </div>

    <script>
        function showSection(section) {
            // Simple section navigation
            document.getElementById('paymentsSection').style.display = section === 'payments' ? 'block' : 'none';
            document.getElementById('reportsSection').style.display = section === 'reports' ? 'block' : 'none';
            document.getElementById('managementSection').style.display = section === 'management' ? 'block' : 'none';
        }
        
        // Show payments section by default
        document.addEventListener('DOMContentLoaded', function() {
            showSection('payments');
        });
    </script>
</asp:Content>
