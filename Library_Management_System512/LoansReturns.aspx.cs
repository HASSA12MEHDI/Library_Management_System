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
    public partial class LoansReturns : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set default date filters
                txtDateFrom.Text = DateTime.Now.AddDays(-30).ToString("yyyy-MM-dd");
                txtDateTo.Text = DateTime.Now.ToString("yyyy-MM-dd");

                // Set default due date for add loan
                txtAddDueDate.Text = DateTime.Now.AddDays(14).ToString("yyyy-MM-dd");

                // Set default filter dates for active loans
                txtDueDateFrom.Text = DateTime.Now.ToString("yyyy-MM-dd");
                txtDueDateTo.Text = DateTime.Now.AddDays(30).ToString("yyyy-MM-dd");

                // Load dropdowns
                LoadMembersDropdown();
                LoadBooksDropdown();
                LoadMembersFilterDropdown();

                // Load data
                LoadLoanHistory();
                LoadActiveLoans();
                LoadStatistics();
            }
        }

        #region Tab 1: Add Loan Methods

        protected void ddlAddMember_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlAddMember.SelectedValue != "0")
            {
                int memberId = Convert.ToInt32(ddlAddMember.SelectedValue);
                Member member = GetMemberByID(memberId);

                if (member != null)
                {
                    DisplayAddMemberInfo(member);
                }
                else
                {
                    pnlAddMemberInfo.Visible = false;
                    ShowNotification("Error", "Member not found", "error");
                }
            }
            else
            {
                pnlAddMemberInfo.Visible = false;
            }
        }

        protected void ddlAddBook_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlAddBook.SelectedValue != "0")
            {
                int bookId = Convert.ToInt32(ddlAddBook.SelectedValue);
                Book book = GetBookByID(bookId);

                if (book != null)
                {
                    DisplayAddBookInfo(book);
                    LoadBookCopiesDropdown(bookId);
                }
                else
                {
                    pnlAddBookInfo.Visible = false;
                    bookCopyRow.Visible = false;
                    ShowNotification("Error", "Book not found", "error");
                }
            }
            else
            {
                pnlAddBookInfo.Visible = false;
                bookCopyRow.Visible = false;
            }
        }

        protected void txtAddMemberSearch_TextChanged(object sender, EventArgs e)
        {
            SearchMembers(txtAddMemberSearch.Text.Trim());
        }

        protected void txtAddBookSearch_TextChanged(object sender, EventArgs e)
        {
            SearchBooks(txtAddBookSearch.Text.Trim());
        }

        protected void btnPreviewAddLoan_Click(object sender, EventArgs e)
        {
            if (ValidateAddLoan())
            {
                try
                {
                    int memberId = Convert.ToInt32(ddlAddMember.SelectedValue);
                    int bookId = Convert.ToInt32(ddlAddBook.SelectedValue);
                    int copyId = Convert.ToInt32(ddlAddBookCopy.SelectedValue);
                    DateTime dueDate = Convert.ToDateTime(txtAddDueDate.Text);
                    string notes = txtAddNotes.Text;

                    Member member = GetMemberByID(memberId);
                    Book book = GetBookByID(bookId);
                    BookCopy bookCopy = GetBookCopyByID(copyId);

                    if (member == null || book == null || bookCopy == null)
                    {
                        ShowNotification("Error", "Invalid member, book, or copy selection", "error");
                        return;
                    }

                    // Calculate loan period
                    int loanPeriod = (dueDate - DateTime.Now).Days;

                    // Display loan summary
                    lblSummaryMember.Text = member.FirstName + " " + member.LastName;
                    lblSummaryBook.Text = book.Title;
                    lblSummaryCopyID.Text = bookCopy.Barcode;
                    lblSummaryDueDate.Text = dueDate.ToString("dd/MM/yyyy");
                    lblSummaryLoanPeriod.Text = loanPeriod.ToString();

                    // Store loan information in session
                    Session["PendingLoan"] = new LoanBook
                    {
                        CopyID = copyId,
                        BookID = bookId,
                        Title = book.Title,
                        Barcode = bookCopy.Barcode,
                        DueDate = dueDate,
                        Notes = notes
                    };

                    pnlAddLoanSummary.Visible = true;
                    btnProcessAddLoan.Visible = true;
                }
                catch (Exception ex)
                {
                    ShowNotification("Error", "Failed to preview loan: " + ex.Message, "error");
                }
            }
        }

        protected void btnProcessAddLoan_Click(object sender, EventArgs e)
        {
            LoanBook loanBook = Session["PendingLoan"] as LoanBook;
            if (loanBook == null)
            {
                ShowNotification("Error", "Please preview loan first", "error");
                return;
            }

            if (ddlAddMember.SelectedValue == "0")
            {
                ShowNotification("Error", "Please select a member first", "error");
                return;
            }

            try
            {
                int memberId = Convert.ToInt32(ddlAddMember.SelectedValue);
                CreateLoan(memberId, loanBook.CopyID, loanBook.DueDate, loanBook.Notes);
                ShowNotification("Success", "Loan processed successfully", "success");
                ClearAddLoanForm();
                LoadActiveLoans();
                LoadStatistics();
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while processing loan: " + ex.Message, "error");
            }
        }

        protected void btnClearAddLoan_Click(object sender, EventArgs e)
        {
            ClearAddLoanForm();
        }

        #endregion

        #region Tab 2: Return Books Methods

        protected void btnSearchReturn_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtReturnBarcode.Text))
            {
                ShowNotification("Error", "Please enter a book barcode", "error");
                return;
            }

            BookCopy bookCopy = GetBookCopyByBarcode(txtReturnBarcode.Text);
            if (bookCopy == null)
            {
                ShowNotification("Error", "Book not found with this barcode", "error");
                return;
            }

            Loan loan = GetActiveLoanByCopyID(bookCopy.CopyID);
            if (loan == null)
            {
                ShowNotification("Error", "No active loan found for this book", "error");
                return;
            }

            DisplayReturnInfo(loan, bookCopy);
        }

        protected void btnProcessReturn_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtReturnBarcode.Text))
            {
                ShowNotification("Error", "Please search for a book first", "error");
                return;
            }

            try
            {
                BookCopy bookCopy = GetBookCopyByBarcode(txtReturnBarcode.Text);
                if (bookCopy == null)
                {
                    ShowNotification("Error", "Book not found", "error");
                    return;
                }

                Loan loan = GetActiveLoanByCopyID(bookCopy.CopyID);
                if (loan == null)
                {
                    ShowNotification("Error", "No active loan found", "error");
                    return;
                }

                ProcessReturn(loan);
                ShowNotification("Success", "Book returned successfully", "success");
                ClearReturnForm();
                LoadActiveLoans();
                LoadStatistics();
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while processing return: " + ex.Message, "error");
            }
        }

        protected void btnRenewLoan_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtReturnBarcode.Text))
            {
                ShowNotification("Error", "Please search for a book first", "error");
                return;
            }

            try
            {
                BookCopy bookCopy = GetBookCopyByBarcode(txtReturnBarcode.Text);
                if (bookCopy == null)
                {
                    ShowNotification("Error", "Book not found", "error");
                    return;
                }

                Loan loan = GetActiveLoanByCopyID(bookCopy.CopyID);
                if (loan == null)
                {
                    ShowNotification("Error", "No active loan found", "error");
                    return;
                }

                if (loan.RenewalCount >= 2) // Allow a maximum of 2 renewals
                {
                    ShowNotification("Error", "Maximum renewal limit reached", "error");
                    return;
                }

                RenewLoan(loan);
                ShowNotification("Success", $"Loan renewed successfully until {loan.DueDate.AddDays(14):dd/MM/yyyy}", "success");
                ClearReturnForm();
                LoadActiveLoans();
                LoadStatistics();
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while renewing loan: " + ex.Message, "error");
            }
        }

        protected void btnClearReturn_Click(object sender, EventArgs e)
        {
            ClearReturnForm();
        }

        #endregion

        #region Tab 3: Active Loans Methods

        protected void txtSearchActive_TextChanged(object sender, EventArgs e)
        {
            LoadActiveLoans();
        }

        protected void ddlMemberFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadActiveLoans();
        }

        protected void ddlActiveStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadActiveLoans();
        }

        protected void txtDueDateFrom_TextChanged(object sender, EventArgs e)
        {
            LoadActiveLoans();
        }

        protected void txtDueDateTo_TextChanged(object sender, EventArgs e)
        {
            LoadActiveLoans();
        }

        protected void gvActiveLoans_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvActiveLoans.PageIndex = e.NewPageIndex;
            LoadActiveLoans();
        }

        protected void gvActiveLoans_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ReturnBook")
            {
                int loanId = Convert.ToInt32(e.CommandArgument);
                ProcessReturnFromView(loanId);
            }
            else if (e.CommandName == "RenewLoan")
            {
                int loanId = Convert.ToInt32(e.CommandArgument);
                ProcessRenewFromView(loanId);
            }
            else if (e.CommandName == "ViewDetails")
            {
                int loanId = Convert.ToInt32(e.CommandArgument);
                Loan loan = GetLoanByID(loanId);
                if (loan != null)
                {
                    ShowNotification("Loan Details", $"Loan ID: {loan.LoanID}, Book: {loan.BookTitle}, Member: {loan.MemberName}", "success");
                }
            }
        }

        protected void gvActiveLoans_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Get the due date from the data item
                DataRowView rowView = (DataRowView)e.Row.DataItem;
                DateTime dueDate = Convert.ToDateTime(rowView["DueDate"]);

                // Calculate days remaining
                int daysRemaining = (dueDate - DateTime.Today).Days;

                // Find the label control and set its text
                Label lblDaysRemaining = (Label)e.Row.FindControl("lblDaysRemaining");
                Label lblLoanStatus = (Label)e.Row.FindControl("lblLoanStatus");

                if (lblDaysRemaining != null)
                {
                    if (daysRemaining < 0)
                    {
                        lblDaysRemaining.Text = Math.Abs(daysRemaining) + " days overdue";
                        lblDaysRemaining.CssClass = "days-remaining negative";
                    }
                    else if (daysRemaining == 0)
                    {
                        lblDaysRemaining.Text = "Due today";
                        lblDaysRemaining.CssClass = "days-remaining zero";
                    }
                    else
                    {
                        lblDaysRemaining.Text = daysRemaining + " days";
                        lblDaysRemaining.CssClass = "days-remaining positive";
                    }
                }

                if (lblLoanStatus != null)
                {
                    if (lblLoanStatus.Text == "Overdue")
                    {
                        lblLoanStatus.CssClass = "status-badge status-overdue";
                    }
                    else
                    {
                        lblLoanStatus.CssClass = "status-badge status-active";
                    }
                }
            }
        }

        protected void rptActiveLoansList_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ReturnBook")
            {
                int loanId = Convert.ToInt32(e.CommandArgument);
                ProcessReturnFromView(loanId);
            }
            else if (e.CommandName == "RenewLoan")
            {
                int loanId = Convert.ToInt32(e.CommandArgument);
                ProcessRenewFromView(loanId);
            }
            else if (e.CommandName == "ViewDetails")
            {
                int loanId = Convert.ToInt32(e.CommandArgument);
                Loan loan = GetLoanByID(loanId);
                if (loan != null)
                {
                    ShowNotification("Loan Details", $"Loan ID: {loan.LoanID}, Book: {loan.BookTitle}, Member: {loan.MemberName}", "success");
                }
            }
        }

        // Helper methods for list view styling
        public string GetLoanCardClass(object dueDate, object status)
        {
            if (dueDate == null) return "";

            DateTime due = Convert.ToDateTime(dueDate);
            string loanStatus = status?.ToString() ?? "";

            if (loanStatus == "Overdue" || due < DateTime.Today)
            {
                return "overdue";
            }
            else if ((due - DateTime.Today).Days <= 3)
            {
                return "due-soon";
            }

            return "";
        }

        public string GetStatusBadgeClass(object status)
        {
            string loanStatus = status?.ToString() ?? "";
            return loanStatus.ToLower() == "overdue" ? "status-overdue" : "status-active";
        }

        public string GetDaysRemainingClass(object dueDate)
        {
            if (dueDate == null) return "positive";

            DateTime due = Convert.ToDateTime(dueDate);
            int daysRemaining = (due - DateTime.Today).Days;

            if (daysRemaining < 0)
            {
                return "negative";
            }
            else if (daysRemaining == 0)
            {
                return "zero";
            }

            return "positive";
        }

        public string GetDaysRemainingText(object dueDate)
        {
            if (dueDate == null) return "Unknown";

            DateTime due = Convert.ToDateTime(dueDate);
            int daysRemaining = (due - DateTime.Today).Days;

            if (daysRemaining < 0)
            {
                return Math.Abs(daysRemaining) + " days overdue";
            }
            else if (daysRemaining == 0)
            {
                return "Due today";
            }
            else
            {
                return daysRemaining + " days remaining";
            }
        }

        #endregion

        #region Tab 4: Loan History Methods

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadLoanHistory();
        }

        protected void txtSearchHistory_TextChanged(object sender, EventArgs e)
        {
            LoadLoanHistory();
        }

        protected void btnFilterHistory_Click(object sender, EventArgs e)
        {
            LoadLoanHistory();
        }

        protected void gvLoanHistory_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvLoanHistory.PageIndex = e.NewPageIndex;
            LoadLoanHistory();
        }

        protected void gvLoanHistory_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetails")
            {
                int loanId = Convert.ToInt32(e.CommandArgument);
                Loan loan = GetLoanByID(loanId);

                if (loan != null)
                {
                    ShowNotification("Loan Details", $"Loan ID: {loan.LoanID}, Book: {loan.BookTitle}, Member: {loan.MemberName}", "success");
                }
            }
        }

        protected void gvLoanHistory_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // Optional: Add any row-specific formatting here
        }

        #endregion

        #region Notification Methods

        protected void btnCloseNotification_Click(object sender, EventArgs e)
        {
            pnlNotification.Visible = false;
        }

        #endregion

        #region Data Loading Methods

        private void LoadMembersDropdown()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT MemberID, FirstName + ' ' + LastName AS FullName, MemberCode FROM Members WHERE Status = 'Active' ORDER BY FullName";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        connection.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            ddlAddMember.DataSource = reader;
                            ddlAddMember.DataTextField = "FullName";
                            ddlAddMember.DataValueField = "MemberID";
                            ddlAddMember.DataBind();
                        }
                    }
                }

                // Add default item
                ddlAddMember.Items.Insert(0, new ListItem("-- Select Member --", "0"));
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load members: " + ex.Message, "error");
            }
        }

        private void LoadBooksDropdown()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT b.BookID, b.Title, b.ISBN 
                                   FROM Books b 
                                   WHERE b.AvailableCopies > 0 AND b.Status = 'Available'
                                   ORDER BY b.Title";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        connection.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            ddlAddBook.DataSource = reader;
                            ddlAddBook.DataTextField = "Title";
                            ddlAddBook.DataValueField = "BookID";
                            ddlAddBook.DataBind();
                        }
                    }
                }

                // Add default item
                ddlAddBook.Items.Insert(0, new ListItem("-- Select Book --", "0"));
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load books: " + ex.Message, "error");
            }
        }

        private void LoadMembersFilterDropdown()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT MemberID, FirstName + ' ' + LastName AS FullName FROM Members WHERE Status = 'Active' ORDER BY FullName";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        connection.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            ddlMemberFilter.DataSource = reader;
                            ddlMemberFilter.DataTextField = "FullName";
                            ddlMemberFilter.DataValueField = "MemberID";
                            ddlMemberFilter.DataBind();
                        }
                    }
                }

                // Add default item
                ddlMemberFilter.Items.Insert(0, new ListItem("All Members", "0"));
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load members filter: " + ex.Message, "error");
            }
        }

        private void LoadActiveLoans()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT l.LoanID, m.FirstName + ' ' + m.LastName AS MemberName, 
                                           b.Title AS BookTitle, bc.Barcode, l.LoanDate, l.DueDate, 
                                           l.LoanStatus, l.TotalFine, l.RenewalCount
                                    FROM Loans l
                                    INNER JOIN Members m ON l.MemberID = m.MemberID
                                    INNER JOIN BookCopies bc ON l.CopyID = bc.CopyID
                                    INNER JOIN Books b ON bc.BookID = b.BookID
                                    WHERE l.LoanStatus IN ('Active', 'Overdue')";

                    // Add filters
                    List<SqlParameter> parameters = new List<SqlParameter>();

                    if (ddlMemberFilter.SelectedValue != "0")
                    {
                        query += " AND l.MemberID = @MemberID";
                        parameters.Add(new SqlParameter("@MemberID", ddlMemberFilter.SelectedValue));
                    }

                    if (ddlActiveStatusFilter.SelectedValue != "All")
                    {
                        query += " AND l.LoanStatus = @LoanStatus";
                        parameters.Add(new SqlParameter("@LoanStatus", ddlActiveStatusFilter.SelectedValue));
                    }

                    if (!string.IsNullOrEmpty(txtDueDateFrom.Text))
                    {
                        query += " AND l.DueDate >= @DueDateFrom";
                        parameters.Add(new SqlParameter("@DueDateFrom", Convert.ToDateTime(txtDueDateFrom.Text)));
                    }

                    if (!string.IsNullOrEmpty(txtDueDateTo.Text))
                    {
                        query += " AND l.DueDate <= @DueDateTo";
                        parameters.Add(new SqlParameter("@DueDateTo", Convert.ToDateTime(txtDueDateTo.Text)));
                    }

                    if (!string.IsNullOrEmpty(txtSearchActive.Text))
                    {
                        query += " AND (m.FirstName LIKE @Search OR m.LastName LIKE @Search OR b.Title LIKE @Search OR bc.Barcode LIKE @Search)";
                        parameters.Add(new SqlParameter("@Search", "%" + txtSearchActive.Text + "%"));
                    }

                    query += " ORDER BY l.DueDate ASC";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddRange(parameters.ToArray());
                        connection.Open();

                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            // Bind to GridView
                            gvActiveLoans.DataSource = dt;
                            gvActiveLoans.DataBind();

                            // Bind to Repeater for list view
                            rptActiveLoansList.DataSource = dt;
                            rptActiveLoansList.DataBind();

                            // Show empty state if no records
                            pnlEmptyActive.Visible = dt.Rows.Count == 0;
                            gvActiveLoans.Visible = dt.Rows.Count > 0;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load active loans: " + ex.Message, "error");
            }
        }

        private void LoadLoanHistory()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT l.LoanID, m.FirstName + ' ' + m.LastName AS MemberName, 
                                           b.Title AS BookTitle, bc.Barcode, l.LoanDate, l.DueDate, 
                                           l.ReturnDate, l.LoanStatus, l.TotalFine
                                    FROM Loans l
                                    INNER JOIN Members m ON l.MemberID = m.MemberID
                                    INNER JOIN BookCopies bc ON l.CopyID = bc.CopyID
                                    INNER JOIN Books b ON bc.BookID = b.BookID
                                    WHERE 1=1";

                    // Add filters
                    List<SqlParameter> parameters = new List<SqlParameter>();

                    if (ddlStatusFilter.SelectedValue != "All")
                    {
                        query += " AND l.LoanStatus = @LoanStatus";
                        parameters.Add(new SqlParameter("@LoanStatus", ddlStatusFilter.SelectedValue));
                    }

                    if (!string.IsNullOrEmpty(txtDateFrom.Text))
                    {
                        query += " AND l.LoanDate >= @DateFrom";
                        parameters.Add(new SqlParameter("@DateFrom", Convert.ToDateTime(txtDateFrom.Text)));
                    }

                    if (!string.IsNullOrEmpty(txtDateTo.Text))
                    {
                        query += " AND l.LoanDate <= @DateTo";
                        parameters.Add(new SqlParameter("@DateTo", Convert.ToDateTime(txtDateTo.Text).AddDays(1).AddSeconds(-1)));
                    }

                    if (!string.IsNullOrEmpty(txtSearchHistory.Text))
                    {
                        query += " AND (m.FirstName LIKE @Search OR m.LastName LIKE @Search OR b.Title LIKE @Search OR bc.Barcode LIKE @Search)";
                        parameters.Add(new SqlParameter("@Search", "%" + txtSearchHistory.Text + "%"));
                    }

                    query += " ORDER BY l.LoanDate DESC";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddRange(parameters.ToArray());
                        connection.Open();

                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            gvLoanHistory.DataSource = dt;
                            gvLoanHistory.DataBind();

                            // Show empty state if no records
                            pnlEmptyHistory.Visible = dt.Rows.Count == 0;
                            gvLoanHistory.Visible = dt.Rows.Count > 0;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load loan history: " + ex.Message, "error");
            }
        }

        private void LoadStatistics()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    // Total active loans
                    using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Loans WHERE LoanStatus IN ('Active', 'Overdue')", connection))
                    {
                        lblTotalActiveLoans.Text = cmd.ExecuteScalar().ToString();
                    }

                    // Overdue loans
                    using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Loans WHERE LoanStatus = 'Overdue'", connection))
                    {
                        lblOverdueLoans.Text = cmd.ExecuteScalar().ToString();
                    }

                    // Due today
                    using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Loans WHERE DueDate = CAST(GETDATE() AS DATE) AND LoanStatus IN ('Active', 'Overdue')", connection))
                    {
                        lblDueToday.Text = cmd.ExecuteScalar().ToString();
                    }

                    // Total fines
                    using (SqlCommand cmd = new SqlCommand("SELECT ISNULL(SUM(TotalFine - PaidAmount), 0) FROM Loans WHERE LoanStatus IN ('Active', 'Overdue') AND TotalFine > PaidAmount", connection))
                    {
                        decimal totalFines = Convert.ToDecimal(cmd.ExecuteScalar());
                        lblTotalFines.Text = totalFines.ToString("C");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load statistics: " + ex.Message, "error");
            }
        }

        #endregion

        #region Business Logic Methods

        private void SearchMembers(string searchTerm)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT MemberID, FirstName + ' ' + LastName AS FullName, MemberCode 
                                   FROM Members 
                                   WHERE Status = 'Active' AND 
                                   (FirstName LIKE @SearchTerm OR 
                                    LastName LIKE @SearchTerm OR 
                                    MemberCode LIKE @SearchTerm OR 
                                    (FirstName + ' ' + LastName) LIKE @SearchTerm)
                                   ORDER BY FullName";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");
                        connection.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            ddlAddMember.Items.Clear();
                            ddlAddMember.Items.Add(new ListItem("-- Select Member --", "0"));

                            while (reader.Read())
                            {
                                string fullName = reader["FullName"].ToString();
                                string memberCode = reader["MemberCode"].ToString();
                                string displayText = $"{fullName} ({memberCode})";

                                ddlAddMember.Items.Add(new ListItem(displayText, reader["MemberID"].ToString()));
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to search members: " + ex.Message, "error");
            }
        }

        private void SearchBooks(string searchTerm)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT b.BookID, b.Title, b.ISBN 
                                   FROM Books b
                                   WHERE b.AvailableCopies > 0 AND b.Status = 'Available' AND 
                                   (b.Title LIKE @SearchTerm OR 
                                    b.ISBN LIKE @SearchTerm)
                                   ORDER BY b.Title";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");
                        connection.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            ddlAddBook.Items.Clear();
                            ddlAddBook.Items.Add(new ListItem("-- Select Book --", "0"));

                            while (reader.Read())
                            {
                                string title = reader["Title"].ToString();
                                string isbn = reader["ISBN"]?.ToString() ?? "";
                                string displayText = !string.IsNullOrEmpty(isbn) ? $"{title} (ISBN: {isbn})" : title;

                                ddlAddBook.Items.Add(new ListItem(displayText, reader["BookID"].ToString()));
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to search books: " + ex.Message, "error");
            }
        }

        private void LoadBookCopiesDropdown(int bookId)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT CopyID, Barcode FROM BookCopies WHERE BookID = @BookID AND CurrentStatus = 'Available' ORDER BY Barcode";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookId);
                        connection.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            ddlAddBookCopy.Items.Clear();
                            ddlAddBookCopy.Items.Add(new ListItem("-- Select Copy --", "0"));

                            while (reader.Read())
                            {
                                ddlAddBookCopy.Items.Add(new ListItem(reader["Barcode"].ToString(), reader["CopyID"].ToString()));
                            }
                        }
                    }
                }

                bookCopyRow.Visible = true;
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load book copies: " + ex.Message, "error");
            }
        }

        private bool ValidateAddLoan()
        {
            if (ddlAddMember.SelectedValue == "0" || string.IsNullOrEmpty(ddlAddMember.SelectedValue))
            {
                ShowNotification("Error", "Please select a member", "error");
                return false;
            }

            if (ddlAddBook.SelectedValue == "0" || string.IsNullOrEmpty(ddlAddBook.SelectedValue))
            {
                ShowNotification("Error", "Please select a book", "error");
                return false;
            }

            if (ddlAddBookCopy.Items.Count == 0 || ddlAddBookCopy.SelectedValue == "0")
            {
                ShowNotification("Error", "Please select a book copy", "error");
                return false;
            }

            if (string.IsNullOrEmpty(txtAddDueDate.Text))
            {
                ShowNotification("Error", "Please enter a due date", "error");
                return false;
            }

            DateTime dueDate;
            if (!DateTime.TryParse(txtAddDueDate.Text, out dueDate))
            {
                ShowNotification("Error", "Please enter a valid due date", "error");
                return false;
            }

            if (dueDate <= DateTime.Now)
            {
                ShowNotification("Error", "Due date must be in future", "error");
                return false;
            }

            // Check if member has reached maximum books limit
            int memberId = Convert.ToInt32(ddlAddMember.SelectedValue);
            int activeLoans = GetActiveLoansCount(memberId);
            Member member = GetMemberByID(memberId);

            if (member != null && activeLoans >= member.MaxBooksAllowed)
            {
                ShowNotification("Error", $"Member has reached maximum allowed loans ({member.MaxBooksAllowed})", "error");
                return false;
            }

            return true;
        }

        private void DisplayAddMemberInfo(Member member)
        {
            lblAddMemberName.Text = member.FirstName + " " + member.LastName;
            lblAddMemberEmail.Text = member.Email;
            lblAddMembershipType.Text = member.MembershipType;
            lblAddActiveLoans.Text = GetActiveLoansCount(member.MemberID).ToString();

            pnlAddMemberInfo.Visible = true;
        }

        private void DisplayAddBookInfo(Book book)
        {
            lblAddBookTitle.Text = book.Title;
            lblAddBookAuthor.Text = GetBookAuthors(book.BookID);
            lblAddBookISBN.Text = book.ISBN ?? "N/A";
            lblAddAvailableCopies.Text = GetAvailableCopiesCount(book.BookID).ToString();

            pnlAddBookInfo.Visible = true;
        }

        private void DisplayReturnInfo(Loan loan, BookCopy bookCopy)
        {
            lblReturnTitle.Text = loan.BookTitle;
            lblReturnMember.Text = loan.MemberName;
            lblLoanDate.Text = loan.LoanDate.ToString("dd/MM/yyyy");
            lblDueDate.Text = loan.DueDate.ToString("dd/MM/yyyy");

            DateTime now = DateTime.Now;
            int daysOverdue = now > loan.DueDate ? (now - loan.DueDate).Days : 0;
            lblDaysOverdue.Text = daysOverdue.ToString();

            if (daysOverdue > 0)
            {
                decimal fineAmount = daysOverdue * 1.0m; // $1 per day
                lblFineAmount.Text = fineAmount.ToString("C");
                lblFineReason.Text = $"Book returned {daysOverdue} days late";
                pnlFineInfo.Visible = true;
            }
            else
            {
                pnlFineInfo.Visible = false;
            }

            pnlReturnInfo.Visible = true;
        }

        private void ClearAddLoanForm()
        {
            ddlAddMember.SelectedIndex = 0;
            ddlAddBook.SelectedIndex = 0;
            ddlAddBookCopy.Items.Clear();
            txtAddMemberSearch.Text = "";
            txtAddBookSearch.Text = "";
            txtAddDueDate.Text = DateTime.Now.AddDays(14).ToString("yyyy-MM-dd");
            txtAddNotes.Text = "";
            pnlAddMemberInfo.Visible = false;
            pnlAddBookInfo.Visible = false;
            bookCopyRow.Visible = false;
            pnlAddLoanSummary.Visible = false;
            btnProcessAddLoan.Visible = false;

            // Reload initial dropdown data
            LoadMembersDropdown();
            LoadBooksDropdown();
        }

        private void ClearReturnForm()
        {
            txtReturnBarcode.Text = "";
            pnlReturnInfo.Visible = false;
            pnlFineInfo.Visible = false;
        }

        private int CreateLoan(int memberId, int copyId, DateTime dueDate, string notes)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();

                // Create loan record
                string loanQuery = @"INSERT INTO Loans (MemberID, CopyID, LoanDate, DueDate, ReturnDate, 
                          ActualReturnDate, RenewalCount, LoanStatus, LateDays, TotalFine, 
                          PaidAmount, Notes, CreatedBy, CreatedDate, UpdatedDate) 
                          VALUES (@MemberID, @CopyID, @LoanDate, @DueDate, @ReturnDate, 
                          @ActualReturnDate, @RenewalCount, @LoanStatus, @LateDays, @TotalFine, 
                          @PaidAmount, @Notes, @CreatedBy, @CreatedDate, @UpdatedDate);
                          SELECT SCOPE_IDENTITY();";

                using (SqlCommand cmd = new SqlCommand(loanQuery, connection))
                {
                    cmd.Parameters.AddWithValue("@MemberID", memberId);
                    cmd.Parameters.AddWithValue("@CopyID", copyId);
                    cmd.Parameters.AddWithValue("@LoanDate", DateTime.Now);
                    cmd.Parameters.AddWithValue("@DueDate", dueDate);
                    cmd.Parameters.AddWithValue("@ReturnDate", DBNull.Value);
                    cmd.Parameters.AddWithValue("@ActualReturnDate", DBNull.Value);
                    cmd.Parameters.AddWithValue("@RenewalCount", 0);
                    cmd.Parameters.AddWithValue("@LoanStatus", "Active");
                    cmd.Parameters.AddWithValue("@LateDays", 0);
                    cmd.Parameters.AddWithValue("@TotalFine", 0);
                    cmd.Parameters.AddWithValue("@PaidAmount", 0);
                    cmd.Parameters.AddWithValue("@Notes", notes ?? "");
                    cmd.Parameters.AddWithValue("@CreatedBy", 1); // Assuming staff ID 1 for now
                    cmd.Parameters.AddWithValue("@CreatedDate", DateTime.Now);
                    cmd.Parameters.AddWithValue("@UpdatedDate", DateTime.Now);

                    int loanId = Convert.ToInt32(cmd.ExecuteScalar());

                    // Update book copy status
                    string updateCopyQuery = "UPDATE BookCopies SET CurrentStatus = 'Checked Out', UpdatedDate = @UpdatedDate WHERE CopyID = @CopyID";
                    using (SqlCommand updateCmd = new SqlCommand(updateCopyQuery, connection))
                    {
                        updateCmd.Parameters.AddWithValue("@CopyID", copyId);
                        updateCmd.Parameters.AddWithValue("@UpdatedDate", DateTime.Now);
                        updateCmd.ExecuteNonQuery();
                    }

                    // Get book ID for updating available copies
                    BookCopy bookCopy = GetBookCopyByID(copyId);

                    // Update available copies in Books table
                    string updateBookQuery = "UPDATE Books SET AvailableCopies = AvailableCopies - 1 WHERE BookID = @BookID";
                    using (SqlCommand updateBookCmd = new SqlCommand(updateBookQuery, connection))
                    {
                        updateBookCmd.Parameters.AddWithValue("@BookID", bookCopy.BookID);
                        updateBookCmd.ExecuteNonQuery();
                    }

                    // Create audit log
                    CreateAuditLog(connection, "Loans", loanId, "INSERT", "",
                                 $"Loan created for member {memberId}",
                                 Environment.MachineName, Request.UserAgent);

                    return loanId;
                }
            }
        }

        private void ProcessReturn(Loan loan)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();

                DateTime returnDate = DateTime.Now;
                int daysOverdue = 0;
                decimal fineAmount = 0;

                if (returnDate > loan.DueDate)
                {
                    daysOverdue = (returnDate - loan.DueDate).Days;
                    // Calculate fine (example: $1 per day)
                    fineAmount = daysOverdue * 1.0m;
                }

                // Update loan record
                string updateLoanQuery = @"UPDATE Loans SET ReturnDate = @ReturnDate, ActualReturnDate = @ActualReturnDate, 
                             LoanStatus = @LoanStatus, LateDays = @LateDays, TotalFine = @TotalFine, 
                             UpdatedDate = @UpdatedDate WHERE LoanID = @LoanID";

                using (SqlCommand cmd = new SqlCommand(updateLoanQuery, connection))
                {
                    cmd.Parameters.AddWithValue("@LoanID", loan.LoanID);
                    cmd.Parameters.AddWithValue("@ReturnDate", returnDate);
                    cmd.Parameters.AddWithValue("@ActualReturnDate", returnDate);
                    cmd.Parameters.AddWithValue("@LoanStatus", "Returned");
                    cmd.Parameters.AddWithValue("@LateDays", daysOverdue);
                    cmd.Parameters.AddWithValue("@TotalFine", fineAmount);
                    cmd.Parameters.AddWithValue("@UpdatedDate", DateTime.Now);
                    cmd.ExecuteNonQuery();
                }

                // Update book copy status
                BookCopy bookCopy = GetBookCopyByID(loan.CopyID);
                string updateCopyQuery = "UPDATE BookCopies SET CurrentStatus = 'Available', UpdatedDate = @UpdatedDate WHERE CopyID = @CopyID";
                using (SqlCommand updateCmd = new SqlCommand(updateCopyQuery, connection))
                {
                    updateCmd.Parameters.AddWithValue("@CopyID", loan.CopyID);
                    updateCmd.Parameters.AddWithValue("@UpdatedDate", DateTime.Now);
                    updateCmd.ExecuteNonQuery();
                }

                // Update available copies in Books table
                string updateBookQuery = "UPDATE Books SET AvailableCopies = AvailableCopies + 1 WHERE BookID = @BookID";
                using (SqlCommand updateBookCmd = new SqlCommand(updateBookQuery, connection))
                {
                    updateBookCmd.Parameters.AddWithValue("@BookID", bookCopy.BookID);
                    updateBookCmd.ExecuteNonQuery();
                }

                // Create fine if applicable - FIXED VERSION
                // Create fine if applicable - IMPROVED VERSION
                if (fineAmount > 0)
                {
                    string fineQuery = @"INSERT INTO Fines (LoanID, MemberID, FineAmount, PaidAmount, FineDate, DueDate, 
                      PaymentDate, FineType, FineStatus, Description, CreatedDate, UpdatedDate) 
                      VALUES (@LoanID, @MemberID, @FineAmount, @PaidAmount, @FineDate, @DueDate, 
                      @PaymentDate, @FineType, @FineStatus, @Description, @CreatedDate, @UpdatedDate)";

                    using (SqlCommand fineCmd = new SqlCommand(fineQuery, connection))
                    {
                        fineCmd.Parameters.AddWithValue("@LoanID", loan.LoanID);
                        fineCmd.Parameters.AddWithValue("@MemberID", loan.MemberID);
                        fineCmd.Parameters.AddWithValue("@FineAmount", fineAmount);
                        fineCmd.Parameters.AddWithValue("@PaidAmount", 0);
                        fineCmd.Parameters.AddWithValue("@FineDate", DateTime.Now);
                        fineCmd.Parameters.AddWithValue("@DueDate", DateTime.Now.AddDays(30));

                        // For unpaid fines, PaymentDate should be NULL
                        fineCmd.Parameters.AddWithValue("@PaymentDate", DBNull.Value);

                        fineCmd.Parameters.AddWithValue("@FineType", "Late Return");
                        fineCmd.Parameters.AddWithValue("@FineStatus", "Unpaid");
                        fineCmd.Parameters.AddWithValue("@Description", $"Late return fine for {daysOverdue} days");
                        fineCmd.Parameters.AddWithValue("@CreatedDate", DateTime.Now);
                        fineCmd.Parameters.AddWithValue("@UpdatedDate", DateTime.Now);
                        fineCmd.ExecuteNonQuery();
                    }
                }
                // Create audit log
                CreateAuditLog(connection, "Loans", loan.LoanID, "UPDATE", "",
                             $"Book returned with {(fineAmount > 0 ? $"fine of ${fineAmount}" : "no fine")}",
                             Environment.MachineName, Request.UserAgent);
            }
        }
        private void ProcessReturnFromView(int loanId)
        {
            try
            {
                Loan loan = GetLoanByID(loanId);
                if (loan == null)
                {
                    ShowNotification("Error", "Loan not found", "error");
                    return;
                }

                ProcessReturn(loan);
                ShowNotification("Success", "Book returned successfully", "success");
                LoadActiveLoans();
                LoadStatistics();
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while processing return: " + ex.Message, "error");
            }
        }

        private void RenewLoan(Loan loan)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();

                DateTime newDueDate = loan.DueDate.AddDays(14); // Extend by 14 days

                // Update loan record
                string updateLoanQuery = @"UPDATE Loans SET DueDate = @DueDate, RenewalCount = @RenewalCount, 
                                         UpdatedDate = @UpdatedDate WHERE LoanID = @LoanID";

                using (SqlCommand cmd = new SqlCommand(updateLoanQuery, connection))
                {
                    cmd.Parameters.AddWithValue("@LoanID", loan.LoanID);
                    cmd.Parameters.AddWithValue("@DueDate", newDueDate);
                    cmd.Parameters.AddWithValue("@RenewalCount", loan.RenewalCount + 1);
                    cmd.Parameters.AddWithValue("@UpdatedDate", DateTime.Now);
                    cmd.ExecuteNonQuery();
                }

                // Create audit log
                CreateAuditLog(connection, "Loans", loan.LoanID, "UPDATE", "",
                             $"Loan renewed until {newDueDate:dd/MM/yyyy}",
                             Environment.MachineName, Request.UserAgent);
            }
        }

        private void ProcessRenewFromView(int loanId)
        {
            try
            {
                Loan loan = GetLoanByID(loanId);
                if (loan == null)
                {
                    ShowNotification("Error", "Loan not found", "error");
                    return;
                }

                if (loan.RenewalCount >= 2) // Allow a maximum of 2 renewals
                {
                    ShowNotification("Error", "Maximum renewal limit reached", "error");
                    return;
                }

                RenewLoan(loan);
                ShowNotification("Success", $"Loan renewed successfully until {DateTime.Now.AddDays(14):dd/MM/yyyy}", "success");
                LoadActiveLoans();
                LoadStatistics();
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while renewing loan: " + ex.Message, "error");
            }
        }

        #endregion

        #region Data Access Methods

        private Member GetMemberByID(int memberID)
        {
            Member member = null;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Members WHERE MemberID = @MemberID AND Status = 'Active'";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", memberID);
                        connection.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                member = new Member
                                {
                                    MemberID = Convert.ToInt32(reader["MemberID"]),
                                    MemberCode = reader["MemberCode"]?.ToString() ?? "",
                                    FirstName = reader["FirstName"]?.ToString() ?? "",
                                    LastName = reader["LastName"]?.ToString() ?? "",
                                    Email = reader["Email"]?.ToString() ?? "",
                                    MembershipType = reader["MembershipType"]?.ToString() ?? "",
                                    MaxBooksAllowed = reader["MaxBooksAllowed"] != DBNull.Value ?
                                                    Convert.ToInt32(reader["MaxBooksAllowed"]) : 5
                                };
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in GetMemberByID: " + ex.Message);
            }

            return member;
        }

        private BookCopy GetBookCopyByBarcode(string barcode)
        {
            BookCopy bookCopy = null;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM BookCopies WHERE Barcode = @Barcode";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@Barcode", barcode);
                        connection.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                bookCopy = new BookCopy
                                {
                                    CopyID = Convert.ToInt32(reader["CopyID"]),
                                    BookID = Convert.ToInt32(reader["BookID"]),
                                    Barcode = reader["Barcode"]?.ToString() ?? "",
                                    CurrentStatus = reader["CurrentStatus"]?.ToString() ?? ""
                                };
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in GetBookCopyByBarcode: " + ex.Message);
            }

            return bookCopy;
        }

        private BookCopy GetBookCopyByID(int copyID)
        {
            BookCopy bookCopy = null;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM BookCopies WHERE CopyID = @CopyID";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@CopyID", copyID);
                        connection.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                bookCopy = new BookCopy
                                {
                                    CopyID = Convert.ToInt32(reader["CopyID"]),
                                    BookID = Convert.ToInt32(reader["BookID"]),
                                    Barcode = reader["Barcode"]?.ToString() ?? "",
                                    CurrentStatus = reader["CurrentStatus"]?.ToString() ?? ""
                                };
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in GetBookCopyByID: " + ex.Message);
            }

            return bookCopy;
        }

        private Book GetBookByID(int bookID)
        {
            Book book = null;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Books WHERE BookID = @BookID";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookID);
                        connection.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                book = new Book
                                {
                                    BookID = Convert.ToInt32(reader["BookID"]),
                                    Title = reader["Title"]?.ToString() ?? "",
                                    ISBN = reader["ISBN"]?.ToString()
                                };
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in GetBookByID: " + ex.Message);
            }

            return book;
        }

        private string GetBookAuthors(int bookID)
        {
            string authors = "";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT a.FirstName, a.LastName FROM Authors a 
                                    INNER JOIN BookAuthors ba ON a.AuthorID = ba.AuthorID 
                                    WHERE ba.BookID = @BookID";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookID);
                        connection.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                if (!string.IsNullOrEmpty(authors))
                                    authors += ", ";
                                authors += reader["FirstName"]?.ToString() + " " + reader["LastName"]?.ToString();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in GetBookAuthors: " + ex.Message);
            }

            return string.IsNullOrEmpty(authors) ? "Unknown Author" : authors;
        }

        private Loan GetActiveLoanByCopyID(int copyID)
        {
            Loan loan = null;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT l.*, m.FirstName, m.LastName, b.Title FROM Loans l
                                    INNER JOIN Members m ON l.MemberID = m.MemberID
                                    INNER JOIN BookCopies bc ON l.CopyID = bc.CopyID
                                    INNER JOIN Books b ON bc.BookID = b.BookID
                                    WHERE l.CopyID = @CopyID AND l.LoanStatus IN ('Active', 'Overdue')";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@CopyID", copyID);
                        connection.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                loan = new Loan
                                {
                                    LoanID = Convert.ToInt32(reader["LoanID"]),
                                    MemberID = Convert.ToInt32(reader["MemberID"]),
                                    CopyID = Convert.ToInt32(reader["CopyID"]),
                                    LoanDate = Convert.ToDateTime(reader["LoanDate"]),
                                    DueDate = Convert.ToDateTime(reader["DueDate"]),
                                    ReturnDate = reader["ReturnDate"] != DBNull.Value ? Convert.ToDateTime(reader["ReturnDate"]) : (DateTime?)null,
                                    RenewalCount = Convert.ToInt32(reader["RenewalCount"]),
                                    LoanStatus = reader["LoanStatus"]?.ToString() ?? "",
                                    MemberName = reader["FirstName"]?.ToString() + " " + reader["LastName"]?.ToString(),
                                    BookTitle = reader["Title"]?.ToString() ?? ""
                                };
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in GetActiveLoanByCopyID: " + ex.Message);
            }

            return loan;
        }

        private Loan GetLoanByID(int loanID)
        {
            Loan loan = null;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT l.*, m.FirstName, m.LastName, b.Title FROM Loans l
                                    INNER JOIN Members m ON l.MemberID = m.MemberID
                                    INNER JOIN BookCopies bc ON l.CopyID = bc.CopyID
                                    INNER JOIN Books b ON bc.BookID = b.BookID
                                    WHERE l.LoanID = @LoanID";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@LoanID", loanID);
                        connection.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                loan = new Loan
                                {
                                    LoanID = Convert.ToInt32(reader["LoanID"]),
                                    MemberID = Convert.ToInt32(reader["MemberID"]),
                                    CopyID = Convert.ToInt32(reader["CopyID"]),
                                    LoanDate = Convert.ToDateTime(reader["LoanDate"]),
                                    DueDate = Convert.ToDateTime(reader["DueDate"]),
                                    ReturnDate = reader["ReturnDate"] != DBNull.Value ? Convert.ToDateTime(reader["ReturnDate"]) : (DateTime?)null,
                                    RenewalCount = Convert.ToInt32(reader["RenewalCount"]),
                                    LoanStatus = reader["LoanStatus"]?.ToString() ?? "",
                                    MemberName = reader["FirstName"]?.ToString() + " " + reader["LastName"]?.ToString(),
                                    BookTitle = reader["Title"]?.ToString() ?? ""
                                };
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in GetLoanByID: " + ex.Message);
            }

            return loan;
        }

        private int GetActiveLoansCount(int memberID)
        {
            int count = 0;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT COUNT(*) FROM Loans WHERE MemberID = @MemberID AND LoanStatus IN ('Active', 'Overdue')";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", memberID);
                        connection.Open();
                        count = (int)cmd.ExecuteScalar();
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in GetActiveLoansCount: " + ex.Message);
            }

            return count;
        }

        private int GetAvailableCopiesCount(int bookID)
        {
            int count = 0;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT COUNT(*) FROM BookCopies 
                                    WHERE BookID = @BookID AND CurrentStatus = 'Available'";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookID);
                        connection.Open();
                        count = (int)cmd.ExecuteScalar();
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in GetAvailableCopiesCount: " + ex.Message);
            }

            return count;
        }

        private void CreateAuditLog(SqlConnection connection, string tableName, int recordID, string action, string oldValue, string newValue, string machineName, string userAgent)
        {
            try
            {
                string query = @"INSERT INTO AuditLog (TableName, RecordID, Action, OldValues, NewValues, 
                                ChangedBy, IPAddress, UserAgent) 
                                VALUES (@TableName, @RecordID, @Action, @OldValues, @NewValues, 
                                @ChangedBy, @IPAddress, @UserAgent)";

                using (SqlCommand cmd = new SqlCommand(query, connection))
                {
                    cmd.Parameters.AddWithValue("@TableName", tableName);
                    cmd.Parameters.AddWithValue("@RecordID", recordID);
                    cmd.Parameters.AddWithValue("@Action", action);
                    cmd.Parameters.AddWithValue("@OldValues", oldValue ?? "");
                    cmd.Parameters.AddWithValue("@NewValues", newValue ?? "");
                    cmd.Parameters.AddWithValue("@ChangedBy", "System"); // You can change this to actual user
                    cmd.Parameters.AddWithValue("@IPAddress", GetClientIPAddress());
                    cmd.Parameters.AddWithValue("@UserAgent", userAgent ?? "");
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error creating audit log: " + ex.Message);
            }
        }

        private string GetClientIPAddress()
        {
            string ipAddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];

            if (string.IsNullOrEmpty(ipAddress))
            {
                ipAddress = Request.ServerVariables["REMOTE_ADDR"];
            }

            return ipAddress ?? "Unknown";
        }

        private void ShowNotification(string title, string message, string type)
        {
            pnlNotification.Visible = true;
            notificationTitle.InnerText = title;
            notificationMessage.InnerText = message;

            // Set icon and CSS class based on notification type
            switch (type.ToLower())
            {
                case "success":
                    notificationIcon.Attributes["class"] = "fas fa-check-circle";
                    pnlNotification.CssClass = "notification success";
                    break;
                case "error":
                    notificationIcon.Attributes["class"] = "fas fa-exclamation-circle";
                    pnlNotification.CssClass = "notification error";
                    break;
                case "warning":
                    notificationIcon.Attributes["class"] = "fas fa-exclamation-triangle";
                    pnlNotification.CssClass = "notification warning";
                    break;
                default:
                    notificationIcon.Attributes["class"] = "fas fa-info-circle";
                    pnlNotification.CssClass = "notification";
                    break;
            }
        }

        #endregion
    }

    #region Helper Classes

    public class Member
    {
        public int MemberID { get; set; }
        public string MemberCode { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string Email { get; set; }
        public string MembershipType { get; set; }
        public int MaxBooksAllowed { get; set; }
    }

    public class Book
    {
        public int BookID { get; set; }
        public string Title { get; set; }
        public string ISBN { get; set; }
    }

    public class BookCopy
    {
        public int CopyID { get; set; }
        public int BookID { get; set; }
        public string Barcode { get; set; }
        public string CurrentStatus { get; set; }
    }

    public class Loan
    {
        public int LoanID { get; set; }
        public int MemberID { get; set; }
        public int CopyID { get; set; }
        public DateTime LoanDate { get; set; }
        public DateTime DueDate { get; set; }
        public DateTime? ReturnDate { get; set; }
        public int RenewalCount { get; set; }
        public string LoanStatus { get; set; }
        public string MemberName { get; set; }
        public string BookTitle { get; set; }
    }

    public class LoanBook
    {
        public int CopyID { get; set; }
        public int BookID { get; set; }
        public string Title { get; set; }
        public string Barcode { get; set; }
        public DateTime DueDate { get; set; }
        public string Notes { get; set; }
    }

    #endregion
}
