using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace SilvercrestPortal
{
    public partial class LecturerClaimsForm : System.Web.UI.Page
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
                txtMonthYear.Text = DateTime.Now.ToString("yyyy-MM");
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                if (Page.IsValid)
                {
                    // Validate total amount
                    decimal totalAmount = decimal.Parse(hfTotalAmount.Value);
                    if (totalAmount <= 0)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "invalidAmount",
                            "alert('Please ensure hours worked and hourly rate are properly entered.');", true);
                        return;
                    }

                    // Check if dataAccess is initialized
                    if (dataAccess == null)
                    {
                        throw new Exception("Data access not initialized.");
                    }

                    // Parse the month/year
                    DateTime monthYear = DateTime.Parse(txtMonthYear.Text + "-01");

                    // Parse numeric values
                    decimal hoursWorked = decimal.Parse(txtHoursWorked.Text);
                    decimal hourlyRate = decimal.Parse(txtHourlyRate.Text);

                    // Parse leaves taken (handle empty value)
                    int? leavesTaken = null;
                    if (!string.IsNullOrEmpty(txtLeavesTaken.Text))
                    {
                        leavesTaken = int.Parse(txtLeavesTaken.Text);
                    }

                    // Save to database with auto-calculation
                    int claimId = dataAccess.SubmitClaimWithCalculation(
                        txtName.Text.Trim(),
                        txtEmployeeID.Text.Trim(),
                        ddlFaculty.SelectedValue,
                        txtPosition.Text.Trim(),
                        monthYear,
                        hoursWorked,
                        hourlyRate,
                        txtModuleCode.Text.Trim(),
                        ddlClaimType.SelectedValue,
                        leavesTaken
                    );

                    if (claimId > 0)
                    {
                        // Show success message
                        if (pnlSuccess != null) pnlSuccess.Visible = true;

                        // Hide the form container
                        var formContainer = FindControl("BodyContent") as ContentPlaceHolder;
                        if (formContainer != null)
                        {
                            var container = formContainer.FindControl("form-container") as HtmlGenericControl;
                            if (container != null)
                                container.Visible = false;
                        }

                        Session["LastSubmittedClaimID"] = claimId;
                        Session["ClaimAmount"] = totalAmount.ToString("C");
                    }
                    else
                    {
                        throw new Exception("Failed to save claim to database.");
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error submitting claim: {0}", ex.Message));
                ScriptManager.RegisterStartupScript(this, this.GetType(), "showError",
                    "alert('An error occurred while submitting your claim. Please try again.');", true);
            }
        }

        protected void btnReturnHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }

        protected void ValidateDeclaration(object source, ServerValidateEventArgs args)
        {
            args.IsValid = chkDeclaration.Checked;
        }

        protected void Page_Unload(object sender, EventArgs e)
        {
            dataAccess = null;
        }
    }
}
