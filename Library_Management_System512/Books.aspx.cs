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
    public partial class Books : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Load dropdown data first
                LoadCategories();
                LoadPublishers();
                LoadAuthors();

                // Load books list
                LoadBooks();

                // Load statistics
                LoadStatistics();
            }
        }

        #region Dropdown Loading Methods
        private void LoadCategories()
        {
            try
            {
                string connectionString = GetConnectionString();
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName", con))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            // Add a "Select Category" option at the beginning
                            if (dt.Rows.Count > 0)
                            {
                                DataRow dr = dt.NewRow();
                                dr["CategoryID"] = 0;
                                dr["CategoryName"] = "Select Category";
                                dt.Rows.InsertAt(dr, 0);
                            }

                            ddlCategory.DataSource = dt;
                            ddlCategory.DataTextField = "CategoryName";
                            ddlCategory.DataValueField = "CategoryID";
                            ddlCategory.DataBind();

                            // For filter dropdown
                            DataTable dtFilter = dt.Copy();
                            if (dtFilter.Rows.Count > 0 && dtFilter.Rows[0]["CategoryID"].ToString() == "0")
                            {
                                dtFilter.Rows.RemoveAt(0);
                            }
                            ddlCategoryFilter.DataSource = dtFilter;
                            ddlCategoryFilter.DataTextField = "CategoryName";
                            ddlCategoryFilter.DataValueField = "CategoryID";
                            ddlCategoryFilter.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError($"Error loading categories: {ex.Message}");
            }
        }

        private void LoadPublishers()
        {
            try
            {
                string connectionString = GetConnectionString();
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT PublisherID, PublisherName FROM Publishers ORDER BY PublisherName", con))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                DataRow dr = dt.NewRow();
                                dr["PublisherID"] = 0;
                                dr["PublisherName"] = "Select Publisher";
                                dt.Rows.InsertAt(dr, 0);
                            }

                            ddlPublisher.DataSource = dt;
                            ddlPublisher.DataTextField = "PublisherName";
                            ddlPublisher.DataValueField = "PublisherID";
                            ddlPublisher.DataBind();

                            DataTable dtFilter = dt.Copy();
                            if (dtFilter.Rows.Count > 0 && dtFilter.Rows[0]["PublisherID"].ToString() == "0")
                            {
                                dtFilter.Rows.RemoveAt(0);
                            }
                            ddlPublisherFilter.DataSource = dtFilter;
                            ddlPublisherFilter.DataTextField = "PublisherName";
                            ddlPublisherFilter.DataValueField = "PublisherID";
                            ddlPublisherFilter.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError($"Error loading publishers: {ex.Message}");
            }
        }

        private void LoadAuthors()
        {
            try
            {
                string connectionString = GetConnectionString();
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT AuthorID, FirstName + ' ' + LastName AS AuthorName FROM Authors ORDER BY LastName, FirstName", con))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            ddlAuthors.DataSource = dt;
                            ddlAuthors.DataTextField = "AuthorName";
                            ddlAuthors.DataValueField = "AuthorID";
                            ddlAuthors.DataBind();

                            ddlPrimaryAuthor.DataSource = dt;
                            ddlPrimaryAuthor.DataTextField = "AuthorName";
                            ddlPrimaryAuthor.DataValueField = "AuthorID";
                            ddlPrimaryAuthor.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError($"Error loading authors: {ex.Message}");
            }
        }
        #endregion

        #region Core Data Loading Methods
        private void LoadBooks()
        {
            try
            {
                pnlAlert.Visible = false; // Hide previous messages

                string connectionString = GetConnectionString();
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Query to get book information with copy counts
                    // Fixed to handle NULL BookID values in BookCopies table
                    string query = @"
                        SELECT 
                            b.BookID, b.ISBN, b.Title, b.Edition, b.PublicationYear, b.Language, 
                            b.Description, b.NumberOfPages, b.Price, b.ShelfLocation, b.IsReferenceOnly, b.Status,
                            p.PublisherName, 
                            c.CategoryName,
                            -- Use subqueries to get copy counts, filtering out NULL BookID values
                            ISNULL((SELECT COUNT(*) FROM BookCopies WHERE BookID = b.BookID AND BookID IS NOT NULL), 0) AS TotalCopies,
                            ISNULL((SELECT COUNT(*) FROM BookCopies WHERE BookID = b.BookID AND CurrentStatus = 'Available' AND BookID IS NOT NULL), 0) AS AvailableCopies,
                            ISNULL((SELECT COUNT(*) FROM BookCopies WHERE BookID = b.BookID AND CurrentStatus = 'Checked Out' AND BookID IS NOT NULL), 0) AS CheckedOutCopies
                        FROM 
                            Books b 
                            LEFT JOIN Publishers p ON b.PublisherID = p.PublisherID 
                            LEFT JOIN Categories c ON b.CategoryID = c.CategoryID
                        WHERE 1=1";

                    // Add filters
                    if (!string.IsNullOrEmpty(txtSearch.Text))
                    {
                        query += " AND (b.Title LIKE @Search OR b.ISBN LIKE @Search OR b.Description LIKE @Search)";
                    }
                    if (!string.IsNullOrEmpty(ddlCategoryFilter.SelectedValue) && ddlCategoryFilter.SelectedValue != "0")
                    {
                        query += " AND b.CategoryID = @CategoryID";
                    }
                    if (!string.IsNullOrEmpty(ddlPublisherFilter.SelectedValue) && ddlPublisherFilter.SelectedValue != "0")
                    {
                        query += " AND b.PublisherID = @PublisherID";
                    }
                    if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
                    {
                        query += " AND b.Status = @Status";
                    }
                    if (!string.IsNullOrEmpty(ddlLanguageFilter.SelectedValue))
                    {
                        query += " AND b.Language = @Language";
                    }
                    if (!string.IsNullOrEmpty(txtYearFrom.Text))
                    {
                        query += " AND b.PublicationYear >= @YearFrom";
                    }
                    if (!string.IsNullOrEmpty(txtYearTo.Text))
                    {
                        query += " AND b.PublicationYear <= @YearTo";
                    }

                    query += " ORDER BY b.Title";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        // Add parameters
                        if (!string.IsNullOrEmpty(txtSearch.Text))
                        {
                            cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text + "%");
                        }
                        if (!string.IsNullOrEmpty(ddlCategoryFilter.SelectedValue) && ddlCategoryFilter.SelectedValue != "0")
                        {
                            cmd.Parameters.AddWithValue("@CategoryID", ddlCategoryFilter.SelectedValue);
                        }
                        if (!string.IsNullOrEmpty(ddlPublisherFilter.SelectedValue) && ddlPublisherFilter.SelectedValue != "0")
                        {
                            cmd.Parameters.AddWithValue("@PublisherID", ddlPublisherFilter.SelectedValue);
                        }
                        if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@Status", ddlStatusFilter.SelectedValue);
                        }
                        if (!string.IsNullOrEmpty(ddlLanguageFilter.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@Language", ddlLanguageFilter.SelectedValue);
                        }
                        if (!string.IsNullOrEmpty(txtYearFrom.Text))
                        {
                            cmd.Parameters.AddWithValue("@YearFrom", Convert.ToInt32(txtYearFrom.Text));
                        }
                        if (!string.IsNullOrEmpty(txtYearTo.Text))
                        {
                            cmd.Parameters.AddWithValue("@YearTo", Convert.ToInt32(txtYearTo.Text));
                        }

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                rptBooks.DataSource = dt;
                                rptBooks.DataBind();
                                pnlEmpty.Visible = false;
                            }
                            else
                            {
                                rptBooks.DataSource = null;
                                rptBooks.DataBind();
                                pnlEmpty.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError($"Error loading books: {ex.Message}");
            }
        }

        private void LoadStatistics()
        {
            try
            {
                string connectionString = GetConnectionString();
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Statistics are also based on BookCopies
                    using (SqlCommand cmd = new SqlCommand(@"
                        SELECT 
                            COUNT(DISTINCT b.BookID) AS TotalBooks,
                            ISNULL(SUM(CASE WHEN bc.CurrentStatus = 'Available' THEN 1 ELSE 0 END), 0) AS AvailableBooks,
                            ISNULL(SUM(CASE WHEN bc.CurrentStatus = 'Checked Out' THEN 1 ELSE 0 END), 0) AS CheckedOutBooks,
                            ISNULL(COUNT(bc.CopyID), 0) AS TotalCopies
                        FROM Books b
                        LEFT JOIN BookCopies bc ON b.BookID = bc.BookID AND bc.BookID IS NOT NULL", con))
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblTotalBooks.Text = reader["TotalBooks"].ToString();
                                lblAvailableBooks.Text = reader["AvailableBooks"].ToString();
                                lblCheckedOutBooks.Text = reader["CheckedOutBooks"].ToString();
                                lblTotalCopies.Text = reader["TotalCopies"].ToString();
                            }
                        }
                    }

                    // Category statistics
                    using (SqlCommand cmd = new SqlCommand(@"
                        SELECT 
                            c.CategoryName,
                            COUNT(DISTINCT b.BookID) AS BookCount,
                            ISNULL(COUNT(bc.CopyID), 0) AS TotalCopies,
                            ISNULL(SUM(CASE WHEN bc.CurrentStatus = 'Available' THEN 1 ELSE 0 END), 0) AS AvailableCopies
                        FROM Categories c
                        LEFT JOIN Books b ON c.CategoryID = b.CategoryID
                        LEFT JOIN BookCopies bc ON b.BookID = bc.BookID AND bc.BookID IS NOT NULL
                        GROUP BY c.CategoryID, c.CategoryName
                        ORDER BY BookCount DESC", con))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            rptCategoryStats.DataSource = dt;
                            rptCategoryStats.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError($"Error loading statistics: {ex.Message}");
            }
        }
        #endregion

        #region Helper Methods
        // Changed access modifiers from private to protected to make them accessible from ASPX
        protected string GetPublisherName(object publisherId)
        {
            if (publisherId == null || publisherId == DBNull.Value) return "Unknown Publisher";
            try
            {
                string connectionString = GetConnectionString();
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT PublisherName FROM Publishers WHERE PublisherID = @PublisherID", con))
                    {
                        cmd.Parameters.AddWithValue("@PublisherID", publisherId);
                        con.Open();
                        object result = cmd.ExecuteScalar();
                        return result != null ? result.ToString() : "Unknown Publisher";
                    }
                }
            }
            catch (Exception)
            {
                return "Unknown Publisher";
            }
        }

        protected string GetCategoryName(object categoryId)
        {
            if (categoryId == null || categoryId == DBNull.Value) return "Unknown Category";
            try
            {
                string connectionString = GetConnectionString();
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT CategoryName FROM Categories WHERE CategoryID = @CategoryID", con))
                    {
                        cmd.Parameters.AddWithValue("@CategoryID", categoryId);
                        con.Open();
                        object result = cmd.ExecuteScalar();
                        return result != null ? result.ToString() : "Unknown Category";
                    }
                }
            }
            catch (Exception)
            {
                return "Unknown Category";
            }
        }

        private string GetConnectionString()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"]?.ConnectionString;
            if (string.IsNullOrEmpty(connectionString))
            {
                connectionString = ConfigurationManager.ConnectionStrings["LibraryDBConnectionString"]?.ConnectionString;
            }
            if (string.IsNullOrEmpty(connectionString))
            {
                connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\LibraryDatabase.mdf;Integrated Security=True";
            }
            return connectionString;
        }

        private void ShowError(string message)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = "alert alert-danger";
            lblMessage.Text = message;
        }

        private void ShowSuccess(string message)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = "alert alert-success";
            lblMessage.Text = message;
        }
        #endregion

        #region Event Handlers
        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadBooks();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlCategoryFilter.SelectedIndex = 0;
            ddlPublisherFilter.SelectedIndex = 0;
            ddlStatusFilter.SelectedIndex = 0;
            ddlLanguageFilter.SelectedIndex = 0;
            txtYearFrom.Text = "";
            txtYearTo.Text = "";
            LoadBooks();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    string connectionString = GetConnectionString();
                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        con.Open();
                        SqlTransaction transaction = con.BeginTransaction();

                        try
                        {
                            bool isEditMode = hfEditMode.Value == "true";
                            int bookId = 0;

                            if (isEditMode)
                            {
                                bookId = Convert.ToInt32(hfBookId.Value);
                                // UPDATE query directly
                                using (SqlCommand cmd = new SqlCommand(@"
                                    UPDATE Books SET 
                                    ISBN = @ISBN, Title = @Title, Edition = @Edition, PublicationYear = @PublicationYear, 
                                    Language = @Language, Description = @Description, NumberOfPages = @NumberOfPages, 
                                    Price = @Price, PublisherID = @PublisherID, CategoryID = @CategoryID, 
                                    ShelfLocation = @ShelfLocation, TotalCopies = @TotalCopies, 
                                    AvailableCopies = @AvailableCopies, IsReferenceOnly = @IsReferenceOnly
                                    WHERE BookID = @BookID", con, transaction))
                                {
                                    cmd.Parameters.AddWithValue("@BookID", bookId);
                                    cmd.Parameters.AddWithValue("@ISBN", txtISBN.Text);
                                    cmd.Parameters.AddWithValue("@Title", txtTitle.Text);
                                    cmd.Parameters.AddWithValue("@Edition", txtEdition.Text);
                                    cmd.Parameters.AddWithValue("@PublicationYear", Convert.ToInt32(txtPublicationYear.Text));
                                    cmd.Parameters.AddWithValue("@Language", ddlLanguage.SelectedValue);
                                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text);
                                    cmd.Parameters.AddWithValue("@NumberOfPages", Convert.ToInt32(txtNumberOfPages.Text));
                                    cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Text));
                                    cmd.Parameters.AddWithValue("@PublisherID", ddlPublisher.SelectedValue);
                                    cmd.Parameters.AddWithValue("@CategoryID", ddlCategory.SelectedValue);
                                    cmd.Parameters.AddWithValue("@ShelfLocation", txtShelfLocation.Text);
                                    cmd.Parameters.AddWithValue("@TotalCopies", Convert.ToInt32(txtTotalCopies.Text));
                                    cmd.Parameters.AddWithValue("@AvailableCopies", Convert.ToInt32(txtTotalCopies.Text));
                                    cmd.Parameters.AddWithValue("@IsReferenceOnly", chkIsReferenceOnly.Checked);
                                    cmd.ExecuteNonQuery();
                                }
                            }
                            else
                            {
                                // INSERT query
                                using (SqlCommand cmd = new SqlCommand(@"
                                    INSERT INTO Books (ISBN, Title, Edition, PublicationYear, Language, Description, 
                                                     NumberOfPages, Price, PublisherID, CategoryID, ShelfLocation, 
                                                     TotalCopies, AvailableCopies, IsReferenceOnly, Status)
                                    VALUES (@ISBN, @Title, @Edition, @PublicationYear, @Language, @Description, 
                                            @NumberOfPages, @Price, @PublisherID, @CategoryID, @ShelfLocation, 
                                            @TotalCopies, @AvailableCopies, @IsReferenceOnly, @Status);
                                    SELECT SCOPE_IDENTITY();", con, transaction))
                                {
                                    cmd.Parameters.AddWithValue("@ISBN", txtISBN.Text);
                                    cmd.Parameters.AddWithValue("@Title", txtTitle.Text);
                                    cmd.Parameters.AddWithValue("@Edition", txtEdition.Text);
                                    cmd.Parameters.AddWithValue("@PublicationYear", Convert.ToInt32(txtPublicationYear.Text));
                                    cmd.Parameters.AddWithValue("@Language", ddlLanguage.SelectedValue);
                                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text);
                                    cmd.Parameters.AddWithValue("@NumberOfPages", Convert.ToInt32(txtNumberOfPages.Text));
                                    cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Text));
                                    cmd.Parameters.AddWithValue("@PublisherID", ddlPublisher.SelectedValue);
                                    cmd.Parameters.AddWithValue("@CategoryID", ddlCategory.SelectedValue);
                                    cmd.Parameters.AddWithValue("@ShelfLocation", txtShelfLocation.Text);
                                    cmd.Parameters.AddWithValue("@TotalCopies", Convert.ToInt32(txtTotalCopies.Text));
                                    cmd.Parameters.AddWithValue("@AvailableCopies", Convert.ToInt32(txtTotalCopies.Text));
                                    cmd.Parameters.AddWithValue("@IsReferenceOnly", chkIsReferenceOnly.Checked);
                                    cmd.Parameters.AddWithValue("@Status", "Available");

                                    bookId = Convert.ToInt32(cmd.ExecuteScalar());
                                }

                                // Create BookCopies for the new book
                                int totalCopies = Convert.ToInt32(txtTotalCopies.Text);
                                for (int i = 1; i <= totalCopies; i++)
                                {
                                    using (SqlCommand copyCmd = new SqlCommand(@"
                                        INSERT INTO BookCopies (BookID, Barcode, CopyNumber, AcquisitionDate, AcquisitionPrice, Condition, CurrentStatus, Notes)
                                        VALUES (@BookID, @Barcode, @CopyNumber, GETDATE(), 0, 'Good', 'Available', '')", con, transaction))
                                    {
                                        copyCmd.Parameters.AddWithValue("@BookID", bookId);
                                        copyCmd.Parameters.AddWithValue("@Barcode", $"ISBN-{txtISBN.Text}-COPY-{i}");
                                        copyCmd.Parameters.AddWithValue("@CopyNumber", i);
                                        copyCmd.ExecuteNonQuery();
                                    }
                                }
                            }

                            // Manage BookAuthors
                            // First delete existing authors if in edit mode
                            if (isEditMode)
                            {
                                using (SqlCommand deleteCmd = new SqlCommand("DELETE FROM BookAuthors WHERE BookID = @BookID", con, transaction))
                                {
                                    deleteCmd.Parameters.AddWithValue("@BookID", bookId);
                                    deleteCmd.ExecuteNonQuery();
                                }
                            }

                            // Then add selected authors
                            foreach (ListItem author in ddlAuthors.Items)
                            {
                                if (author.Selected)
                                {
                                    bool isPrimary = (author.Value == ddlPrimaryAuthor.SelectedValue);
                                    using (SqlCommand authorCmd = new SqlCommand(@"
                                        INSERT INTO BookAuthors (BookID, AuthorID, IsPrimaryAuthor)
                                        VALUES (@BookID, @AuthorID, @IsPrimaryAuthor)", con, transaction))
                                    {
                                        authorCmd.Parameters.AddWithValue("@BookID", bookId);
                                        authorCmd.Parameters.AddWithValue("@AuthorID", author.Value);
                                        authorCmd.Parameters.AddWithValue("@IsPrimaryAuthor", isPrimary);
                                        authorCmd.ExecuteNonQuery();
                                    }
                                }
                            }

                            transaction.Commit();

                            // Clear form and refresh page
                            ClearForm();
                            hfEditMode.Value = "false";
                            hfBookId.Value = "0";

                            string message = isEditMode ? "Book updated successfully!" : "Book saved successfully!";
                            ShowSuccess(message);
                            LoadBooks();
                            LoadStatistics();
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            ShowError($"Error saving book: {ex.Message}");
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowError($"Error saving book: {ex.Message}");
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            hfEditMode.Value = "false";
            hfBookId.Value = "0";
        }

        protected void rptBooks_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "View")
                {
                    int bookId = Convert.ToInt32(e.CommandArgument);
                    ShowBookDetails(bookId);
                }
                else if (e.CommandName == "Edit")
                {
                    int bookId = Convert.ToInt32(e.CommandArgument);
                    LoadBookForEdit(bookId);
                }
                else if (e.CommandName == "Delete")
                {
                    int bookId = Convert.ToInt32(e.CommandArgument);
                    DeleteBook(bookId);
                }
            }
            catch (Exception ex)
            {
                ShowError($"Error processing command: {ex.Message}");
            }
        }

        private void ClearForm()
        {
            txtISBN.Text = "";
            txtTitle.Text = "";
            txtEdition.Text = "";
            txtPublicationYear.Text = "";
            ddlLanguage.SelectedIndex = 0;
            txtDescription.Text = "";
            txtNumberOfPages.Text = "";
            txtPrice.Text = "";
            ddlPublisher.SelectedIndex = 0;
            ddlCategory.SelectedIndex = 0;
            txtShelfLocation.Text = "";
            txtTotalCopies.Text = "1";
            chkIsReferenceOnly.Checked = false;

            foreach (ListItem author in ddlAuthors.Items)
            {
                author.Selected = false;
            }
            ddlPrimaryAuthor.SelectedIndex = 0;
        }

        private void LoadBookForEdit(int bookId)
        {
            try
            {
                string connectionString = GetConnectionString();
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Load book details
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM Books WHERE BookID = @BookID", con))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtISBN.Text = reader["ISBN"].ToString();
                                txtTitle.Text = reader["Title"].ToString();
                                txtEdition.Text = reader["Edition"].ToString();
                                txtPublicationYear.Text = reader["PublicationYear"].ToString();
                                ddlLanguage.SelectedValue = reader["Language"].ToString();
                                txtDescription.Text = reader["Description"].ToString();
                                txtNumberOfPages.Text = reader["NumberOfPages"].ToString();
                                txtPrice.Text = reader["Price"].ToString();
                                ddlPublisher.SelectedValue = reader["PublisherID"].ToString();
                                ddlCategory.SelectedValue = reader["CategoryID"].ToString();
                                txtShelfLocation.Text = reader["ShelfLocation"].ToString();
                                txtTotalCopies.Text = reader["TotalCopies"].ToString();
                                chkIsReferenceOnly.Checked = Convert.ToBoolean(reader["IsReferenceOnly"]);
                            }
                        }
                    }

                    // Load author IDs and select them in the form
                    List<int> authorIds = new List<int>();
                    int primaryAuthorId = 0;
                    using (SqlCommand cmd = new SqlCommand("SELECT AuthorID, IsPrimaryAuthor FROM BookAuthors WHERE BookID = @BookID", con))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookId);
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                int authorId = Convert.ToInt32(reader["AuthorID"]);
                                authorIds.Add(authorId);
                                if (Convert.ToBoolean(reader["IsPrimaryAuthor"]))
                                {
                                    primaryAuthorId = authorId;
                                }
                            }
                        }
                    }

                    foreach (ListItem author in ddlAuthors.Items)
                    {
                        author.Selected = authorIds.Contains(Convert.ToInt32(author.Value));
                    }
                    if (primaryAuthorId > 0)
                    {
                        ddlPrimaryAuthor.SelectedValue = primaryAuthorId.ToString();
                    }
                }

                // Set edit mode
                hfEditMode.Value = "true";
                hfBookId.Value = bookId.ToString();
                btnSave.Text = "Update Book";
            }
            catch (Exception ex)
            {
                ShowError($"Error loading book for edit: {ex.Message}");
            }
        }

        private void DeleteBook(int bookId)
        {
            try
            {
                string connectionString = GetConnectionString();
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // First check if the book has any active loans
                    using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM BookCopies WHERE BookID = @BookID AND CurrentStatus = 'Checked Out'", con))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookId);
                        con.Open();

                        int activeLoans = Convert.ToInt32(cmd.ExecuteScalar());
                        if (activeLoans > 0)
                        {
                            ShowError("Cannot delete book with active checkouts. Please wait for all copies to be returned.");
                            return;
                        }
                    }

                    // Delete book and its authors
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM BookAuthors WHERE BookID = @BookID", con))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookId);
                        cmd.ExecuteNonQuery();
                    }
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM BookCopies WHERE BookID = @BookID", con))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookId);
                        cmd.ExecuteNonQuery();
                    }
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Books WHERE BookID = @BookID", con))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookId);
                        cmd.ExecuteNonQuery();
                    }

                    ShowSuccess("Book deleted successfully!");
                    LoadBooks();
                    LoadStatistics();
                }
            }
            catch (Exception ex)
            {
                ShowError($"Error deleting book: {ex.Message}");
            }
        }

        private void ShowBookDetails(int bookId)
        {
            try
            {
                string connectionString = GetConnectionString();
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(@"
                        SELECT b.*, p.PublisherName, c.CategoryName
                        FROM Books b
                        LEFT JOIN Publishers p ON b.PublisherID = p.PublisherID
                        LEFT JOIN Categories c ON b.CategoryID = c.CategoryID
                        WHERE b.BookID = @BookID", con))
                    {
                        cmd.Parameters.AddWithValue("@BookID", bookId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string title = reader["Title"].ToString();
                                // This would show details in a modal (simplified here)
                                string content = $@"
                                    <h4>{reader["Title"]}</h4>
                                    <p><strong>ISBN:</strong> {reader["ISBN"]}</p>
                                    <p><strong>Publisher:</strong> {reader["PublisherName"]}</p>
                                    <p><strong>Category:</strong> {reader["CategoryName"]}</p>
                                    <p><strong>Description:</strong> {reader["Description"]}</p>";

                                // You could use the existing openBookModal JavaScript function in Books.aspx
                                // ClientScript.RegisterStartupScript(this.GetType(), "showModal", $"openBookModal('{title}', `{content}`);", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError($"Error showing book details: {ex.Message}");
            }
        }
        #endregion
    }
}