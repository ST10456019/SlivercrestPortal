using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;

namespace SilvercrestPortal
{
    public class DataAccess
    {
        private string connectionString;

        public DataAccess()
        {
            // Get connection string from Web.config - fixed null conditional operator
            var connectionStringSetting = ConfigurationManager.ConnectionStrings["SilvercrestDB"];
            connectionString = connectionStringSetting != null ? connectionStringSetting.ConnectionString : null;

            if (string.IsNullOrEmpty(connectionString))
            {
                throw new Exception("Database connection string not found in Web.config");
            }
        }

        public int SubmitClaim(string name, string employeeID, string faculty, string position,
                       DateTime monthYear, int daysWorked, int? leavesTaken)
        {
            int claimId = 0;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"INSERT INTO Claims (Name, EmployeeID, Faculty, Position, MonthYear, DaysWorked, LeavesTaken)
                            VALUES (@Name, @EmployeeID, @Faculty, @Position, @MonthYear, @DaysWorked, @LeavesTaken);
                            SELECT SCOPE_IDENTITY();";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Name", name);
                        command.Parameters.AddWithValue("@EmployeeID", employeeID);
                        command.Parameters.AddWithValue("@Faculty", faculty);
                        command.Parameters.AddWithValue("@Position", position);
                        command.Parameters.AddWithValue("@MonthYear", monthYear);
                        command.Parameters.AddWithValue("@DaysWorked", daysWorked);

                        if (leavesTaken.HasValue)
                            command.Parameters.AddWithValue("@LeavesTaken", leavesTaken.Value);
                        else
                            command.Parameters.AddWithValue("@LeavesTaken", DBNull.Value);

                        connection.Open();
                        var result = command.ExecuteScalar();
                        if (result != null)
                            claimId = Convert.ToInt32(result);
                    }
                }
            }
            catch (SqlException sqlEx)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("SQL Error: {0}", sqlEx.Message));
                throw new Exception("Database error occurred while saving your claim.");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error: {0}", ex.Message));
                throw new Exception("An error occurred while saving your claim. Please try again.");
            }

            return claimId;
        }

        public DataTable GetClaims()
        {
            DataTable dt = new DataTable();

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT 
                                    ClaimID,
                                    Name,
                                    EmployeeID,
                                    Faculty,
                                    Position,
                                    FORMAT(MonthYear, 'yyyy-MM') as MonthYear,
                                    DaysWorked,
                                    ISNULL(LeavesTaken, 0) as LeavesTaken,
                                    SubmissionDate,
                                    Status,
                                    CoordinatorReview,
                                    ManagerReview,
                                    RejectionReason
                                    FROM Claims 
                                    ORDER BY SubmissionDate DESC";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        connection.Open();
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            adapter.Fill(dt);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Fixed interpolated string
                System.Diagnostics.Debug.WriteLine(string.Format("Database Error: {0}", ex.Message));
                throw new Exception("Unable to load claims from database.");
            }

            return dt;
        }

        public bool UpdateClaimStatus(int claimId, string status, string rejectionReason = null)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"UPDATE Claims 
                                    SET Status = @Status, 
                                        RejectionReason = @RejectionReason,
                                        ManagerReview = @Status
                                    WHERE ClaimID = @ClaimID";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Status", status);
                        command.Parameters.AddWithValue("@RejectionReason",
                            string.IsNullOrEmpty(rejectionReason) ? DBNull.Value : (object)rejectionReason);
                        command.Parameters.AddWithValue("@ClaimID", claimId);

                        connection.Open();
                        int rowsAffected = command.ExecuteNonQuery();
                        return rowsAffected > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                // Fixed interpolated string
                System.Diagnostics.Debug.WriteLine(string.Format("Database Error: {0}", ex.Message));
                throw new Exception("Unable to update claim status.");
            }
        }

        public bool UpdateCoordinatorReview(int claimId, string review, string rejectionReason = null)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"UPDATE Claims 
                                    SET CoordinatorReview = @Review,
                                        RejectionReason = @RejectionReason,
                                        Status = CASE WHEN @Review = 'Approved' THEN 'Pending Manager' ELSE 'Rejected' END
                                    WHERE ClaimID = @ClaimID";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Review", review);
                        command.Parameters.AddWithValue("@RejectionReason",
                            string.IsNullOrEmpty(rejectionReason) ? DBNull.Value : (object)rejectionReason);
                        command.Parameters.AddWithValue("@ClaimID", claimId);

                        connection.Open();
                        int rowsAffected = command.ExecuteNonQuery();
                        return rowsAffected > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                // Fixed interpolated string
                System.Diagnostics.Debug.WriteLine(string.Format("Database Error: {0}", ex.Message));
                throw new Exception("Unable to update coordinator review.");
            }
        }

        // Test database connection
        public bool TestConnection()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    return true;
                }
            }
            catch (Exception ex)
            {
                // Fixed interpolated string
                System.Diagnostics.Debug.WriteLine(string.Format("Connection test failed: {0}", ex.Message));
                return false;
            }
        }

        // Get claim by ID
        public DataTable GetClaimById(int claimId)
        {
            DataTable dt = new DataTable();

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Claims WHERE ClaimID = @ClaimID";
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@ClaimID", claimId);
                        connection.Open();
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            adapter.Fill(dt);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Fixed interpolated string
                System.Diagnostics.Debug.WriteLine(string.Format("Database Error: {0}", ex.Message));
                throw new Exception("Unable to load claim details.");
            }

            return dt;
        }
        public int SubmitClaimWithCalculation(string name, string employeeID, string faculty, string position,
                                     DateTime monthYear, decimal hoursWorked, decimal hourlyRate,
                                     string moduleCode, string claimType, int? leavesTaken = null)
        {
            int claimId = 0;
            decimal totalAmount = hoursWorked * hourlyRate;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"INSERT INTO Claims (Name, EmployeeID, Faculty, Position, MonthYear, 
                                    HoursWorked, HourlyRate, TotalAmount, ModuleCode, ClaimType, LeavesTaken)
                            VALUES (@Name, @EmployeeID, @Faculty, @Position, @MonthYear, 
                                    @HoursWorked, @HourlyRate, @TotalAmount, @ModuleCode, @ClaimType, @LeavesTaken);
                            SELECT SCOPE_IDENTITY();";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Name", name);
                        command.Parameters.AddWithValue("@EmployeeID", employeeID);
                        command.Parameters.AddWithValue("@Faculty", faculty);
                        command.Parameters.AddWithValue("@Position", position);
                        command.Parameters.AddWithValue("@MonthYear", monthYear);
                        command.Parameters.AddWithValue("@HoursWorked", hoursWorked);
                        command.Parameters.AddWithValue("@HourlyRate", hourlyRate);
                        command.Parameters.AddWithValue("@TotalAmount", totalAmount);
                        command.Parameters.AddWithValue("@ModuleCode", moduleCode);
                        command.Parameters.AddWithValue("@ClaimType", claimType);

                        if (leavesTaken.HasValue)
                            command.Parameters.AddWithValue("@LeavesTaken", leavesTaken.Value);
                        else
                            command.Parameters.AddWithValue("@LeavesTaken", DBNull.Value);

                        connection.Open();
                        var result = command.ExecuteScalar();
                        if (result != null)
                            claimId = Convert.ToInt32(result);
                    }
                }
            }
            catch (SqlException sqlEx)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("SQL Error: {0}", sqlEx.Message));
                throw new Exception("Database error occurred while saving your claim.");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error: {0}", ex.Message));
                throw new Exception("An error occurred while saving your claim. Please try again.");
            }

            return claimId;
        }

        // Automated claim validation rules
        public class ClaimValidationResult
        {
            public bool IsValid { get; set; }
            public List<string> ValidationErrors { get; set; }
            public List<string> ValidationWarnings { get; set; }
            public string RecommendedAction { get; set; }

            public ClaimValidationResult()
            {
                ValidationErrors = new List<string>();
                ValidationWarnings = new List<string>();
            }
        }

        // Automated validation method
        public ClaimValidationResult ValidateClaimAutomatically(DataRow claimRow)
        {
            var result = new ClaimValidationResult();

            try
            {
                decimal hoursWorked = Convert.ToDecimal(claimRow["HoursWorked"]);
                decimal hourlyRate = Convert.ToDecimal(claimRow["HourlyRate"]);
                decimal totalAmount = Convert.ToDecimal(claimRow["TotalAmount"]);
                string faculty = claimRow["Faculty"].ToString();
                string claimType = claimRow["ClaimType"].ToString();

                // Validation Rule 1: Maximum hours per month
                if (hoursWorked > 200)
                {
                    result.ValidationErrors.Add(string.Format("Hours worked ({0}) exceeds maximum allowed (200 hours)", hoursWorked));
                }
                else if (hoursWorked > 160)
                {
                    result.ValidationWarnings.Add(string.Format("High hours worked ({0}) - may require additional verification", hoursWorked));
                }

                // Validation Rule 2: Hourly rate limits by faculty
                var facultyRateLimits = new Dictionary<string, decimal>
        {
            {"Science", 800}, {"Engineering", 850}, {"Business", 900},
            {"Law", 950}, {"Medicine", 1000}, {"Arts", 700}, {"Education", 650}
        };

                if (facultyRateLimits.ContainsKey(faculty) && hourlyRate > facultyRateLimits[faculty])
                {
                    result.ValidationErrors.Add(string.Format("Hourly rate (R{0}) exceeds faculty limit (R{1})", hourlyRate, facultyRateLimits[faculty]));
                }

                // Validation Rule 3: Total amount thresholds
                if (totalAmount > 20000)
                {
                    result.ValidationErrors.Add(string.Format("Total amount (R{0}) exceeds maximum claim limit (R20,000)", totalAmount));
                }
                else if (totalAmount > 15000)
                {
                    result.ValidationWarnings.Add(string.Format("High value claim (R{0}) - requires manager approval", totalAmount));
                    result.RecommendedAction = "Pending Manager";
                }
                else if (totalAmount > 10000)
                {
                    result.ValidationWarnings.Add(string.Format("Medium value claim (R{0}) - standard approval required", totalAmount));
                    result.RecommendedAction = "Approved";
                }
                else
                {
                    result.RecommendedAction = "Approved";
                }

                // Validation Rule 4: Special claim types
                if (claimType == "Overtime" && hoursWorked > 40)
                {
                    result.ValidationWarnings.Add("Overtime claim with high hours - verify with HR policies");
                }

                // Validation Rule 5: Check for duplicate claims (same employee, same month)
                if (CheckDuplicateClaim(claimRow["EmployeeID"].ToString(), Convert.ToDateTime(claimRow["MonthYear"])))
                {
                    result.ValidationWarnings.Add("Possible duplicate claim for same month");
                }

                result.IsValid = result.ValidationErrors.Count == 0;
            }
            catch (Exception ex)
            {
                result.ValidationErrors.Add(string.Format("Validation error: {0}", ex.Message));
                result.IsValid = false;
            }

            return result;
        }

        private bool CheckDuplicateClaim(string employeeID, DateTime monthYear)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT COUNT(*) FROM Claims 
                           WHERE EmployeeID = @EmployeeID 
                           AND MONTH(MonthYear) = MONTH(@MonthYear) 
                           AND YEAR(MonthYear) = YEAR(@MonthYear)
                           AND Status IN ('Pending', 'Approved')";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@EmployeeID", employeeID);
                        command.Parameters.AddWithValue("@MonthYear", monthYear);

                        connection.Open();
                        int count = (int)command.ExecuteScalar();
                        return count > 1;
                    }
                }
            }
            catch
            {
                return false;
            }
        }

        // Automated approval method
        public bool AutoApproveClaim(int claimId, string approvedBy)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    // Get claim details for validation
                    var claim = GetClaimById(claimId);
                    if (claim.Rows.Count == 0) return false;

                    var validationResult = ValidateClaimAutomatically(claim.Rows[0]);

                    string newStatus = validationResult.RecommendedAction;
                    string comments = string.Join("; ", validationResult.ValidationWarnings);

                    string query = @"UPDATE Claims 
                           SET Status = @Status, 
                               CoordinatorReview = @Review,
                               ManagerReview = CASE WHEN @Status = 'Pending Manager' THEN 'Pending' ELSE @Status END,
                               RejectionReason = CASE WHEN @Status = 'Rejected' THEN @Comments ELSE NULL END
                           WHERE ClaimID = @ClaimID";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Status", newStatus);
                        command.Parameters.AddWithValue("@Review", string.Format("Auto-validated: {0}", comments));
                        command.Parameters.AddWithValue("@Comments", comments);
                        command.Parameters.AddWithValue("@ClaimID", claimId);

                        connection.Open();
                        int rowsAffected = command.ExecuteNonQuery();

                        // Log the automated action
                        if (rowsAffected > 0)
                        {
                            LogApprovalAction(claimId, "System", newStatus, comments);
                        }

                        return rowsAffected > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Auto-approval error: {0}", ex.Message));
                return false;
            }
        }

        private void LogApprovalAction(int claimId, string actionBy, string action, string comments)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"INSERT INTO ApprovalWorkflow (ClaimID, CurrentStatus, NextStatus, ActionBy, Comments)
                           VALUES (@ClaimID, 'Pending', @NextStatus, @ActionBy, @Comments)";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@ClaimID", claimId);
                        command.Parameters.AddWithValue("@NextStatus", action);
                        command.Parameters.AddWithValue("@ActionBy", actionBy);
                        command.Parameters.AddWithValue("@Comments", comments);

                        connection.Open();
                        command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Logging error: {0}", ex.Message));
            }
        }

        // Bulk auto-approval for low-risk claims
        public int AutoApproveEligibleClaims()
        {
            int approvedCount = 0;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    // Get all pending claims
                    var pendingClaims = GetClaims();
                    var pendingRows = pendingClaims.Select("Status = 'Pending'");

                    foreach (DataRow claim in pendingRows)
                    {
                        var validationResult = ValidateClaimAutomatically(claim);

                        // Auto-approve low-risk claims
                        if (validationResult.IsValid &&
                            validationResult.ValidationWarnings.Count == 0 &&
                            validationResult.RecommendedAction == "Approved")
                        {
                            int claimId = Convert.ToInt32(claim["ClaimID"]);
                            if (AutoApproveClaim(claimId, "System"))
                            {
                                approvedCount++;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Bulk approval error: {0}", ex.Message));
            }

            return approvedCount;
        }

        // HR Automation Methods
        public DataTable GetApprovedClaimsForPayment()
        {
            DataTable dt = new DataTable();

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT ClaimID, Name, EmployeeID, Faculty, Position, 
                           MonthYear, HoursWorked, HourlyRate, TotalAmount,
                           ModuleCode, ClaimType, SubmissionDate
                           FROM Claims 
                           WHERE Status = 'Approved' 
                           AND TotalAmount IS NOT NULL
                           ORDER BY EmployeeID, MonthYear";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        connection.Open();
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            adapter.Fill(dt);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error getting approved claims: {0}", ex.Message));
                throw new Exception("Unable to retrieve approved claims for payment.");
            }

            return dt;
        }

        public int MarkClaimsAsPaid(string batchReference)
        {
            int affectedRows = 0;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    // In a real implementation, you might have a PaymentStatus column
                    // For now, we'll update the status to 'Paid'
                    string query = @"UPDATE Claims 
                           SET Status = 'Paid', 
                               ManagerReview = 'Processed: ' + @BatchReference
                           WHERE Status = 'Approved' 
                           AND TotalAmount IS NOT NULL";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@BatchReference", batchReference);

                        connection.Open();
                        affectedRows = command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error marking claims as paid: {0}", ex.Message));
                throw new Exception("Unable to update payment status.");
            }

            return affectedRows;
        }

        public DataTable GenerateHRReport(string reportType, DateTime startDate, DateTime endDate)
        {
            DataTable dt = new DataTable();

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "";

                    switch (reportType)
                    {
                        case "monthly":
                            query = @"SELECT Faculty, COUNT(*) as ClaimCount, 
                             SUM(TotalAmount) as TotalAmount,
                             AVG(TotalAmount) as AverageAmount
                             FROM Claims 
                             WHERE MonthYear BETWEEN @StartDate AND @EndDate
                             GROUP BY Faculty
                             ORDER BY TotalAmount DESC";
                            break;

                        case "faculty":
                            query = @"SELECT Faculty, Status, COUNT(*) as Count,
                             SUM(TotalAmount) as TotalAmount
                             FROM Claims 
                             WHERE MonthYear BETWEEN @StartDate AND @EndDate
                             GROUP BY Faculty, Status
                             ORDER BY Faculty, Status";
                            break;

                        case "payment":
                            query = @"SELECT EmployeeID, Name, Faculty,
                             SUM(TotalAmount) as TotalEarnings,
                             COUNT(*) as ClaimsCount
                             FROM Claims 
                             WHERE Status = 'Approved' 
                             AND MonthYear BETWEEN @StartDate AND @EndDate
                             GROUP BY EmployeeID, Name, Faculty
                             ORDER BY TotalEarnings DESC";
                            break;

                        case "audit":
                            query = @"SELECT ClaimID, Name, EmployeeID, Faculty, 
                             Status, TotalAmount, SubmissionDate,
                             CoordinatorReview, ManagerReview
                             FROM Claims 
                             WHERE MonthYear BETWEEN @StartDate AND @EndDate
                             ORDER BY SubmissionDate DESC";
                            break;

                        default:
                            query = @"SELECT * FROM Claims 
                             WHERE MonthYear BETWEEN @StartDate AND @EndDate
                             ORDER BY SubmissionDate DESC";
                            break;
                    }

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@StartDate", startDate);
                        command.Parameters.AddWithValue("@EndDate", endDate);

                        connection.Open();
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            adapter.Fill(dt);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error generating HR report: {0}", ex.Message));
                throw new Exception("Unable to generate report.");
            }

            return dt;
        }

        public DataTable SearchLecturers(string searchTerm, string faculty)
        {
            DataTable dt = new DataTable();

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT DISTINCT 
                           EmployeeID, Name, Faculty, Position,
                           COUNT(*) as TotalClaims,
                           SUM(TotalAmount) as TotalEarnings,
                           MAX(SubmissionDate) as LastClaimDate
                           FROM Claims 
                           WHERE (@SearchTerm = '' OR Name LIKE '%' + @SearchTerm + '%' OR EmployeeID LIKE '%' + @SearchTerm + '%')
                           AND (@Faculty = '' OR Faculty = @Faculty)
                           GROUP BY EmployeeID, Name, Faculty, Position
                           ORDER BY Name";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@SearchTerm", string.IsNullOrEmpty(searchTerm) ? "" : searchTerm);
                        command.Parameters.AddWithValue("@Faculty", string.IsNullOrEmpty(faculty) ? "" : faculty);

                        connection.Open();
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            adapter.Fill(dt);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(string.Format("Error searching lecturers: {0}", ex.Message));
                throw new Exception("Unable to search lecturers.");
            }

            return dt;
        }
    }
}