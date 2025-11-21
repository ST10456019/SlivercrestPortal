<%@ Page Title="Lecturer Claims Form" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="LecturerClaimsForm.aspx.cs" Inherits="SilvercrestPortal.LecturerClaimsForm" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        /* Keep your existing styles, add these new ones */
        .calculation-section {
            background-color: #2a2a2a;
            border: 2px solid #D6B161;
            border-radius: 6px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
        }
        
        .calculation-result {
            background-color: #1a1a1a;
            border: 1px solid #D6B161;
            border-radius: 4px;
            padding: 1rem;
            text-align: center;
            font-size: 1.2rem;
            font-weight: bold;
            color: #D6B161;
        }
        
        .auto-calc-note {
            color: #D6B161;
            font-size: 0.9rem;
            font-style: italic;
            margin-top: 0.5rem;
        }
        
        .validation-summary {
            background-color: #450028;
            border: 1px solid #ff6b6b;
            border-radius: 4px;
            padding: 1rem;
            margin-bottom: 1rem;
            color: #ff6b6b;
        }
    </style>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        function calculateTotal() {
            var hours = parseFloat($('#<%= txtHoursWorked.ClientID %>').val()) || 0;
            var rate = parseFloat($('#<%= txtHourlyRate.ClientID %>').val()) || 0;
            var total = hours * rate;
            
            $('#<%= lblTotalAmount.ClientID %>').text('R ' + total.toFixed(2));
            $('#<%= hfTotalAmount.ClientID %>').val(total.toFixed(2));
            
            // Validate minimum amount
            if (total < 100) {
                $('#amountWarning').show();
            } else {
                $('#amountWarning').hide();
            }
        }

        function validateHours(input) {
            var hours = parseFloat(input.value) || 0;
            if (hours > 200) {
                alert('Warning: Hours worked cannot exceed 200 hours per month.');
                input.value = '200';
                calculateTotal();
            }
        }

        function validateRate(input) {
            var rate = parseFloat(input.value) || 0;
            if (rate > 1000) {
                alert('Warning: Hourly rate cannot exceed R 1000.');
                input.value = '1000';
                calculateTotal();
            }
        }

        $(document).ready(function () {
            // Attach event listeners for auto-calculation
            $('#<%= txtHoursWorked.ClientID %>').on('input', calculateTotal);
            $('#<%= txtHourlyRate.ClientID %>').on('input', calculateTotal);
            
            // Initial calculation
            calculateTotal();
        });
    </script>

    <div class="form-container">
        <h1 class="form-title">Monthly Claims Form</h1>
        
        <!-- Personal Information Section -->
        <div class="form-section">
            <h2 class="section-title">Personal Information</h2>
            
            <div class="form-group">
                <label class="form-label">Lecturer Name & Surname:</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter full name" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" 
                    ErrorMessage="Name is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label class="form-label">Employee ID:</label>
                <asp:TextBox ID="txtEmployeeID" runat="server" CssClass="form-control" placeholder="Enter employee ID" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmployeeID" runat="server" ControlToValidate="txtEmployeeID" 
                    ErrorMessage="Employee ID is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label class="form-label">Faculty:</label>
                <asp:DropDownList ID="ddlFaculty" runat="server" CssClass="form-control" required="true">
                    <asp:ListItem Value="">Select Faculty</asp:ListItem>
                    <asp:ListItem Value="Science">Faculty of Science</asp:ListItem>
                    <asp:ListItem Value="Arts">Faculty of Arts</asp:ListItem>
                    <asp:ListItem Value="Business">Faculty of Business</asp:ListItem>
                    <asp:ListItem Value="Engineering">Faculty of Engineering</asp:ListItem>
                    <asp:ListItem Value="Law">Faculty of Law</asp:ListItem>
                    <asp:ListItem Value="Medicine">Faculty of Medicine</asp:ListItem>
                    <asp:ListItem Value="Education">Faculty of Education</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvFaculty" runat="server" ControlToValidate="ddlFaculty" 
                    ErrorMessage="Faculty is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label class="form-label">Position:</label>
                <asp:TextBox ID="txtPosition" runat="server" CssClass="form-control" placeholder="Enter your position" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPosition" runat="server" ControlToValidate="txtPosition" 
                    ErrorMessage="Position is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>
        
        <!-- Claims Details Section -->
        <div class="form-section">
            <h2 class="section-title">Claims Details</h2>
            
            <div class="form-group">
                <label class="form-label">Month & Year:</label>
                <asp:TextBox ID="txtMonthYear" runat="server" CssClass="form-control" TextMode="Month" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvMonthYear" runat="server" ControlToValidate="txtMonthYear" 
                    ErrorMessage="Month and Year are required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label class="form-label">Module Code:</label>
                <asp:TextBox ID="txtModuleCode" runat="server" CssClass="form-control" placeholder="e.g., PROG6212" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvModuleCode" runat="server" ControlToValidate="txtModuleCode" 
                    ErrorMessage="Module code is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label class="form-label">Claim Type:</label>
                <asp:DropDownList ID="ddlClaimType" runat="server" CssClass="form-control" required="true">
                    <asp:ListItem Value="">Select Claim Type</asp:ListItem>
                    <asp:ListItem Value="Monthly Claim">Monthly Claim</asp:ListItem>
                    <asp:ListItem Value="Special Assignment">Special Assignment</asp:ListItem>
                    <asp:ListItem Value="Overtime">Overtime</asp:ListItem>
                    <asp:ListItem Value="Research">Research</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvClaimType" runat="server" ControlToValidate="ddlClaimType" 
                    ErrorMessage="Claim type is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label class="form-label">Hours Worked:</label>
                <asp:TextBox ID="txtHoursWorked" runat="server" CssClass="form-control" TextMode="Number" 
                    step="0.5" min="0.5" max="200" placeholder="Enter hours worked" 
                    onchange="validateHours(this)" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvHoursWorked" runat="server" ControlToValidate="txtHoursWorked" 
                    ErrorMessage="Hours worked is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvHoursWorked" runat="server" ControlToValidate="txtHoursWorked" 
                    Type="Double" MinimumValue="0.5" MaximumValue="200" 
                    ErrorMessage="Hours must be between 0.5 and 200" CssClass="validation-error" Display="Dynamic"></asp:RangeValidator>
            </div>
            
            <div class="form-group">
                <label class="form-label">Hourly Rate (ZAR):</label>
                <asp:TextBox ID="txtHourlyRate" runat="server" CssClass="form-control" TextMode="Number" 
                    step="0.01" min="0" max="1000" placeholder="Enter hourly rate" 
                    onchange="validateRate(this)" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvHourlyRate" runat="server" ControlToValidate="txtHourlyRate" 
                    ErrorMessage="Hourly rate is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvHourlyRate" runat="server" ControlToValidate="txtHourlyRate" 
                    Type="Double" MinimumValue="0" MaximumValue="1000" 
                    ErrorMessage="Hourly rate must be between R 0 and R 1000" CssClass="validation-error" Display="Dynamic"></asp:RangeValidator>
            </div>
            
            <div class="form-group">
                <label class="form-label">Any leaves taken:</label>
                <asp:TextBox ID="txtLeavesTaken" runat="server" CssClass="form-control" TextMode="Number" min="0" max="31" 
                    placeholder="Enter leaves taken (if any)"></asp:TextBox>
                <asp:RangeValidator ID="rvLeavesTaken" runat="server" ControlToValidate="txtLeavesTaken" 
                    Type="Integer" MinimumValue="0" MaximumValue="31" 
                    ErrorMessage="Leaves taken must be between 0 and 31" CssClass="validation-error" Display="Dynamic"></asp:RangeValidator>
            </div>
        </div>
        
        <!-- Auto-calculation Section -->
        <div class="calculation-section">
            <h2 class="section-title">Payment Calculation</h2>
            <div class="form-group">
                <label class="form-label">Total Amount:</label>
                <div class="calculation-result">
                    <asp:Label ID="lblTotalAmount" runat="server" Text="R 0.00"></asp:Label>
                </div>
                <div class="auto-calc-note">
                    * Amount calculated automatically based on hours worked and hourly rate
                </div>
                <div id="amountWarning" style="color: #ff6b6b; display: none; margin-top: 0.5rem;">
                    ⚠️ Warning: Total amount is less than R 100. Please verify your entries.
                </div>
            </div>
            <asp:HiddenField ID="hfTotalAmount" runat="server" Value="0" />
        </div>
        
        <!-- Supporting Details Section -->
        <div class="form-section">
            <h2 class="section-title">Supporting Details</h2>
            
            <div class="form-group">
                <label class="form-label">Attached Documents:</label>
                <asp:FileUpload ID="fileDocuments" runat="server" CssClass="form-control" multiple="true" />
                <small style="color: #D6B161; font-size: 0.9rem;">Upload supporting documents (timesheets, certificates, etc.)</small>
            </div>
            
            <div class="form-group">
                <label class="form-label">Leave Approval Form:</label>
                <asp:FileUpload ID="fileLeaveApproval" runat="server" CssClass="form-control" />
                <small style="color: #D6B161; font-size: 0.9rem;">Upload leave approval form if applicable</small>
            </div>
        </div>
        
        <!-- Employee Declaration -->
        <div class="form-section">
            <h2 class="section-title">Employee Declaration</h2>
            <div class="form-group">
                <asp:CheckBox ID="chkDeclaration" runat="server" required="true" />
                <label class="form-label" style="display: inline; margin-left: 0.5rem; font-weight: normal;">
                    I hereby declare that the information provided above is true and correct to the best of my knowledge. 
                    I understand that providing false information may result in disciplinary action.
                </label>
                <asp:CustomValidator ID="cvDeclaration" runat="server" 
                    ErrorMessage="You must accept the declaration" 
                    OnServerValidate="ValidateDeclaration" 
                    CssClass="validation-error" Display="Dynamic"></asp:CustomValidator>
            </div>
        </div>
        
        <asp:Button ID="btnSubmit" runat="server" Text="Submit Claim" CssClass="btn-submit" OnClick="btnSubmit_Click" />
    </div>

    <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
        <div class="success-message">
            <h2 class="success-title">FORM SUBMITTED</h2>
            <p class="success-text">Your claim has been successfully submitted for review.</p>
            <p class="success-text">You will be notified once your claim has been processed.</p>
            <asp:Button ID="btnReturnHome" runat="server" Text="Return to Homepage" CssClass="btn-home" OnClick="btnReturnHome_Click" />
        </div>
    </asp:Panel>
</asp:Content>