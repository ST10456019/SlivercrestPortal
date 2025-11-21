<%@ Page Title="Academic Manager Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AcademicManagerDashboard.aspx.cs" Inherits="SilvercrestPortal.AcademicManagerDashboard" %>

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
        
        .claims-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1rem;
        }
        
        .claims-table th {
            background-color: #450028;
            color: #D6B161;
            padding: 1rem;
            text-align: left;
            border: 1px solid #D6B161;
            font-weight: bold;
        }
        
        .claims-table td {
            padding: 1rem;
            border: 1px solid #D6B161;
            color: #D6B161;
            background-color: #2a2a2a;
        }
        
        .status-pending {
            color: #FFA500;
            font-weight: bold;
        }
        
        .status-approved {
            color: #00FF00;
            font-weight: bold;
        }
        
        .status-rejected {
            color: #FF6B6B;
            font-weight: bold;
        }
        
        .btn-action {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
            margin: 0.2rem;
            transition: all 0.3s;
        }
        
        .btn-approve {
            background-color: #00FF00;
            color: #000000;
        }
        
        .btn-reject {
            background-color: #FF6B6B;
            color: #000000;
        }
        
        .btn-view {
            background-color: #D6B161;
            color: #000000;
        }
        
        .btn-action:hover {
            opacity: 0.8;
            transform: translateY(-2px);
        }
        
        .action-buttons {
            display: flex;
            gap: 0.5rem;
            flex-wrap: wrap;
        }
        
        .no-claims {
            text-align: center;
            color: #D6B161;
            font-size: 1.2rem;
            padding: 2rem;
            background-color: #2a2a2a;
            border-radius: 6px;
            border: 1px solid #D6B161;
        }
        
        .search-filter {
            background-color: #2a2a2a;
            padding: 1.5rem;
            border-radius: 6px;
            border: 1px solid #D6B161;
            margin-bottom: 1.5rem;
        }
        
        .filter-group {
            display: flex;
            gap: 1rem;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .filter-label {
            color: #D6B161;
            font-weight: bold;
            margin-right: 0.5rem;
        }
        
        .filter-control {
            background-color: #1a1a1a;
            border: 1px solid #D6B161;
            color: #D6B161;
            padding: 0.5rem;
            border-radius: 4px;
        }
        
        /* Response Section Styles */
        .response-section {
            background-color: #2a2a2a;
            padding: 1rem;
            border-radius: 6px;
            border: 1px solid #D6B161;
            margin-top: 0.5rem;
            display: none;
        }
        
        .response-label {
            color: #D6B161;
            font-weight: bold;
            margin-bottom: 0.5rem;
            display: block;
        }
        
        .response-textarea {
            width: 100%;
            background-color: #1a1a1a;
            border: 1px solid #D6B161;
            color: #D6B161;
            padding: 0.8rem;
            border-radius: 4px;
            min-height: 80px;
            resize: vertical;
        }
        
        .response-buttons {
            display: flex;
            gap: 0.5rem;
            margin-top: 1rem;
        }
        
        .coordinator-status {
            font-size: 0.8rem;
            margin-top: 0.3rem;
            display: block;
        }
        
        .coordinator-approved {
            color: #00FF00;
        }
        
        .coordinator-rejected {
            color: #FF6B6B;
        }
        
        .coordinator-pending {
            color: #FFA500;
        }
    </style>

    <div class="dashboard-container">
        <h1 class="dashboard-title">Academic Manager Dashboard</h1>
        
        <!-- Statistics Section -->
        <div class="stats-section">
            <div class="stat-card">
                <div class="stat-number" id="totalClaims" runat="server">15</div>
                <div class="stat-label">Total Claims</div>
            </div>
            <div class="stat-card">
                <div class="stat-number" id="pendingClaims" runat="server">8</div>
                <div class="stat-label">Pending Final Review</div>
            </div>
            <div class="stat-card">
                <div class="stat-number" id="approvedClaims" runat="server">5</div>
                <div class="stat-label">Approved</div>
            </div>
            <div class="stat-card">
                <div class="stat-number" id="rejectedClaims" runat="server">2</div>
                <div class="stat-label">Rejected</div>
            </div>
        </div>
        
        <!-- Search and Filter Section -->
        <div class="search-filter">
            <div class="filter-group">
                <span class="filter-label">Status:</span>
                <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="filter-control" AutoPostBack="true" OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged">
                    <asp:ListItem Value="All">All Status</asp:ListItem>
                    <asp:ListItem Value="Pending">Pending</asp:ListItem>
                    <asp:ListItem Value="Approved">Approved</asp:ListItem>
                    <asp:ListItem Value="Rejected">Rejected</asp:ListItem>
                </asp:DropDownList>
                
                <span class="filter-label">Coordinator Status:</span>
                <asp:DropDownList ID="ddlCoordinatorFilter" runat="server" CssClass="filter-control" AutoPostBack="true" OnSelectedIndexChanged="ddlCoordinatorFilter_SelectedIndexChanged">
                    <asp:ListItem Value="All">All Reviews</asp:ListItem>
                    <asp:ListItem Value="Approved">Coordinator Approved</asp:ListItem>
                    <asp:ListItem Value="Rejected">Coordinator Rejected</asp:ListItem>
                    <asp:ListItem Value="Pending">Pending Coordinator</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>
        
        <!-- Claims Table -->
        <asp:Panel ID="pnlClaimsTable" runat="server">
            <table class="claims-table">
                <thead>
                    <tr>
                        <th>Name & Surname</th>
                        <th>Module Code</th>
                        <th>Claim Type</th>
                        <th>Hours Worked</th>
                        <th>Hourly Rate</th>
                        <th>Total (ZAR)</th>
                        <th>Coordinator Review</th>
                        <th>Final Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Claim 1 -->
                    <tr>
                        <td>Fikile Mthethwa</td>
                        <td>PROG6212</td>
                        <td>Monthly Claim</td>
                        <td>10.0</td>
                        <td>R600</td>
                        <td>R6000</td>
                        <td><span class="coordinator-approved">✓ Approved</span></td>
                        <td><span class="status-pending">Pending</span></td>
                        <td>
                            <div class="action-buttons">
                                <asp:Button ID="btnApprove1" runat="server" Text="Approve" CssClass="btn-action btn-approve" OnClick="btnApprove_Click" CommandArgument="1" />
                                <asp:Button ID="btnReject1" runat="server" Text="Reject" CssClass="btn-action btn-reject" OnClick="btnReject_Click" CommandArgument="1" />
                                <asp:Button ID="btnView1" runat="server" Text="View Details" CssClass="btn-action btn-view" OnClick="btnViewDetails_Click" CommandArgument="1" />
                            </div>
                            <div id="responseSection1" class="response-section">
                                <label class="response-label">Reason for Rejection:</label>
                                <asp:TextBox ID="txtRejectionReason1" runat="server" TextMode="MultiLine" CssClass="response-textarea" placeholder="Enter reason for rejection..."></asp:TextBox>
                                <div class="response-buttons">
                                    <asp:Button ID="btnConfirmReject1" runat="server" Text="Confirm Reject" CssClass="btn-action btn-reject" OnClick="btnConfirmReject_Click" CommandArgument="1" />
                                    <asp:Button ID="btnCancelReject1" runat="server" Text="Cancel" CssClass="btn-action btn-view" OnClientClick="hideResponseSection('responseSection1'); return false;" />
                                </div>
                            </div>
                        </td>
                    </tr>
                    
                    <!-- Claim 2 -->
                    <tr>
                        <td>Sarah Johnson</td>
                        <td>MATH4101</td>
                        <td>Monthly Claim</td>
                        <td>15.5</td>
                        <td>R550</td>
                        <td>R8525</td>
                        <td><span class="coordinator-approved">✓ Approved</span></td>
                        <td><span class="status-pending">Pending</span></td>
                        <td>
                            <div class="action-buttons">
                                <asp:Button ID="btnApprove2" runat="server" Text="Approve" CssClass="btn-action btn-approve" OnClick="btnApprove_Click" CommandArgument="2" />
                                <asp:Button ID="btnReject2" runat="server" Text="Reject" CssClass="btn-action btn-reject" OnClick="btnReject_Click" CommandArgument="2" />
                                <asp:Button ID="btnView2" runat="server" Text="View Details" CssClass="btn-action btn-view" OnClick="btnViewDetails_Click" CommandArgument="2" />
                            </div>
                            <div id="responseSection2" class="response-section">
                                <label class="response-label">Reason for Rejection:</label>
                                <asp:TextBox ID="txtRejectionReason2" runat="server" TextMode="MultiLine" CssClass="response-textarea" placeholder="Enter reason for rejection..."></asp:TextBox>
                                <div class="response-buttons">
                                    <asp:Button ID="btnConfirmReject2" runat="server" Text="Confirm Reject" CssClass="btn-action btn-reject" OnClick="btnConfirmReject_Click" CommandArgument="2" />
                                    <asp:Button ID="btnCancelReject2" runat="server" Text="Cancel" CssClass="btn-action btn-view" OnClientClick="hideResponseSection('responseSection2'); return false;" />
                                </div>
                            </div>
                        </td>
                    </tr>
                    
                    <!-- Claim 3 -->
                    <tr>
                        <td>David Chen</td>
                        <td>COMP5215</td>
                        <td>Monthly Claim</td>
                        <td>12.0</td>
                        <td>R650</td>
                        <td>R7800</td>
                        <td><span class="coordinator-approved">✓ Approved</span></td>
                        <td><span class="status-approved">Approved</span></td>
                        <td>
                            <div class="action-buttons">
                                <asp:Button ID="btnView3" runat="server" Text="View Details" CssClass="btn-action btn-view" OnClick="btnViewDetails_Click" CommandArgument="3" />
                            </div>
                        </td>
                    </tr>
                    
                    <!-- Claim 4 -->
                    <tr>
                        <td>Amanda Peters</td>
                        <td>BUSI3102</td>
                        <td>Monthly Claim</td>
                        <td>8.0</td>
                        <td>R580</td>
                        <td>R4640</td>
                        <td><span class="coordinator-rejected">✗ Rejected</span></td>
                        <td><span class="status-rejected">Rejected</span></td>
                        <td>
                            <div class="action-buttons">
                                <asp:Button ID="btnView4" runat="server" Text="View Details" CssClass="btn-action btn-view" OnClick="btnViewDetails_Click" CommandArgument="4" />
                            </div>
                        </td>
                    </tr>
                    
                    <!-- Claim 5 -->
                    <tr>
                        <td>Michael Brown</td>
                        <td>ENGI4203</td>
                        <td>Monthly Claim</td>
                        <td>20.0</td>
                        <td>R620</td>
                        <td>R12400</td>
                        <td><span class="coordinator-approved">✓ Approved</span></td>
                        <td><span class="status-pending">Pending</span></td>
                        <td>
                            <div class="action-buttons">
                                <asp:Button ID="btnApprove5" runat="server" Text="Approve" CssClass="btn-action btn-approve" OnClick="btnApprove_Click" CommandArgument="5" />
                                <asp:Button ID="btnReject5" runat="server" Text="Reject" CssClass="btn-action btn-reject" OnClick="btnReject_Click" CommandArgument="5" />
                                <asp:Button ID="btnView5" runat="server" Text="View Details" CssClass="btn-action btn-view" OnClick="btnViewDetails_Click" CommandArgument="5" />
                            </div>
                            <div id="responseSection5" class="response-section">
                                <label class="response-label">Reason for Rejection:</label>
                                <asp:TextBox ID="txtRejectionReason5" runat="server" TextMode="MultiLine" CssClass="response-textarea" placeholder="Enter reason for rejection..."></asp:TextBox>
                                <div class="response-buttons">
                                    <asp:Button ID="btnConfirmReject5" runat="server" Text="Confirm Reject" CssClass="btn-action btn-reject" OnClick="btnConfirmReject_Click" CommandArgument="5" />
                                    <asp:Button ID="btnCancelReject5" runat="server" Text="Cancel" CssClass="btn-action btn-view" OnClientClick="hideResponseSection('responseSection5'); return false;" />
                                </div>
                            </div>
                        </td>
                    </tr>
                    
                    <!-- Claim 6 -->
                    <tr>
                        <td>Lisa van der Merwe</td>
                        <td>LAWS5104</td>
                        <td>Monthly Claim</td>
                        <td>14.0</td>
                        <td>R700</td>
                        <td>R9800</td>
                        <td><span class="coordinator-rejected">✗ Rejected</span></td>
                        <td><span class="status-rejected">Rejected</span>
                            <span class="coordinator-status">Reason: Register for week 2 missing/not submitted</span>
                        </td>
                        <td>
                            <div class="action-buttons">
                                <asp:Button ID="btnView6" runat="server" Text="View Details" CssClass="btn-action btn-view" OnClick="btnViewDetails_Click" CommandArgument="6" />
                            </div>
                        </td>
                    </tr>
                    
                    <!-- Claim 7 -->
                    <tr>
                        <td>Thomas O'Reilly</td>
                        <td>SCIE3205</td>
                        <td>Monthly Claim</td>
                        <td>11.5</td>
                        <td>R590</td>
                        <td>R6785</td>
                        <td><span class="coordinator-pending">⏳ Pending</span></td>
                        <td><span class="status-pending">Pending</span></td>
                        <td>
                            <div class="action-buttons">
                                <asp:Button ID="btnView7" runat="server" Text="View Details" CssClass="btn-action btn-view" OnClick="btnViewDetails_Click" CommandArgument="7" />
                            </div>
                        </td>
                    </tr>
                </tbody>
            </table>
        </asp:Panel>
        
        <asp:Panel ID="pnlNoClaims" runat="server" Visible="false">
            <div class="no-claims">
                No claims found matching your criteria.
            </div>
        </asp:Panel>
    </div>

    <script>
        function showResponseSection(sectionId) {
            document.getElementById(sectionId).style.display = 'block';
        }

        function hideResponseSection(sectionId) {
            document.getElementById(sectionId).style.display = 'none';
            // Clear the textarea when hiding
            var textarea = document.querySelector('#' + sectionId + ' textarea');
            if (textarea) {
                textarea.value = '';
            }
        }
    </script>
</asp:Content>