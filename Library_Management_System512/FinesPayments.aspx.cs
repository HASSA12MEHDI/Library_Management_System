using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Library_Management_System512
{
    public partial class FinesPayments : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        // Store current member for payment
        private Member CurrentPaymentMember
        {
            get
            {
                return (Member)Session["CurrentPaymentMember"];
            }
            set
            {
                Session["CurrentPaymentMember"] = value;
            }
        }

        // Store selected fines for payment
        private List<Fine> SelectedFinesForPayment
        {
            get
            {
                if (Session["SelectedFinesForPayment"] == null)
                    Session["SelectedFinesForPayment"] = new List<Fine>();
                return (List<Fine>)Session["SelectedFinesForPayment"];
            }
            set
            {
                Session["SelectedFinesForPayment"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set default date filters
                txtFineDateFrom.Text = DateTime.Now.AddDays(-30).ToString("yyyy-MM-dd");
                txtFineDateTo.Text = DateTime.Now.ToString("yyyy-MM-dd");

                txtPaymentDateFrom.Text = DateTime.Now.AddDays(-30).ToString("yyyy-MM-dd");
                txtPaymentDateTo.Text = DateTime.Now.ToString("yyyy-MM-dd");

                txtReportDateFrom.Text = DateTime.Now.AddMonths(-1).ToString("yyyy-MM-dd");
                txtReportDateTo.Text = DateTime.Now.ToString("yyyy-MM-dd");

                // Set default dates for add fine form
                txtAddFineDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                txtAddFineDueDate.Text = DateTime.Now.AddDays(7).ToString("yyyy-MM-dd");

                // Load members for add fine dropdown
                LoadActiveMembers();

                // Load fines
                LoadFines();
                LoadFineStatistics();
                LoadPaymentHistory();
                LoadChartStatistics();
            }
        }

        protected void btnClearFineForm_Click(object sender, EventArgs e)
        {
            // Clear the add fine form
            ddlAddFineMember.SelectedIndex = 0;
            ddlAddFineLoan.Items.Clear();
            ddlAddFineLoan.Items.Add(new ListItem("Select Loan", ""));
            ddlAddFineType.SelectedIndex = 0;
            txtAddFineAmount.Text = "";
            txtAddFineDescription.Text = "";

            // Reset default dates
            txtAddFineDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            txtAddFineDueDate.Text = DateTime.Now.AddDays(7).ToString("yyyy-MM-dd");
        }

        private void LoadActiveMembers()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT MemberID, FirstName + ' ' + LastName AS MemberName, MemberCode 
                                    FROM Members 
                                    WHERE Status = 'Active'
                                    ORDER BY LastName, FirstName";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        connection.Open();
                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            ddlAddFineMember.DataSource = dt;
                            ddlAddFineMember.DataTextField = "MemberName";
                            ddlAddFineMember.DataValueField = "MemberID";
                            ddlAddFineMember.DataBind();

                            // Add empty option at the beginning
                            ddlAddFineMember.Items.Insert(0, new ListItem("Select Member", ""));
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while loading members: " + ex.Message, "error");
            }
        }

        protected void ddlFineStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadFines();
            RedirectToFirstTab();
        }

        protected void ddlFineTypeFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadFines();
            RedirectToFirstTab();
        }

        protected void btnFilterFines_Click(object sender, EventArgs e)
        {
            LoadFines();
            RedirectToFirstTab();
        }

        protected void gvFines_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvFines.PageIndex = e.NewPageIndex;
            LoadFines();
            RedirectToFirstTab();
        }

        protected void gvFines_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int index = Convert.ToInt32(e.CommandArgument);
            int fineId = Convert.ToInt32(gvFines.DataKeys[index].Value);

            if (e.CommandName == "ViewDetails")
            {
                ViewFineDetails(fineId);
                RedirectToFirstTab();
            }
            else if (e.CommandName == "PayFine")
            {
                PreparePayment(fineId);
                // Don't redirect to first tab when paying a fine
            }
            else if (e.CommandName == "WaiveFine")
            {
                WaiveFine(fineId);
                RedirectToFirstTab();
            }
        }

        protected void gvFines_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Find buttons in row
                Button btnPayFine = (Button)e.Row.FindControl("btnPayFine");
                Button btnWaiveFine = (Button)e.Row.FindControl("btnWaiveFine");

                // Get fine status
                string status = DataBinder.Eval(e.Row.DataItem, "FineStatus").ToString();

                // Disable buttons based on status
                if (status == "Paid" || status == "Waived")
                {
                    if (btnPayFine != null) btnPayFine.Enabled = false;
                    if (btnWaiveFine != null) btnWaiveFine.Enabled = false;
                }
                else if (status == "Partial")
                {
                    if (btnWaiveFine != null) btnWaiveFine.Enabled = false;
                }
            }
        }

        protected void btnSaveFine_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    // Validate form
                    if (string.IsNullOrEmpty(ddlAddFineMember.SelectedValue) ||
                        string.IsNullOrEmpty(ddlAddFineLoan.SelectedValue) ||
                        string.IsNullOrEmpty(ddlAddFineType.SelectedValue) ||
                        string.IsNullOrEmpty(txtAddFineAmount.Text))
                    {
                        ShowNotification("Error", "Please fill all required fields", "error");
                        return;
                    }

                    decimal fineAmount;
                    if (!decimal.TryParse(txtAddFineAmount.Text, out fineAmount) || fineAmount <= 0)
                    {
                        ShowNotification("Error", "Please enter a valid fine amount", "error");
                        return;
                    }

                    using (SqlConnection connection = new SqlConnection(connectionString))
                    {
                        connection.Open();
                        SqlTransaction transaction = connection.BeginTransaction();

                        try
                        {
                            // Insert new fine
                            string query = @"INSERT INTO Fines (LoanID, MemberID, FineAmount, PaidAmount, 
                                                      FineDate, DueDate, FineType, FineStatus, 
                                                      Description, CreatedDate, UpdatedDate) 
                                                      VALUES (@LoanID, @MemberID, @FineAmount, 0, 
                                                              @FineDate, @DueDate, @FineType, 'Unpaid', 
                                                              @Description, GETDATE(), GETDATE())";

                            using (SqlCommand cmd = new SqlCommand(query, connection, transaction))
                            {
                                cmd.Parameters.AddWithValue("@LoanID", Convert.ToInt32(ddlAddFineLoan.SelectedValue));
                                cmd.Parameters.AddWithValue("@MemberID", Convert.ToInt32(ddlAddFineMember.SelectedValue));
                                cmd.Parameters.AddWithValue("@FineAmount", fineAmount);
                                cmd.Parameters.AddWithValue("@FineDate", Convert.ToDateTime(txtAddFineDate.Text));
                                cmd.Parameters.AddWithValue("@DueDate", Convert.ToDateTime(txtAddFineDueDate.Text));
                                cmd.Parameters.AddWithValue("@FineType", ddlAddFineType.SelectedValue);
                                cmd.Parameters.AddWithValue("@Description", txtAddFineDescription.Text);
                                cmd.ExecuteNonQuery();
                            }

                            // Create audit log
                            CreateAuditLog(connection, "Fines", 0, "INSERT", "",
                                         $"New fine of ${fineAmount} added for member {ddlAddFineMember.SelectedItem.Text}",
                                         Environment.MachineName, Request.UserAgent, transaction);

                            transaction.Commit();

                            ShowNotification("Success", "Fine added successfully", "success");
                            LoadFines();
                            LoadFineStatistics();

                            // Clear form after successful save
                            btnClearFineForm_Click(sender, e);
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            throw ex;
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowNotification("Error", "An error occurred while adding the fine: " + ex.Message, "error");
                }
            }
        }

        protected void ddlAddFineMember_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(ddlAddFineMember.SelectedValue))
            {
                LoadMemberLoans(Convert.ToInt32(ddlAddFineMember.SelectedValue));
            }
        }

        private void LoadMemberLoans(int memberId)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    // Modified query to not rely on BookID column
                    string query = @"SELECT l.LoanID, 'Loan #' + CONVERT(varchar, l.LoanID) AS LoanDisplay
                            FROM Loans l
                            WHERE l.MemberID = @MemberID AND l.ReturnDate IS NULL
                            ORDER BY l.DueDate DESC";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", memberId);
                        connection.Open();

                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            ddlAddFineLoan.DataSource = dt;
                            ddlAddFineLoan.DataTextField = "LoanDisplay";
                            ddlAddFineLoan.DataValueField = "LoanID";
                            ddlAddFineLoan.DataBind();

                            // Add empty option at the beginning
                            ddlAddFineLoan.Items.Insert(0, new ListItem("Select Loan", ""));
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while loading member loans: " + ex.Message, "error");
            }
        }

        protected void btnSearchPaymentMember_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtPaymentMemberCode.Text))
            {
                ShowNotification("Error", "Please enter a member code", "error");
                // Stay on payment tab
                ScriptManager.RegisterStartupScript(this, GetType(), "StayOnPaymentTab",
                    "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
                return;
            }

            Member member = GetMemberByCode(txtPaymentMemberCode.Text);
            if (member == null)
            {
                ShowNotification("Error", "Member not found", "error");
                pnlPaymentMemberInfo.Visible = false;
                pnlPaymentForm.Visible = false;
                // Stay on payment tab
                ScriptManager.RegisterStartupScript(this, GetType(), "StayOnPaymentTab",
                    "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
                return;
            }

            CurrentPaymentMember = member;
            DisplayPaymentMemberInfo(member);

            // Load member's unpaid fines
            List<Fine> unpaidFines = GetUnpaidFinesByMember(member.MemberID);
            if (unpaidFines.Count == 0)
            {
                ShowNotification("Information", "This member has no unpaid fines", "success");
                pnlPaymentForm.Visible = false;
                // Stay on payment tab
                ScriptManager.RegisterStartupScript(this, GetType(), "StayOnPaymentTab",
                    "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
                return;
            }

            SelectedFinesForPayment = unpaidFines;
            DisplayPaymentSummary(unpaidFines);
            pnlPaymentForm.Visible = true;

            // Stay on payment tab after successful member search
            ScriptManager.RegisterStartupScript(this, GetType(), "StayOnPaymentTab",
                "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
        }

        protected void btnProcessPayment_Click(object sender, EventArgs e)
        {
            if (CurrentPaymentMember == null)
            {
                ShowNotification("Error", "Please select a member first", "error");
                // Stay on payment tab
                ScriptManager.RegisterStartupScript(this, GetType(), "StayOnPaymentTab",
                    "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
                return;
            }

            if (SelectedFinesForPayment.Count == 0)
            {
                ShowNotification("Error", "No fines selected for payment", "error");
                // Stay on payment tab
                ScriptManager.RegisterStartupScript(this, GetType(), "StayOnPaymentTab",
                    "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
                return;
            }

            decimal paymentAmount;
            if (!decimal.TryParse(txtPaymentAmount.Text, out paymentAmount) || paymentAmount <= 0)
            {
                ShowNotification("Error", "Please enter a valid payment amount", "error");
                // Stay on payment tab
                ScriptManager.RegisterStartupScript(this, GetType(), "StayOnPaymentTab",
                    "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
                return;
            }

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    SqlTransaction transaction = connection.BeginTransaction();

                    try
                    {
                        // Create transaction record
                        string transactionQuery = @"INSERT INTO Transactions (MemberID, TransactionType, TransactionDate, 
                                                          Amount, PaymentMethod, PaymentStatus, ReferenceNumber, Description, 
                                                          ProcessedBy, CreatedDate) 
                                                          VALUES (@MemberID, @TransactionType, @TransactionDate, 
                                                          @Amount, @PaymentMethod, @PaymentStatus, @ReferenceNumber, @Description, 
                                                          @ProcessedBy, @CreatedDate);
                                                          SELECT SCOPE_IDENTITY();";

                        string referenceNumber = "PAY" + DateTime.Now.ToString("yyyyMMddHHmmss");

                        using (SqlCommand cmd = new SqlCommand(transactionQuery, connection, transaction))
                        {
                            cmd.Parameters.AddWithValue("@MemberID", CurrentPaymentMember.MemberID);
                            cmd.Parameters.AddWithValue("@TransactionType", "Fine Payment");
                            cmd.Parameters.AddWithValue("@TransactionDate", DateTime.Now);
                            cmd.Parameters.AddWithValue("@Amount", paymentAmount);
                            cmd.Parameters.AddWithValue("@PaymentMethod", ddlPaymentMethod.SelectedValue);
                            cmd.Parameters.AddWithValue("@PaymentStatus", "Completed");
                            cmd.Parameters.AddWithValue("@ReferenceNumber", referenceNumber);
                            cmd.Parameters.AddWithValue("@Description", txtPaymentNotes.Text);
                            cmd.Parameters.AddWithValue("@ProcessedBy", 1); // Assuming staff ID 1 for now
                            cmd.Parameters.AddWithValue("@CreatedDate", DateTime.Now);

                            int transactionId = Convert.ToInt32(cmd.ExecuteScalar());

                            // Distribute payment among fines
                            decimal remainingAmount = paymentAmount;

                            foreach (var fine in SelectedFinesForPayment)
                            {
                                decimal amountToApply = Math.Min(remainingAmount, fine.FineAmount - fine.PaidAmount);

                                if (amountToApply > 0)
                                {
                                    // Update fine record
                                    string updateFineQuery = @"UPDATE Fines SET PaidAmount = PaidAmount + @Amount, 
                                                                             FineStatus = CASE 
                                                                                                 WHEN PaidAmount + @Amount >= FineAmount THEN 'Paid'
                                                                                                 WHEN PaidAmount + @Amount > 0 AND PaidAmount + @Amount < FineAmount THEN 'Partial'
                                                                                                 ELSE FineStatus
                                                                             END,
                                                                             UpdatedDate = @UpdatedDate 
                                                                             WHERE FineID = @FineID";

                                    using (SqlCommand updateCmd = new SqlCommand(updateFineQuery, connection, transaction))
                                    {
                                        updateCmd.Parameters.AddWithValue("@Amount", amountToApply);
                                        updateCmd.Parameters.AddWithValue("@FineID", fine.FineID);
                                        updateCmd.Parameters.AddWithValue("@UpdatedDate", DateTime.Now);
                                        updateCmd.ExecuteNonQuery();
                                    }

                                    remainingAmount -= amountToApply;
                                }
                            }

                            // Create audit log
                            CreateAuditLog(connection, "Transactions", transactionId, "INSERT", "",
                                         $"Payment of ${paymentAmount} processed for member {CurrentPaymentMember.FirstName} {CurrentPaymentMember.LastName}",
                                         Environment.MachineName, Request.UserAgent, transaction);

                            transaction.Commit();

                            // Display receipt
                            DisplayReceipt(transactionId, referenceNumber, paymentAmount);

                            ShowNotification("Success", "Payment processed successfully", "success");

                            // Reset form
                            ClearPaymentForm();
                        }
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        throw ex;
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while processing the payment: " + ex.Message, "error");
            }

            // Stay on payment tab after payment processing
            ScriptManager.RegisterStartupScript(this, GetType(), "StayOnPaymentTab",
                "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
        }

        protected void btnPrintReceipt_Click(object sender, EventArgs e)
        {
            // Implement print receipt functionality
            ShowNotification("Information", "Receipt printing functionality would be implemented here", "success");
            // Stay on payment tab
            ScriptManager.RegisterStartupScript(this, GetType(), "StayOnPaymentTab",
                "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
        }

        protected void btnClearPayment_Click(object sender, EventArgs e)
        {
            ClearPaymentForm();
            // Stay on payment tab
            ScriptManager.RegisterStartupScript(this, GetType(), "StayOnPaymentTab",
                "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
        }

        protected void ddlPaymentMethodFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadPaymentHistory();
            RedirectToPaymentHistoryTab();
        }

        protected void btnFilterPaymentHistory_Click(object sender, EventArgs e)
        {
            LoadPaymentHistory();
            RedirectToPaymentHistoryTab();
        }

        protected void gvPaymentHistory_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvPaymentHistory.PageIndex = e.NewPageIndex;
            LoadPaymentHistory();
            RedirectToPaymentHistoryTab();
        }

        protected void gvPaymentHistory_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewReceipt")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                int transactionId = Convert.ToInt32(gvPaymentHistory.DataKeys[index].Value);
                ViewReceipt(transactionId);
            }

            RedirectToPaymentHistoryTab();
        }

        protected void gvPaymentHistory_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Find button in row
                Button btnViewReceipt = (Button)e.Row.FindControl("btnViewReceipt");
                if (btnViewReceipt != null)
                {
                    // Set command argument to row index
                    btnViewReceipt.CommandArgument = e.Row.RowIndex.ToString();
                }
            }
        }

        protected void btnGenerateReport_Click(object sender, EventArgs e)
        {
            // Generate report based on selected type and date range
            string reportType = ddlReportType.SelectedValue;
            DateTime fromDate = Convert.ToDateTime(txtReportDateFrom.Text);
            DateTime toDate = Convert.ToDateTime(txtReportDateTo.Text);

            // Load report data
            DataTable reportData = GetFineReportData(reportType, fromDate, toDate);

            // Display report in a GridView
            // This is a simplified implementation - in a real application, you might use a reporting tool
            ShowNotification("Success", $"Report generated successfully from {fromDate:dd/MM/yyyy} to {toDate:dd/MM/yyyy}", "success");
            RedirectToReportsTab();
        }

        protected void btnExportExcel_Click(object sender, EventArgs e)
        {
            // Export to Excel functionality
            ShowNotification("Information", "Excel export functionality would be implemented here", "success");
            RedirectToReportsTab();
        }

        protected void btnExportPDF_Click(object sender, EventArgs e)
        {
            // Export to PDF functionality
            ShowNotification("Information", "PDF export functionality would be implemented here", "success");
            RedirectToReportsTab();
        }

        protected void btnPrintReport_Click(object sender, EventArgs e)
        {
            // Print report functionality
            ShowNotification("Information", "Print report functionality would be implemented here", "success");
            RedirectToReportsTab();
        }

        protected void btnCloseNotification_Click(object sender, EventArgs e)
        {
            pnlNotification.Visible = false;
            // Don't redirect when closing notification
        }

        #region Helper Methods

        private void RedirectToFirstTab()
        {
            // Add JavaScript to redirect to the first tab after postback
            ScriptManager.RegisterStartupScript(this, GetType(), "RedirectToFirstTab",
                "document.addEventListener('DOMContentLoaded', function() { showTab('manage-tab'); });", true);
        }

        private void RedirectToPaymentHistoryTab()
        {
            // Add JavaScript to redirect to the payment history tab after postback
            ScriptManager.RegisterStartupScript(this, GetType(), "RedirectToPaymentHistoryTab",
                "document.addEventListener('DOMContentLoaded', function() { showTab('history-tab'); });", true);
        }

        private void RedirectToReportsTab()
        {
            // Add JavaScript to redirect to the reports tab after postback
            ScriptManager.RegisterStartupScript(this, GetType(), "RedirectToReportsTab",
                "document.addEventListener('DOMContentLoaded', function() { showTab('reports-tab'); });", true);
        }

        private void LoadFines()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT f.FineID, f.LoanID, f.MemberID, f.FineAmount, f.PaidAmount, 
                                        f.FineDate, f.DueDate, f.FineType, f.FineStatus, f.Description,
                                        m.FirstName + ' ' + m.LastName AS MemberName
                                        FROM Fines f
                                        INNER JOIN Members m ON f.MemberID = m.MemberID
                                        WHERE 1=1";

                    // Add filters
                    List<SqlParameter> parameters = new List<SqlParameter>();

                    if (ddlFineStatusFilter.SelectedValue != "All")
                    {
                        query += " AND f.FineStatus = @FineStatus";
                        parameters.Add(new SqlParameter("@FineStatus", ddlFineStatusFilter.SelectedValue));
                    }

                    if (ddlFineTypeFilter.SelectedValue != "All")
                    {
                        query += " AND f.FineType = @FineType";
                        parameters.Add(new SqlParameter("@FineType", ddlFineTypeFilter.SelectedValue));
                    }

                    if (!string.IsNullOrEmpty(txtFineDateFrom.Text))
                    {
                        query += " AND f.FineDate >= @DateFrom";
                        parameters.Add(new SqlParameter("@DateFrom", Convert.ToDateTime(txtFineDateFrom.Text)));
                    }

                    if (!string.IsNullOrEmpty(txtFineDateTo.Text))
                    {
                        query += " AND f.FineDate <= @DateTo";
                        parameters.Add(new SqlParameter("@DateTo", Convert.ToDateTime(txtFineDateTo.Text).AddDays(1).AddSeconds(-1)));
                    }

                    if (!string.IsNullOrEmpty(txtSearchFines.Text))
                    {
                        query += " AND (m.FirstName LIKE @Search OR m.LastName LIKE @Search OR CONVERT(varchar, f.FineID) LIKE @Search OR CONVERT(varchar, f.LoanID) LIKE @Search)";
                        parameters.Add(new SqlParameter("@Search", "%" + txtSearchFines.Text + "%"));
                    }

                    query += " ORDER BY f.FineDate DESC";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddRange(parameters.ToArray());
                        connection.Open();

                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                gvFines.DataSource = dt;
                                gvFines.DataBind();
                                gvFines.Visible = true;
                                pnlEmptyFines.Visible = false;
                            }
                            else
                            {
                                gvFines.Visible = false;
                                pnlEmptyFines.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while loading fines: " + ex.Message, "error");
            }
        }

        private void LoadFineStatistics()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    // Total fines
                    string totalQuery = "SELECT ISNULL(SUM(FineAmount), 0) FROM Fines";
                    using (SqlCommand cmd = new SqlCommand(totalQuery, connection))
                    {
                        connection.Open();
                        decimal total = Convert.ToDecimal(cmd.ExecuteScalar());
                        totalFines.InnerText = total.ToString("C");
                    }

                    // Unpaid fines
                    string unpaidQuery = "SELECT ISNULL(SUM(FineAmount - PaidAmount), 0) FROM Fines WHERE FineStatus IN ('Unpaid', 'Partial')";
                    using (SqlCommand cmd = new SqlCommand(unpaidQuery, connection))
                    {
                        decimal unpaid = Convert.ToDecimal(cmd.ExecuteScalar());
                        unpaidFines.InnerText = unpaid.ToString("C");
                    }

                    // Paid fines
                    string paidQuery = "SELECT ISNULL(SUM(PaidAmount),0) FROM Fines WHERE FineStatus = 'Paid'";
                    using (SqlCommand cmd = new SqlCommand(paidQuery, connection))
                    {
                        decimal paid = Convert.ToDecimal(cmd.ExecuteScalar());
                        paidFines.InnerText = paid.ToString("C");
                    }

                    // Waived fines
                    string waivedQuery = "SELECT ISNULL(SUM(FineAmount - PaidAmount), 0) FROM Fines WHERE FineStatus = 'Waived'";
                    using (SqlCommand cmd = new SqlCommand(waivedQuery, connection))
                    {
                        decimal waived = Convert.ToDecimal(cmd.ExecuteScalar());
                        waivedFines.InnerText = waived.ToString("C");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while loading fine statistics: " + ex.Message, "error");
            }
        }

        private void LoadPaymentHistory()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT t.TransactionID, t.MemberID, t.TransactionType, t.Amount, 
                                        t.PaymentMethod, t.TransactionDate, t.PaymentStatus, t.ReferenceNumber,
                                        m.FirstName + ' ' + m.LastName AS MemberName
                                        FROM Transactions t
                                        INNER JOIN Members m ON t.MemberID = m.MemberID
                                        WHERE t.TransactionType = 'Fine Payment'";

                    // Add filters
                    List<SqlParameter> parameters = new List<SqlParameter>();

                    if (ddlPaymentMethodFilter.SelectedValue != "All")
                    {
                        query += " AND t.PaymentMethod = @PaymentMethod";
                        parameters.Add(new SqlParameter("@PaymentMethod", ddlPaymentMethodFilter.SelectedValue));
                    }

                    if (!string.IsNullOrEmpty(txtPaymentDateFrom.Text))
                    {
                        query += " AND t.TransactionDate >= @DateFrom";
                        parameters.Add(new SqlParameter("@DateFrom", Convert.ToDateTime(txtPaymentDateFrom.Text)));
                    }

                    if (!string.IsNullOrEmpty(txtPaymentDateTo.Text))
                    {
                        query += " AND t.TransactionDate <= @DateTo";
                        parameters.Add(new SqlParameter("@DateTo", Convert.ToDateTime(txtPaymentDateTo.Text).AddDays(1).AddSeconds(-1)));
                    }

                    if (!string.IsNullOrEmpty(txtSearchPaymentHistory.Text))
                    {
                        query += " AND (m.FirstName LIKE @Search OR m.LastName LIKE @Search OR CONVERT(varchar, t.TransactionID) LIKE @Search OR t.ReferenceNumber LIKE @Search)";
                        parameters.Add(new SqlParameter("@Search", "%" + txtSearchPaymentHistory.Text + "%"));
                    }

                    query += " ORDER BY t.TransactionDate DESC";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddRange(parameters.ToArray());
                        connection.Open();

                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                gvPaymentHistory.DataSource = dt;
                                gvPaymentHistory.DataBind();
                                gvPaymentHistory.Visible = true;
                                pnlEmptyPaymentHistory.Visible = false;
                            }
                            else
                            {
                                gvPaymentHistory.Visible = false;
                                pnlEmptyPaymentHistory.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while loading payment history: " + ex.Message, "error");
            }
        }

        private void LoadChartStatistics()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    // Fines by Type
                    Dictionary<string, decimal> finesByType = new Dictionary<string, decimal>();

                    string typeQuery = @"SELECT FineType, SUM(FineAmount) AS TotalAmount 
                                        FROM Fines 
                                        GROUP BY FineType";

                    using (SqlCommand cmd = new SqlCommand(typeQuery, connection))
                    {
                        connection.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                string fineType = reader["FineType"].ToString();
                                decimal totalAmount = Convert.ToDecimal(reader["TotalAmount"]);
                                finesByType[fineType] = totalAmount;
                            }
                        }
                    }

                    // Update UI with fine type statistics
                    lateReturnAmount.InnerText = finesByType.ContainsKey("Late Return") ? finesByType["Late Return"].ToString("C") : "$0.00";
                    bookLostAmount.InnerText = finesByType.ContainsKey("Book Lost") ? finesByType["Book Lost"].ToString("C") : "$0.00";
                    bookDamagedAmount.InnerText = finesByType.ContainsKey("Book Damaged") ? finesByType["Book Damaged"].ToString("C") : "$0.00";
                    otherAmount.InnerText = finesByType.ContainsKey("Other") ? finesByType["Other"].ToString("C") : "$0.00";

                    totalFineTypes.InnerText = finesByType.Count.ToString();

                    if (finesByType.Count > 0)
                    {
                        var mostCommon = finesByType.OrderByDescending(kvp => kvp.Value).First();
                        mostCommonType.InnerText = mostCommon.Key;
                    }
                    else
                    {
                        mostCommonType.InnerText = "-";
                    }

                    // Fines by Month
                    Dictionary<string, decimal> finesByMonth = new Dictionary<string, decimal>();

                    string monthQuery = @"SELECT FORMAT(FineDate, 'yyyy-MM') AS Month, SUM(FineAmount) AS TotalAmount 
                                         FROM Fines 
                                         WHERE FineDate >= DATEADD(month, -6, GETDATE())
                                         GROUP BY FORMAT(FineDate, 'yyyy-MM')
                                         ORDER BY Month";

                    using (SqlCommand cmd = new SqlCommand(monthQuery, connection))
                    {
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                string month = reader["Month"].ToString();
                                decimal totalAmount = Convert.ToDecimal(reader["TotalAmount"]);
                                finesByMonth[month] = totalAmount;
                            }
                        }
                    }

                    // Update UI with monthly statistics
                    string currentMonth = DateTime.Now.ToString("yyyy-MM");
                    string lastMonth = DateTime.Now.AddMonths(-1).ToString("yyyy-MM");
                    string threeMonthsAgo = DateTime.Now.AddMonths(-3).ToString("yyyy-MM");
                    string sixMonthsAgo = DateTime.Now.AddMonths(-6).ToString("yyyy-MM");

                    thisMonthAmount.InnerText = finesByMonth.ContainsKey(currentMonth) ? finesByMonth[currentMonth].ToString("C") : "$0.00";
                    lastMonthAmount.InnerText = finesByMonth.ContainsKey(lastMonth) ? finesByMonth[lastMonth].ToString("C") : "$0.00";
                    threeMonthsAmount.InnerText = finesByMonth.ContainsKey(threeMonthsAgo) ? finesByMonth[threeMonthsAgo].ToString("C") : "$0.00";
                    sixMonthsAmount.InnerText = finesByMonth.ContainsKey(sixMonthsAgo) ? finesByMonth[sixMonthsAgo].ToString("C") : "$0.00";

                    if (finesByMonth.Count > 0)
                    {
                        decimal average = finesByMonth.Values.Average();
                        averageMonthly.InnerText = average.ToString("C");

                        // Calculate trend (simplified)
                        if (finesByMonth.Count >= 2)
                        {
                            var months = finesByMonth.Keys.OrderBy(k => k).ToList();
                            decimal firstMonth = finesByMonth[months.First()];
                            decimal Months = finesByMonth[months.Last()];

                            if (Months > firstMonth)
                            {
                                trendIndicator.InnerText = "↑ Up";
                                trendIndicator.Style["color"] = "var(--error)";
                            }
                            else if (Months < firstMonth)
                            {
                                trendIndicator.InnerText = "↓ Down";
                                trendIndicator.Style["color"] = "var(--success)";
                            }
                            else
                            {
                                trendIndicator.InnerText = "→ Stable";
                                trendIndicator.Style["color"] = "var(--warning)";
                            }
                        }
                        else
                        {
                            trendIndicator.InnerText = "-";
                        }
                    }
                    else
                    {
                        averageMonthly.InnerText = "$0.00";
                        trendIndicator.InnerText = "-";
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while loading chart statistics: " + ex.Message, "error");
            }
        }

        private Member GetMemberByCode(string memberCode)
        {
            Member member = null;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT * FROM Members WHERE MemberCode = @MemberCode AND Status = 'Active'";

                using (SqlCommand cmd = new SqlCommand(query, connection))
                {
                    cmd.Parameters.AddWithValue("@MemberCode", memberCode);
                    connection.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            member = new Member
                            {
                                MemberID = Convert.ToInt32(reader["MemberID"]),
                                MemberCode = reader["MemberCode"].ToString(),
                                FirstName = reader["FirstName"].ToString(),
                                LastName = reader["LastName"].ToString(),
                                Email = reader["Email"].ToString(),
                                MembershipType = reader["MembershipType"].ToString()
                            };
                        }
                    }
                }
            }

            return member;
        }

        private List<Fine> GetUnpaidFinesByMember(int memberId)
        {
            List<Fine> fines = new List<Fine>();

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"SELECT * FROM Fines 
                                WHERE MemberID = @MemberID AND FineStatus IN ('Unpaid', 'Partial')
                                ORDER BY FineDate DESC";

                using (SqlCommand cmd = new SqlCommand(query, connection))
                {
                    cmd.Parameters.AddWithValue("@MemberID", memberId);
                    connection.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            fines.Add(new Fine
                            {
                                FineID = Convert.ToInt32(reader["FineID"]),
                                LoanID = Convert.ToInt32(reader["LoanID"]),
                                MemberID = Convert.ToInt32(reader["MemberID"]),
                                FineAmount = Convert.ToDecimal(reader["FineAmount"]),
                                PaidAmount = Convert.ToDecimal(reader["PaidAmount"]),
                                FineDate = Convert.ToDateTime(reader["FineDate"]),
                                DueDate = Convert.ToDateTime(reader["DueDate"]),
                                FineType = reader["FineType"].ToString(),
                                FineStatus = reader["FineStatus"].ToString(),
                                Description = reader["Description"].ToString()
                            });
                        }
                    }
                }
            }

            return fines;
        }

        private void ViewFineDetails(int fineId)
        {
            // This would typically navigate to a details page or show a modal
            // For simplicity, we'll just show a notification
            ShowNotification("Information", $"Viewing details for fine ID: {fineId}", "success");
        }

        private void PreparePayment(int fineId)
        {
            try
            {
                // Get the fine details
                Fine fine = GetFineById(fineId);
                if (fine == null)
                {
                    ShowNotification("Error", "Fine not found", "error");
                    return;
                }

                // Get the member details
                Member member = GetMemberById(fine.MemberID);
                if (member == null)
                {
                    ShowNotification("Error", "Member not found", "error");
                    return;
                }

                // Set the current member and selected fines
                CurrentPaymentMember = member;
                SelectedFinesForPayment = new List<Fine> { fine };

                // Display member info and payment form
                DisplayPaymentMemberInfo(member);
                DisplayPaymentSummary(SelectedFinesForPayment);
                pnlPaymentForm.Visible = true;

                // Set the member code in the search box
                txtPaymentMemberCode.Text = member.MemberCode;

                // Switch to payment tab - this is the key fix
                ScriptManager.RegisterStartupScript(this, GetType(), "SwitchToPaymentTab",
                    "document.addEventListener('DOMContentLoaded', function() { showTab('payment-tab'); });", true);
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while preparing payment: " + ex.Message, "error");
            }
        }

        private void WaiveFine(int fineId)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    // Update fine status to waived
                    string updateQuery = @"UPDATE Fines SET FineStatus = 'Waived', UpdatedDate = @UpdatedDate 
                                         WHERE FineID = @FineID";

                    using (SqlCommand cmd = new SqlCommand(updateQuery, connection))
                    {
                        cmd.Parameters.AddWithValue("@FineID", fineId);
                        cmd.Parameters.AddWithValue("@UpdatedDate", DateTime.Now);
                        cmd.ExecuteNonQuery();
                    }

                    // Create audit log
                    CreateAuditLog(connection, "Fines", fineId, "UPDATE", "", "Fine waived",
                                 Environment.MachineName, Request.UserAgent);

                    ShowNotification("Success", "Fine waived successfully", "success");
                    LoadFines();
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while waiving the fine: " + ex.Message, "error");
            }
        }

        private Fine GetFineById(int fineId)
        {
            Fine fine = null;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT * FROM Fines WHERE FineID = @FineID";

                using (SqlCommand cmd = new SqlCommand(query, connection))
                {
                    cmd.Parameters.AddWithValue("@FineID", fineId);
                    connection.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            fine = new Fine
                            {
                                FineID = Convert.ToInt32(reader["FineID"]),
                                LoanID = Convert.ToInt32(reader["LoanID"]),
                                MemberID = Convert.ToInt32(reader["MemberID"]),
                                FineAmount = Convert.ToDecimal(reader["FineAmount"]),
                                PaidAmount = Convert.ToDecimal(reader["PaidAmount"]),
                                FineDate = Convert.ToDateTime(reader["FineDate"]),
                                DueDate = Convert.ToDateTime(reader["DueDate"]),
                                FineType = reader["FineType"].ToString(),
                                FineStatus = reader["FineStatus"].ToString(),
                                Description = reader["Description"].ToString()
                            };
                        }
                    }
                }
            }

            return fine;
        }

        private Member GetMemberById(int memberId)
        {
            Member member = null;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT * FROM Members WHERE MemberID = @MemberID";

                using (SqlCommand cmd = new SqlCommand(query, connection))
                {
                    cmd.Parameters.AddWithValue("@MemberID", memberId);
                    connection.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            member = new Member
                            {
                                MemberID = Convert.ToInt32(reader["MemberID"]),
                                MemberCode = reader["MemberCode"].ToString(),
                                FirstName = reader["FirstName"].ToString(),
                                LastName = reader["LastName"].ToString(),
                                Email = reader["Email"].ToString(),
                                MembershipType = reader["MembershipType"].ToString()
                            };
                        }
                    }
                }
            }

            return member;
        }

        private void DisplayPaymentMemberInfo(Member member)
        {
            lblPaymentMemberName.Text = member.FirstName + " " + member.LastName;
            lblPaymentMemberEmail.Text = member.Email;
            lblPaymentMembershipType.Text = member.MembershipType;

            pnlPaymentMemberInfo.Visible = true;
        }

        private void DisplayPaymentSummary(List<Fine> fines)
        {
            decimal totalAmount = 0;

            foreach (var fine in fines)
            {
                totalAmount += (fine.FineAmount - fine.PaidAmount);
            }

            rptPaymentSummary.DataSource = fines;
            rptPaymentSummary.DataBind();

            lblTotalAmountDue.Text = totalAmount.ToString("C");
            txtPaymentAmount.Text = totalAmount.ToString();
        }

        private void DisplayReceipt(int transactionId, string referenceNumber, decimal amount)
        {
            // Get transaction details
            Transaction transaction = GetTransactionById(transactionId);
            if (transaction == null)
            {
                ShowNotification("Error", "Transaction not found", "error");
                return;
            }

            // Get member details
            Member member = GetMemberById(transaction.MemberID);

            // Get fine details for this transaction
            List<Fine> fines = GetFinesByTransaction(transactionId);

            // Display receipt
            lblReceiptNumber.Text = referenceNumber;
            lblReceiptDate.Text = DateTime.Now.ToString("dd/MM/yyyy HH:mm:ss");
            lblReceiptMember.Text = member.FirstName + " " + member.LastName;
            lblReceiptPaymentMethod.Text = transaction.PaymentMethod;
            lblReceiptTotalPaid.Text = amount.ToString("C");

            rptReceiptDetails.DataSource = fines;
            rptReceiptDetails.DataBind();

            pnlReceiptPreview.Visible = true;
        }

        private void ViewReceipt(int transactionId)
        {
            // Get transaction details
            Transaction transaction = GetTransactionById(transactionId);
            if (transaction == null)
            {
                ShowNotification("Error", "Transaction not found", "error");
                return;
            }

            // Get member details
            Member member = GetMemberById(transaction.MemberID);

            // Get fine details for this transaction
            List<Fine> fines = GetFinesByTransaction(transactionId);

            // Display receipt
            lblReceiptNumber.Text = transaction.ReferenceNumber;
            lblReceiptDate.Text = transaction.TransactionDate.ToString("dd/MM/yyyy HH:mm:ss");
            lblReceiptMember.Text = member.FirstName + " " + member.LastName;
            lblReceiptPaymentMethod.Text = transaction.PaymentMethod;
            lblReceiptTotalPaid.Text = transaction.Amount.ToString("C");

            rptReceiptDetails.DataSource = fines;
            rptReceiptDetails.DataBind();

            pnlReceiptPreview.Visible = true;

            // Switch to payment tab
            ScriptManager.RegisterStartupScript(this, GetType(), "SwitchToPaymentTab", "showTab('payment-tab');", true);
        }

        private Transaction GetTransactionById(int transactionId)
        {
            Transaction transaction = null;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT * FROM Transactions WHERE TransactionID = @TransactionID";

                using (SqlCommand cmd = new SqlCommand(query, connection))
                {
                    cmd.Parameters.AddWithValue("@TransactionID", transactionId);
                    connection.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            transaction = new Transaction
                            {
                                TransactionID = Convert.ToInt32(reader["TransactionID"]),
                                MemberID = Convert.ToInt32(reader["MemberID"]),
                                TransactionType = reader["TransactionType"].ToString(),
                                Amount = Convert.ToDecimal(reader["Amount"]),
                                PaymentMethod = reader["PaymentMethod"].ToString(),
                                TransactionDate = Convert.ToDateTime(reader["TransactionDate"]),
                                PaymentStatus = reader["PaymentStatus"].ToString(),
                                ReferenceNumber = reader["ReferenceNumber"].ToString(),
                                Description = reader["Description"].ToString()
                            };
                        }
                    }
                }
            }

            return transaction;
        }

        private List<Fine> GetFinesByTransaction(int transactionId)
        {
            // This is a simplified implementation
            // In a real application, you might have a more complex relationship between transactions and fines
            // For now, we'll just return fines that were updated around the transaction time
            List<Fine> fines = new List<Fine>();
            Transaction transaction = GetTransactionById(transactionId);

            if (transaction == null)
                return fines;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"SELECT TOP 5 * FROM Fines 
                                WHERE MemberID = @MemberID AND UpdatedDate >= @TransactionDate
                                ORDER BY UpdatedDate DESC";

                using (SqlCommand cmd = new SqlCommand(query, connection))
                {
                    cmd.Parameters.AddWithValue("@MemberID", transaction.MemberID);
                    cmd.Parameters.AddWithValue("@TransactionDate", transaction.TransactionDate.AddMinutes(-5));
                    connection.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            fines.Add(new Fine
                            {
                                FineID = Convert.ToInt32(reader["FineID"]),
                                FineType = reader["FineType"].ToString(),
                                PaidAmount = Convert.ToDecimal(reader["PaidAmount"])
                            });
                        }
                    }
                }
            }

            return fines;
        }

        private DataTable GetFineReportData(string reportType, DateTime fromDate, DateTime toDate)
        {
            DataTable dt = new DataTable();

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"SELECT f.FineID, f.LoanID, m.FirstName + ' ' + m.LastName AS MemberName,
                                f.FineType, f.FineAmount, f.PaidAmount, f.FineStatus,
                                f.FineDate, f.DueDate, f.Description
                                FROM Fines f
                                INNER JOIN Members m ON f.MemberID = m.MemberID
                                WHERE f.FineDate BETWEEN @FromDate AND @ToDate
                                ORDER BY f.FineDate DESC";

                using (SqlCommand cmd = new SqlCommand(query, connection))
                {
                    cmd.Parameters.AddWithValue("@FromDate", fromDate);
                    cmd.Parameters.AddWithValue("@ToDate", toDate.AddDays(1).AddSeconds(-1));

                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        adapter.Fill(dt);
                    }
                }
            }

            return dt;
        }

        private void CreateAuditLog(SqlConnection connection, string tableName, int recordID, string action,
                                  string oldValues, string newValues, string ipAddress, string userAgent, SqlTransaction transaction = null)
        {
            string query = @"INSERT INTO AuditLog (TableName, RecordID, Action, OldValues, NewValues, 
                            ChangedBy, ChangedDate, IPAddress, UserAgent) 
                            VALUES (@TableName, @RecordID, @Action, @OldValues, @NewValues, 
                            @ChangedBy, @ChangedDate, @IPAddress, @UserAgent)";

            using (SqlCommand cmd = new SqlCommand(query, connection, transaction))
            {
                cmd.Parameters.AddWithValue("@TableName", tableName);
                cmd.Parameters.AddWithValue("@RecordID", recordID);
                cmd.Parameters.AddWithValue("@Action", action);
                cmd.Parameters.AddWithValue("@OldValues", oldValues);
                cmd.Parameters.AddWithValue("@NewValues", newValues);
                cmd.Parameters.AddWithValue("@ChangedBy", 1); // Assuming staff ID 1 for now
                cmd.Parameters.AddWithValue("@ChangedDate", DateTime.Now);
                cmd.Parameters.AddWithValue("@IPAddress", ipAddress);
                cmd.Parameters.AddWithValue("@UserAgent", userAgent);
                cmd.ExecuteNonQuery();
            }
        }

        private void ShowNotification(string title, string message, string type)
        {
            pnlNotification.Visible = true;
            notificationTitle.InnerText = title;
            notificationMessage.InnerText = message;

            // Set icon and class based on type
            if (type == "success")
            {
                notificationIcon.Attributes["class"] = "fas fa-check-circle";
                pnlNotification.CssClass = "notification success";
            }
            else if (type == "error")
            {
                notificationIcon.Attributes["class"] = "fas fa-exclamation-circle";
                pnlNotification.CssClass = "notification error";
            }
            else if (type == "warning")
            {
                notificationIcon.Attributes["class"] = "fas fa-exclamation-triangle";
                pnlNotification.CssClass = "notification warning";
            }
            else
            {
                notificationIcon.Attributes["class"] = "fas fa-info-circle";
                pnlNotification.CssClass = "notification";
            }
        }

        private void ClearPaymentForm()
        {
            txtPaymentMemberCode.Text = "";
            pnlPaymentMemberInfo.Visible = false;
            pnlPaymentForm.Visible = false;
            pnlReceiptPreview.Visible = false;
            CurrentPaymentMember = null;
            SelectedFinesForPayment = new List<Fine>();
        }

        #endregion

        #region Data Models

        private class Member
        {
            public int MemberID { get; set; }
            public string MemberCode { get; set; }
            public string FirstName { get; set; }
            public string LastName { get; set; }
            public string Email { get; set; }
            public string MembershipType { get; set; }
        }

        private class Fine
        {
            public int FineID { get; set; }
            public int LoanID { get; set; }
            public int MemberID { get; set; }
            public decimal FineAmount { get; set; }
            public decimal PaidAmount { get; set; }
            public DateTime FineDate { get; set; }
            public DateTime DueDate { get; set; }
            public string FineType { get; set; }
            public string FineStatus { get; set; }
            public string Description { get; set; }
        }

        private class Transaction
        {
            public int TransactionID { get; set; }
            public int MemberID { get; set; }
            public string TransactionType { get; set; }
            public decimal Amount { get; set; }
            public string PaymentMethod { get; set; }
            public DateTime TransactionDate { get; set; }
            public string PaymentStatus { get; set; }
            public string ReferenceNumber { get; set; }
            public string Description { get; set; }
        }

        #endregion
    }
}