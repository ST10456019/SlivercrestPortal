using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SilvercrestPortal
{
    public partial class AcademicManagerDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initialize dashboard statistics
                UpdateDashboardStats();
            }
        }

        protected void UpdateDashboardStats()
        {
            // In a real application, these would come from a database
            totalClaims.InnerText = "15";
            pendingClaims.InnerText = "8";
            approvedClaims.InnerText = "5";
            rejectedClaims.InnerText = "2";
        }

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            try
            {
                Button btn = (Button)sender;
                string claimId = btn.CommandArgument;

                // In a real application, update the claim status in database
                // For demo purposes, we'll just show a success message

                ScriptManager.RegisterStartupScript(this, this.GetType(), "approveSuccess",
                    string.Format("alert('Claim #{0} has been approved successfully.');", claimId), true);

                // Refresh the page to show updated status
                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                // FIXED: Actually use the exception variable
                System.Diagnostics.Debug.WriteLine(string.Format("Error in btnApprove_Click: {0}", ex.Message));

                ScriptManager.RegisterStartupScript(this, this.GetType(), "approveError",
                    "alert('Error approving claim. Please try again.');", true);
            }
        }

        protected void btnReject_Click(object sender, EventArgs e)
        {
            try
            {
                Button btn = (Button)sender;
                string claimId = btn.CommandArgument;

                // Show the response section for this claim
                ScriptManager.RegisterStartupScript(this, this.GetType(), "showResponse",
                    string.Format("showResponseSection('responseSection{0}');", claimId), true);
            }
            catch (Exception ex)
            {
                // FIXED: Actually use the exception variable
                System.Diagnostics.Debug.WriteLine(string.Format("Error in btnReject_Click: {0}", ex.Message));

                ScriptManager.RegisterStartupScript(this, this.GetType(), "rejectError",
                    "alert('Error processing rejection. Please try again.');", true);
            }
        }

        protected void btnConfirmReject_Click(object sender, EventArgs e)
        {
            try
            {
                Button btn = (Button)sender;
                string claimId = btn.CommandArgument;

                // Find the rejection reason textbox
                TextBox txtReason = FindControl(string.Format("txtRejectionReason{0}", claimId)) as TextBox;
                string rejectionReason = txtReason != null ? txtReason.Text.Trim() : "No reason provided";

                if (string.IsNullOrEmpty(rejectionReason) || rejectionReason == "Enter reason for rejection...")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "reasonRequired",
                        "alert('Please provide a reason for rejection.');", true);
                    return;
                }

                // In a real application, update the claim status in database with rejection reason
                // For demo purposes, we'll just show a success message

                ScriptManager.RegisterStartupScript(this, this.GetType(), "rejectSuccess",
                    string.Format("alert('Claim #{0} has been rejected. Reason: {1}');", claimId, rejectionReason), true);

                // Refresh the page to show updated status
                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                // FIXED: Actually use the exception variable
                System.Diagnostics.Debug.WriteLine(string.Format("Error in btnConfirmReject_Click: {0}", ex.Message));

                ScriptManager.RegisterStartupScript(this, this.GetType(), "rejectError",
                    "alert('Error rejecting claim. Please try again.');", true);
            }
        }

        protected void btnViewDetails_Click(object sender, EventArgs e)
        {
            try
            {
                Button btn = (Button)sender;
                string claimId = btn.CommandArgument;

                // In a real application, redirect to a detailed view page
                // or show a modal with claim details, documents, and coordinator feedback

                string detailsMessage = string.Format("Viewing details for Claim #{0}.\n\n" +
                                      "In a real application, this would show:\n" +
                                      "- Full claim form details\n" +
                                      "- Submitted documents\n" +
                                      "- Coordinator review comments\n" +
                                      "- Previous status history", claimId);

                ScriptManager.RegisterStartupScript(this, this.GetType(), "viewDetails",
                    string.Format("alert('{0}');", detailsMessage.Replace("'", "\\'")), true);
            }
            catch (Exception ex)
            {
                // FIXED: Actually use the exception variable
                System.Diagnostics.Debug.WriteLine(string.Format("Error in btnViewDetails_Click: {0}", ex.Message));

                ScriptManager.RegisterStartupScript(this, this.GetType(), "viewError",
                    "alert('Error loading claim details. Please try again.');", true);
            }
        }

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            // In a real application, filter the claims table based on selected status
            string selectedStatus = ddlStatusFilter.SelectedValue;
            FilterClaims(selectedStatus, ddlCoordinatorFilter.SelectedValue);
        }

        protected void ddlCoordinatorFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            // In a real application, filter the claims table based on coordinator status
            string selectedCoordinatorStatus = ddlCoordinatorFilter.SelectedValue;
            FilterClaims(ddlStatusFilter.SelectedValue, selectedCoordinatorStatus);
        }

        private void FilterClaims(string status, string coordinatorStatus)
        {
            // In a real application, this would filter the database results
            // For demo purposes, we'll just show/hide the table based on filters

            if (status == "All" && coordinatorStatus == "All")
            {
                if (pnlClaimsTable != null) pnlClaimsTable.Visible = true;
                if (pnlNoClaims != null) pnlNoClaims.Visible = false;
            }
            else
            {
                // Simulate filtering - in real app, this would be database query
                if (pnlClaimsTable != null) pnlClaimsTable.Visible = true;
                if (pnlNoClaims != null) pnlNoClaims.Visible = false;

                // Show message if no claims match specific coordinator filter
                if (coordinatorStatus == "Rejected")
                {
                    // In real app, check if any claims match
                }
            }
        }
    }
}