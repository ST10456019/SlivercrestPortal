using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SilvercrestPortal
{
    public partial class CoordinatorDashboard : System.Web.UI.Page
    {
        private DataAccess dataAccess;

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                dataAccess = new DataAccess();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error initializing DataAccess: {0}", ex.Message));
                return;
            }

            if (!IsPostBack)
            {
                BindClaimsData();
                UpdateDashboardStats();
            }
        }

        private void BindClaimsData()
        {
            try
            {
                if (dataAccess != null)
                {
                    DataTable dt = dataAccess.GetClaims();
                    // Your existing data binding code goes here
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error loading claims: {0}", ex.Message));
            }
        }

        protected void UpdateDashboardStats()
        {
            try
            {
                if (dataAccess != null)
                {
                    DataTable dt = dataAccess.GetClaims();

                    int total = dt.Rows.Count;
                    int pending = 0;
                    int approved = 0;
                    int rejected = 0;

                    foreach (DataRow row in dt.Rows)
                    {
                        string status = row["Status"] as string ?? "";
                        if (status == "Pending")
                            pending++;
                        else if (status == "Approved")
                            approved++;
                        else if (status == "Rejected")
                            rejected++;
                    }

                    if (totalClaims != null) totalClaims.InnerText = total.ToString();
                    if (pendingClaims != null) pendingClaims.InnerText = pending.ToString();
                    if (approvedClaims != null) approvedClaims.InnerText = approved.ToString();
                    if (rejectedClaims != null) rejectedClaims.InnerText = rejected.ToString();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error updating stats: {0}", ex.Message));
            }
        }

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            string selectedStatus = ddlStatusFilter.SelectedValue;
            FilterClaims(selectedStatus, ddlFacultyFilter.SelectedValue);
        }

        protected void ddlFacultyFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            string selectedFaculty = ddlFacultyFilter.SelectedValue;
            FilterClaims(ddlStatusFilter.SelectedValue, selectedFaculty);
        }

        protected void btnViewDetails_Click(object sender, EventArgs e)
        {
            try
            {
                Button btn = (Button)sender;
                int claimId = int.Parse(btn.CommandArgument);

                ScriptManager.RegisterStartupScript(this, this.GetType(), "viewDetails",
                    string.Format("alert('Viewing details for Claim #{0}');", claimId), true);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error in btnViewDetails_Click: {0}", ex.Message));
            }
        }

        private void FilterClaims(string status, string faculty)
        {
            pnlClaimsTable.Visible = true;
            pnlNoClaims.Visible = false;

            if (status != "All" || faculty != "All")
            {
                // Add filtering logic here when needed
            }
        }

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            try
            {
                Button btn = (Button)sender;
                int claimId = int.Parse(btn.CommandArgument);

                if (dataAccess != null)
                {
                    bool success = dataAccess.UpdateClaimStatus(claimId, "Approved");

                    if (success)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "approveSuccess",
                            string.Format("alert('Claim #{0} has been approved successfully.');", claimId), true);

                        BindClaimsData();
                        UpdateDashboardStats();
                    }
                }
            }
            catch (Exception ex)
            {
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
                int claimId = int.Parse(btn.CommandArgument);

                if (dataAccess != null)
                {
                    bool success = dataAccess.UpdateClaimStatus(claimId, "Rejected", "Rejected by Coordinator");

                    if (success)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "rejectSuccess",
                            string.Format("alert('Claim #{0} has been rejected.');", claimId), true);

                        BindClaimsData();
                        UpdateDashboardStats();
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error in btnReject_Click: {0}", ex.Message));
                ScriptManager.RegisterStartupScript(this, this.GetType(), "rejectError",
                    "alert('Error rejecting claim. Please try again.');", true);
            }
        }

        protected void Page_Unload(object sender, EventArgs e)
        {
            dataAccess = null;
        }
    }
}