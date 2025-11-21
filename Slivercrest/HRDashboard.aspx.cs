using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.IO;

namespace SilvercrestPortal
{
    public partial class HRDashboard : System.Web.UI.Page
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
                InitializeDashboard();
                SetDefaultDates();
            }
        }

        private void InitializeDashboard()
        {
            try
            {
                if (dataAccess != null)
                {
                    DataTable dt = dataAccess.GetClaims();

                    // Calculate statistics
                    var approvedClaims = dt.Select("Status = 'Approved'");
                    decimal totalAmount = 0;

                    foreach (DataRow claim in approvedClaims)
                    {
                        if (claim["TotalAmount"] != DBNull.Value)
                        {
                            totalAmount += Convert.ToDecimal(claim["TotalAmount"]);
                        }
                    }

                    totalApprovedClaims.InnerText = approvedClaims.Length.ToString();
                    totalPaymentAmount.InnerText = string.Format("R {0:N2}", totalAmount);
                    pendingReports.InnerText = dt.Select("Status = 'Pending Manager'").Length.ToString();

                    // Estimate active lecturers (in real app, this would come from Users table)
                    activeLecturers.InnerText = "25";
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Dashboard init error: {0}", ex.Message));
            }
        }

        private void SetDefaultDates()
        {
            txtReportStartDate.Text = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1).ToString("yyyy-MM-dd");
            txtReportEndDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
        }

        // Payment Processing Methods
        protected void btnGeneratePayments_Click(object sender, EventArgs e)
        {
            try
            {
                if (dataAccess != null)
                {
                    DataTable paymentBatch = dataAccess.GetApprovedClaimsForPayment();
                    decimal totalAmount = 0;
                    StringBuilder results = new StringBuilder();

                    results.AppendLine("<strong>Payment Batch Generated:</strong><br>");
                    results.AppendLine(string.Format("Batch Reference: {0}<br>", txtBatchReference.Text));
                    results.AppendLine(string.Format("Period: {0}<br>", ddlPaymentPeriod.SelectedValue));
                    results.AppendLine("<br><strong>Claims to be Paid:</strong><br>");

                    foreach (DataRow claim in paymentBatch.Rows)
                    {
                        decimal amount = Convert.ToDecimal(claim["TotalAmount"]);
                        totalAmount += amount;

                        results.AppendLine(string.Format("• {0} - {1}: R {2:N2}<br>",
                            claim["EmployeeID"], claim["Name"], amount));
                    }

                    results.AppendLine(string.Format("<br><strong>Total Amount: R {0:N2}</strong>", totalAmount));

                    lblPaymentResults.Text = results.ToString();
                    pnlPaymentResults.Visible = true;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Payment generation error: {0}", ex.Message));
                ShowError("Error generating payment batch.");
            }
        }

        protected void btnExportPayroll_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable paymentData = dataAccess.GetApprovedClaimsForPayment();

                // Generate CSV content
                StringBuilder csv = new StringBuilder();

                // Header
                csv.AppendLine("EmployeeID,Name,Faculty,Amount,Month,Description");

                // Data
                foreach (DataRow row in paymentData.Rows)
                {
                    csv.AppendLine(string.Format("{0},{1},{2},{3},{4},{5}",
                        row["EmployeeID"],
                        row["Name"],
                        row["Faculty"],
                        row["TotalAmount"],
                        Convert.ToDateTime(row["MonthYear"]).ToString("yyyy-MM"),
                        string.Format("Claim #{0}", row["ClaimID"])));
                }

                // Export as file
                Response.Clear();
                Response.Buffer = true;
                Response.AddHeader("content-disposition", "attachment;filename=payroll_export.csv");
                Response.Charset = "";
                Response.ContentType = "application/text";
                Response.Output.Write(csv.ToString());
                Response.Flush();
                Response.End();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Payroll export error: {0}", ex.Message));
                ShowError("Error exporting payroll data.");
            }
        }

        protected void btnProcessPayments_Click(object sender, EventArgs e)
        {
            try
            {
                if (dataAccess != null)
                {
                    int processedCount = dataAccess.MarkClaimsAsPaid(txtBatchReference.Text);

                    lblPaymentResults.Text = string.Format(
                        "<strong>Payment Processing Complete</strong><br><br>" +
                        "Claims marked as paid: {0}<br>" +
                        "Batch reference: {1}<br>" +
                        "Processed by: {2}<br>" +
                        "Date: {3}",
                        processedCount, txtBatchReference.Text,
                        User.Identity.Name, DateTime.Now.ToString("yyyy-MM-dd HH:mm"));

                    pnlPaymentResults.Visible = true;
                    InitializeDashboard(); // Refresh stats
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Payment processing error: {0}", ex.Message));
                ShowError("Error processing payments.");
            }
        }

        // Report Generation Methods
        protected void btnGenerateReport_Click(object sender, EventArgs e)
        {
            try
            {
                DateTime startDate = DateTime.Parse(txtReportStartDate.Text);
                DateTime endDate = DateTime.Parse(txtReportEndDate.Text);
                string reportType = ddlReportType.SelectedValue;

                DataTable reportData = dataAccess.GenerateHRReport(reportType, startDate, endDate);

                if (reportData.Rows.Count > 0)
                {
                    gvReportData.DataSource = reportData;
                    gvReportData.DataBind();
                    gvReportData.Visible = true;

                    lblReportSummary.Text = string.Format(
                        "Report Generated: {0}<br>Period: {1:yyyy-MM-dd} to {2:yyyy-MM-dd}<br>Records: {3}",
                        ddlReportType.SelectedItem.Text, startDate, endDate, reportData.Rows.Count);
                }
                else
                {
                    lblReportSummary.Text = "No data found for the selected criteria.";
                    gvReportData.Visible = false;
                }

                pnlReportPreview.Visible = true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Report generation error: {0}", ex.Message));
                ShowError("Error generating report.");
            }
        }

        protected void btnExportExcel_Click(object sender, EventArgs e)
        {
            // Similar to payroll export but for Excel format
            ExportToCSV("hr_report");
        }

        protected void btnExportPDF_Click(object sender, EventArgs e)
        {
            // In a real implementation, you would use a PDF library like iTextSharp
            ShowError("PDF export feature requires additional libraries. Currently available in CSV format.");
        }

        // Lecturer Management Methods
        protected void btnSearchLecturers_Click(object sender, EventArgs e)
        {
            try
            {
                string searchTerm = txtSearchLecturer.Text.Trim();
                string faculty = ddlFacultyFilter.SelectedValue;

                DataTable lecturerData = dataAccess.SearchLecturers(searchTerm, faculty);

                if (lecturerData.Rows.Count > 0)
                {
                    gvLecturers.DataSource = lecturerData;
                    gvLecturers.DataBind();
                    gvLecturers.Visible = true;

                    lblManagementResults.Text = string.Format("Found {0} lecturers matching your criteria.", lecturerData.Rows.Count);
                }
                else
                {
                    lblManagementResults.Text = "No lecturers found matching your search criteria.";
                    gvLecturers.Visible = false;
                }

                pnlLecturerResults.Visible = true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Lecturer search error: {0}", ex.Message));
                ShowError("Error searching lecturers.");
            }
        }

        protected void btnExportLecturerData_Click(object sender, EventArgs e)
        {
            ExportToCSV("lecturer_data");
        }

        protected void btnGenerateContracts_Click(object sender, EventArgs e)
        {
            ShowError("Contract generation feature requires template integration. Available in next version.");
        }

        // Utility Methods
        private void ExportToCSV(string fileName)
        {
            try
            {
                // This would export the currently displayed data
                // Implementation similar to btnExportPayroll_Click
                ShowError(string.Format("{0} export functionality ready for implementation.", fileName));
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Export error: {0}", ex.Message));
                ShowError("Error exporting data.");
            }
        }

        private void ShowError(string message)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "showError",
                string.Format("alert('{0}');", message), true);
        }

        protected void Page_Unload(object sender, EventArgs e)
        {
            dataAccess = null;
        }
    }
}