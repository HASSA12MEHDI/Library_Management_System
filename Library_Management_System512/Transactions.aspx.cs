using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Library_Management_System512
{
    public partial class Transactions : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindTransactions();
                PopulateDropDowns();
                LoadStatistics();
                txtTransactionDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        private void BindTransactions(string searchTerm = "", string filterType = "", string filterStatus = "", string filterMethod = "", string dateFrom = "", string dateTo = "")
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"
                        SELECT 
                            t.TransactionID, 
                            m.FirstName + ' ' + m.LastName AS MemberName, 
                            t.TransactionType, 
                            t.TransactionDate, 
                            t.Amount, 
                            t.PaymentMethod, 
                            t.PaymentStatus, 
                            t.ReferenceNumber, 
                            t.Description,
                            u.FullName AS ProcessedByName
                        FROM Transactions t
                        LEFT JOIN Members m ON t.MemberID = m.MemberID
                        LEFT JOIN vw_UserDetails u ON t.ProcessedBy = u.UserID
                        WHERE 1=1";

                    // Build query dynamically based on filters
                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        query += " AND (t.ReferenceNumber LIKE '%' + @SearchTerm + '%' OR t.Description LIKE '%' + @SearchTerm + '%')";
                    }
                    if (!string.IsNullOrEmpty(filterType))
                    {
                        query += " AND t.TransactionType = @FilterType";
                    }
                    if (!string.IsNullOrEmpty(filterStatus))
                    {
                        query += " AND t.PaymentStatus = @FilterStatus";
                    }
                    if (!string.IsNullOrEmpty(filterMethod))
                    {
                        query += " AND t.PaymentMethod = @FilterMethod";
                    }
                    if (!string.IsNullOrEmpty(dateFrom))
                    {
                        query += " AND CONVERT(DATE, t.TransactionDate) >= @DateFrom";
                    }
                    if (!string.IsNullOrEmpty(dateTo))
                    {
                        query += " AND CONVERT(DATE, t.TransactionDate) <= @DateTo";
                    }

                    query += " ORDER BY t.TransactionDate DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        if (!string.IsNullOrEmpty(searchTerm))
                            cmd.Parameters.AddWithValue("@SearchTerm", searchTerm);
                        if (!string.IsNullOrEmpty(filterType))
                            cmd.Parameters.AddWithValue("@FilterType", filterType);
                        if (!string.IsNullOrEmpty(filterStatus))
                            cmd.Parameters.AddWithValue("@FilterStatus", filterStatus);
                        if (!string.IsNullOrEmpty(filterMethod))
                            cmd.Parameters.AddWithValue("@FilterMethod", filterMethod);
                        if (!string.IsNullOrEmpty(dateFrom))
                            cmd.Parameters.AddWithValue("@DateFrom", dateFrom);
                        if (!string.IsNullOrEmpty(dateTo))
                            cmd.Parameters.AddWithValue("@DateTo", dateTo);

                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);

                            rptTransactions.DataSource = dt;
                            rptTransactions.DataBind();
                            pnlEmpty.Visible = dt.Rows.Count == 0;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error loading transactions: {ex.Message}", false);
            }
        }

        private void PopulateDropDowns()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Populate Members DropDownList
                    DataTable membersTable = new DataTable();
                    using (SqlCommand cmd = new SqlCommand("SELECT MemberID, FirstName + ' ' + LastName AS FullName FROM Members WHERE Status = 'Active' ORDER BY FirstName, LastName", con))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            sda.Fill(membersTable);
                        }
                    }

                    ddlMember.DataSource = membersTable;
                    ddlMember.DataTextField = "FullName";
                    ddlMember.DataValueField = "MemberID";
                    ddlMember.DataBind();

                    // Populate Users DropDownList
                    DataTable usersTable = new DataTable();
                    using (SqlCommand cmd = new SqlCommand("SELECT UserID, FullName FROM vw_UserDetails WHERE IsActive = 1 ORDER BY FullName", con))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            sda.Fill(usersTable);
                        }
                    }

                    ddlProcessedBy.DataSource = usersTable;
                    ddlProcessedBy.DataTextField = "FullName";
                    ddlProcessedBy.DataValueField = "UserID";
                    ddlProcessedBy.DataBind();

                    // Set current user as default if available
                    if (Session["UserID"] != null)
                    {
                        string currentUserId = Session["UserID"].ToString();
                        if (ddlProcessedBy.Items.FindByValue(currentUserId) != null)
                        {
                            ddlProcessedBy.SelectedValue = currentUserId;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error loading dropdowns: {ex.Message}", false);
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindTransactions(
                txtSearch.Text.Trim(),
                ddlTransactionTypeFilter.SelectedValue,
                ddlPaymentStatusFilter.SelectedValue,
                ddlPaymentMethodFilter.SelectedValue,
                txtDateFromFilter.Text,
                txtDateToFilter.Text
            );
            ShowAlert("Filters applied successfully!", true);
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlTransactionTypeFilter.SelectedIndex = 0;
            ddlPaymentStatusFilter.SelectedIndex = 0;
            ddlPaymentMethodFilter.SelectedIndex = 0;
            txtDateFromFilter.Text = "";
            txtDateToFilter.Text = "";
            BindTransactions();
            ShowAlert("Filters reset successfully!", true);
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                ShowAlert("Please fix validation errors before saving.", false);
                return;
            }

            try
            {
                bool success;
                string message;

                // Check if we're in edit mode
                if (hfEditMode.Value == "true" && !string.IsNullOrEmpty(hfTransactionId.Value) && hfTransactionId.Value != "0")
                {
                    // Update existing transaction
                    success = UpdateTransactionInDatabase(Convert.ToInt32(hfTransactionId.Value));
                    message = success ? "Transaction updated successfully!" : "Failed to update transaction.";
                }
                else
                {
                    // Save new transaction
                    success = SaveTransactionToDatabase();
                    message = success ? "Transaction saved successfully!" : "Failed to save transaction.";
                }

                if (success)
                {
                    ShowAlert(message, true);
                    ClearForm();
                    BindTransactions();
                    LoadStatistics();

                    ScriptManager.RegisterStartupScript(this, GetType(), "ShowSuccessAndSwitchTab",
                        "showSuccessMessageAndSwitchToTab('list');", true);
                }
                else
                {
                    ShowAlert(message, false);
                }
            }
            catch (SqlException sqlEx)
            {
                if (sqlEx.Number == 2627)
                {
                    ShowAlert("A transaction with this reference number already exists. Please use a different reference number.", false);
                }
                else if (sqlEx.Number == 547)
                {
                    ShowAlert("Invalid member or user selected. Please check your selections.", false);
                }
                else
                {
                    ShowAlert($"Database error: {sqlEx.Message}", false);
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error saving transaction: {ex.Message}", false);
            }
        }

        private bool SaveTransactionToDatabase()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string referenceNumber = txtReferenceNumber.Text.Trim();
                    if (string.IsNullOrEmpty(referenceNumber))
                    {
                        referenceNumber = "TXN-" + DateTime.Now.ToString("yyyyMMddHHmmssfff");
                        txtReferenceNumber.Text = referenceNumber;
                    }

                    string query = @"INSERT INTO Transactions 
                                    (MemberID, TransactionType, TransactionDate, Amount, PaymentMethod, 
                                     PaymentStatus, ReferenceNumber, Description, ProcessedBy) 
                                    VALUES 
                                    (@MemberID, @TransactionType, @TransactionDate, @Amount, @PaymentMethod, 
                                     @PaymentStatus, @ReferenceNumber, @Description, @ProcessedBy)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", ddlMember.SelectedValue);
                        cmd.Parameters.AddWithValue("@TransactionType", ddlTransactionType.SelectedValue);
                        cmd.Parameters.AddWithValue("@TransactionDate", Convert.ToDateTime(txtTransactionDate.Text));
                        cmd.Parameters.AddWithValue("@Amount", Convert.ToDecimal(txtAmount.Text));
                        cmd.Parameters.AddWithValue("@PaymentMethod", ddlPaymentMethod.SelectedValue);
                        cmd.Parameters.AddWithValue("@PaymentStatus", ddlPaymentStatus.SelectedValue);
                        cmd.Parameters.AddWithValue("@ReferenceNumber", referenceNumber);
                        cmd.Parameters.AddWithValue("@Description",
                            string.IsNullOrEmpty(txtDescription.Text) ? (object)DBNull.Value : txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@ProcessedBy", ddlProcessedBy.SelectedValue);

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();
                        return rowsAffected > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                throw;
            }
        }

        private bool UpdateTransactionInDatabase(int transactionId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"UPDATE Transactions 
                                    SET MemberID = @MemberID, 
                                        TransactionType = @TransactionType, 
                                        TransactionDate = @TransactionDate, 
                                        Amount = @Amount, 
                                        PaymentMethod = @PaymentMethod, 
                                        PaymentStatus = @PaymentStatus, 
                                        ReferenceNumber = @ReferenceNumber, 
                                        Description = @Description, 
                                        ProcessedBy = @ProcessedBy
                                    WHERE TransactionID = @TransactionID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@TransactionID", transactionId);
                        cmd.Parameters.AddWithValue("@MemberID", ddlMember.SelectedValue);
                        cmd.Parameters.AddWithValue("@TransactionType", ddlTransactionType.SelectedValue);
                        cmd.Parameters.AddWithValue("@TransactionDate", Convert.ToDateTime(txtTransactionDate.Text));
                        cmd.Parameters.AddWithValue("@Amount", Convert.ToDecimal(txtAmount.Text));
                        cmd.Parameters.AddWithValue("@PaymentMethod", ddlPaymentMethod.SelectedValue);
                        cmd.Parameters.AddWithValue("@PaymentStatus", ddlPaymentStatus.SelectedValue);
                        cmd.Parameters.AddWithValue("@ReferenceNumber", txtReferenceNumber.Text.Trim());
                        cmd.Parameters.AddWithValue("@Description",
                            string.IsNullOrEmpty(txtDescription.Text) ? (object)DBNull.Value : txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@ProcessedBy", ddlProcessedBy.SelectedValue);

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();
                        return rowsAffected > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                throw;
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            ScriptManager.RegisterStartupScript(this, GetType(), "SwitchToListTab", "switchToTab('list');", true);
        }

        protected void rptTransactions_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int transactionId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "Delete")
            {
                try
                {
                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        string query = "DELETE FROM Transactions WHERE TransactionID = @TransactionID";
                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@TransactionID", transactionId);
                            con.Open();
                            int result = cmd.ExecuteNonQuery();

                            if (result > 0)
                            {
                                ShowAlert("Transaction deleted successfully!", true);
                                BindTransactions();
                                LoadStatistics();
                            }
                            else
                            {
                                ShowAlert("Failed to delete transaction.", false);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowAlert($"Error deleting transaction: {ex.Message}", false);
                }
            }
            else if (e.CommandName == "Edit")
            {
                LoadTransactionForEdit(transactionId);
                ScriptManager.RegisterStartupScript(this, GetType(), "SwitchToAddTab", "switchToTab('add');", true);
            }
        }

        private void LoadTransactionForEdit(int transactionId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Transactions WHERE TransactionID = @TransactionID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@TransactionID", transactionId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Set edit mode
                                hfEditMode.Value = "true";
                                hfTransactionId.Value = transactionId.ToString();

                                // Fill form with existing data
                                ddlMember.SelectedValue = reader["MemberID"].ToString();
                                ddlTransactionType.SelectedValue = reader["TransactionType"].ToString();
                                txtTransactionDate.Text = Convert.ToDateTime(reader["TransactionDate"]).ToString("yyyy-MM-dd");
                                txtAmount.Text = reader["Amount"].ToString();
                                ddlPaymentMethod.SelectedValue = reader["PaymentMethod"].ToString();
                                ddlPaymentStatus.SelectedValue = reader["PaymentStatus"].ToString();
                                txtReferenceNumber.Text = reader["ReferenceNumber"].ToString();
                                txtDescription.Text = reader["Description"].ToString();
                                ddlProcessedBy.SelectedValue = reader["ProcessedBy"].ToString();

                                // Update UI
                                formTitle.InnerText = "Edit Transaction";
                                btnSave.Text = "Update Transaction";

                                ShowAlert("Transaction loaded for editing.", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error loading transaction: {ex.Message}", false);
            }
        }

        private void ClearForm()
        {
            // Clear form fields
            ddlMember.SelectedIndex = 0;
            ddlTransactionType.SelectedIndex = 0;
            txtTransactionDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            txtAmount.Text = "";
            ddlPaymentMethod.SelectedIndex = 0;
            ddlPaymentStatus.SelectedIndex = 0;
            txtReferenceNumber.Text = "";
            txtDescription.Text = "";

            // Reset ProcessedBy to current user
            if (Session["UserID"] != null)
            {
                string currentUserId = Session["UserID"].ToString();
                if (ddlProcessedBy.Items.FindByValue(currentUserId) != null)
                {
                    ddlProcessedBy.SelectedValue = currentUserId;
                }
            }

            // Reset edit mode
            hfEditMode.Value = "false";
            hfTransactionId.Value = "0";
            formTitle.InnerText = "Transaction Information";
            btnSave.Text = "Save Transaction";
        }

        private void LoadStatistics()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    string totalQuery = "SELECT COUNT(*) FROM Transactions";
                    using (SqlCommand cmd = new SqlCommand(totalQuery, con))
                    {
                        lblTotalTransactions.Text = cmd.ExecuteScalar().ToString();
                    }

                    string amountQuery = "SELECT ISNULL(SUM(Amount), 0) FROM Transactions WHERE PaymentStatus = 'Completed'";
                    using (SqlCommand cmd = new SqlCommand(amountQuery, con))
                    {
                        lblTotalAmount.Text = string.Format("{0:C}", cmd.ExecuteScalar());
                    }

                    string completedQuery = "SELECT COUNT(*) FROM Transactions WHERE PaymentStatus = 'Completed'";
                    using (SqlCommand cmd = new SqlCommand(completedQuery, con))
                    {
                        lblCompletedTransactions.Text = cmd.ExecuteScalar().ToString();
                    }

                    string pendingQuery = "SELECT COUNT(*) FROM Transactions WHERE PaymentStatus = 'Pending'";
                    using (SqlCommand cmd = new SqlCommand(pendingQuery, con))
                    {
                        lblPendingTransactions.Text = cmd.ExecuteScalar().ToString();
                    }

                    string statsQuery = @"
                        SELECT TransactionType, COUNT(*) as TransactionCount, 
                               SUM(Amount) as TotalAmount,
                               CAST(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Transactions) AS DECIMAL(5,2)) as Percentage
                        FROM Transactions 
                        GROUP BY TransactionType 
                        ORDER BY TransactionCount DESC";

                    using (SqlCommand cmd = new SqlCommand(statsQuery, con))
                    {
                        DataTable dt = new DataTable();
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            sda.Fill(dt);
                        }
                        rptTransactionStats.DataSource = dt;
                        rptTransactionStats.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error loading statistics: {ex.Message}", false);
            }
        }

        private void ShowAlert(string message, bool isSuccess)
        {
            pnlAlert.Visible = true;
            lblMessage.Text = message;
            pnlAlert.CssClass = isSuccess ? "alert alert-success" : "alert alert-danger";

            string script = $@"
                setTimeout(function() {{
                    var alertPanel = document.getElementById('{pnlAlert.ClientID}');
                    if (alertPanel) {{
                        alertPanel.style.display = 'block';
                        alertPanel.style.opacity = '1';
                    }}
                }}, 100);";

            ScriptManager.RegisterStartupScript(this, GetType(), "ShowAlert", script, true);
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            btnFilter_Click(sender, e);
        }
    }
}