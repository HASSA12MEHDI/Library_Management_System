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
    public partial class Reservations : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMembers();
                LoadBooks();
                LoadReservations();
                LoadStatistics();
            }
        }

        private void LoadMembers()
        {
            DataTable membersTable = new DataTable();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT MemberID, FirstName + ' ' + LastName AS FullName FROM Members ORDER BY FullName", con))
                {
                    con.Open();
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        adapter.Fill(membersTable);
                    }
                }
            }

            ddlMember.DataSource = membersTable;
            ddlMember.DataTextField = "FullName";
            ddlMember.DataValueField = "MemberID";
            ddlMember.DataBind();
            ddlMember.Items.Insert(0, new ListItem("-- Select Member --", "0"));

            ddlMemberFilter.DataSource = membersTable;
            ddlMemberFilter.DataTextField = "FullName";
            ddlMemberFilter.DataValueField = "MemberID";
            ddlMemberFilter.DataBind();
            ddlMemberFilter.Items.Insert(0, new ListItem("-- All Members --", "0"));
        }

        private void LoadBooks()
        {
            DataTable booksTable = new DataTable();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT BookID, Title FROM Books ORDER BY Title", con))
                {
                    con.Open();
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        adapter.Fill(booksTable);
                    }
                }
            }

            ddlBook.DataSource = booksTable;
            ddlBook.DataTextField = "Title";
            ddlBook.DataValueField = "BookID";
            ddlBook.DataBind();
            ddlBook.Items.Insert(0, new ListItem("-- Select Book --", "0"));

            ddlBookFilter.DataSource = booksTable;
            ddlBookFilter.DataTextField = "Title";
            ddlBookFilter.DataValueField = "BookID";
            ddlBookFilter.DataBind();
            ddlBookFilter.Items.Insert(0, new ListItem("-- All Books --", "0"));
        }

        private void LoadReservations()
        {
            string search = txtSearch.Text.Trim();
            string memberFilter = ddlMemberFilter.SelectedValue;
            string bookFilter = ddlBookFilter.SelectedValue;
            string statusFilter = ddlStatusFilter.SelectedValue;
            string priorityFilter = ddlPriorityFilter.SelectedValue;
            string dateFrom = txtDateFrom.Text;
            string dateTo = txtDateTo.Text;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
            SELECT r.*, m.FirstName + ' ' + m.LastName AS MemberName, b.Title AS BookTitle
            FROM Reservations r
            LEFT JOIN Members m ON r.MemberID = m.MemberID
            LEFT JOIN Books b ON r.BookID = b.BookID
            WHERE 1=1";

                List<SqlParameter> parameters = new List<SqlParameter>();

                if (!string.IsNullOrEmpty(search))
                {
                    query += " AND (r.ReservationID LIKE @Search OR r.Notes LIKE @Search OR m.FirstName LIKE @Search OR m.LastName LIKE @Search OR b.Title LIKE @Search)";
                    parameters.Add(new SqlParameter("@Search", "%" + search + "%"));
                }

                if (!string.IsNullOrEmpty(memberFilter) && memberFilter != "0")
                {
                    query += " AND r.MemberID = @MemberID";
                    parameters.Add(new SqlParameter("@MemberID", Convert.ToInt32(memberFilter)));
                }

                if (!string.IsNullOrEmpty(bookFilter) && bookFilter != "0")
                {
                    query += " AND r.BookID = @BookID";
                    parameters.Add(new SqlParameter("@BookID", Convert.ToInt32(bookFilter)));
                }

                if (!string.IsNullOrEmpty(statusFilter))
                {
                    query += " AND r.ReservationStatus = @Status";
                    parameters.Add(new SqlParameter("@Status", statusFilter));
                }

                if (!string.IsNullOrEmpty(priorityFilter))
                {
                    query += " AND r.Priority = @Priority";
                    parameters.Add(new SqlParameter("@Priority", Convert.ToInt32(priorityFilter)));
                }

                if (!string.IsNullOrEmpty(dateFrom))
                {
                    query += " AND r.ReservationDate >= @DateFrom";
                    parameters.Add(new SqlParameter("@DateFrom", Convert.ToDateTime(dateFrom)));
                }

                if (!string.IsNullOrEmpty(dateTo))
                {
                    query += " AND r.ReservationDate <= @DateTo";
                    parameters.Add(new SqlParameter("@DateTo", Convert.ToDateTime(dateTo).AddDays(1).AddSeconds(-1)));
                }

                query += " ORDER BY r.ReservationDate DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddRange(parameters.ToArray());
                    con.Open();
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            rptReservations.DataSource = dt;
                            rptReservations.DataBind();
                            pnlEmpty.Visible = false;
                        }
                        else
                        {
                            rptReservations.DataSource = null;
                            rptReservations.DataBind();
                            pnlEmpty.Visible = true;
                        }
                    }
                }
            }
        }
        private void LoadStatistics()
        {
            // Load total reservations
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Reservations", con))
                {
                    con.Open();
                    lblTotalReservations.Text = cmd.ExecuteScalar().ToString();
                }
            }

            // Load active reservations
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Reservations WHERE ReservationStatus = 'Active'", con))
                {
                    con.Open();
                    lblActiveReservations.Text = cmd.ExecuteScalar().ToString();
                }
            }

            // Load expired reservations
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Reservations WHERE ReservationStatus = 'Expired'", con))
                {
                    con.Open();
                    lblExpiredReservations.Text = cmd.ExecuteScalar().ToString();
                }
            }

            // Load fulfilled reservations
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Reservations WHERE ReservationStatus = 'Fulfilled'", con))
                {
                    con.Open();
                    lblFulfilledReservations.Text = cmd.ExecuteScalar().ToString();
                }
            }

            // Load status statistics
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT ReservationStatus, COUNT(*) AS Count, 
                           CAST(COUNT(*) AS FLOAT) / (SELECT COUNT(*) FROM Reservations) AS Percentage
                    FROM Reservations
                    GROUP BY ReservationStatus
                    ORDER BY Count DESC", con))
                {
                    con.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        DataTable dt = new DataTable();
                        dt.Load(reader);
                        rptStatusStats.DataSource = dt;
                        rptStatusStats.DataBind();
                    }
                }
            }

            // Load top reserved books
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT TOP 5 b.BookID, b.Title AS BookTitle, b.ISBN, COUNT(r.ReservationID) AS ReservationCount
                    FROM Books b
                    INNER JOIN Reservations r ON b.BookID = r.BookID
                    GROUP BY b.BookID, b.Title, b.ISBN
                    ORDER BY ReservationCount DESC", con))
                {
                    con.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        DataTable dt = new DataTable();
                        dt.Load(reader);
                        rptTopBooks.DataSource = dt;
                        rptTopBooks.DataBind();
                    }
                }
            }
        }

        protected string GetMemberName(object memberId)
        {
            if (memberId == null || memberId == DBNull.Value)
                return "Unknown";

            int id = Convert.ToInt32(memberId);
            string memberName = "";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT FirstName + ' ' + LastName AS FullName FROM Members WHERE MemberID = @MemberID", con))
                {
                    cmd.Parameters.AddWithValue("@MemberID", id);
                    con.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null)
                        memberName = result.ToString();
                }
            }

            return memberName;
        }

        protected string GetBookTitle(object bookId)
        {
            if (bookId == null || bookId == DBNull.Value)
                return "Unknown";

            int id = Convert.ToInt32(bookId);
            string bookTitle = "";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT Title FROM Books WHERE BookID = @BookID", con))
                {
                    cmd.Parameters.AddWithValue("@BookID", id);
                    con.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null)
                        bookTitle = result.ToString();
                }
            }

            return bookTitle;
        }

        protected string GetPriorityText(object priority)
        {
            if (priority == null || priority == DBNull.Value)
                return "Unknown";

            int priorityValue = Convert.ToInt32(priority);
            switch (priorityValue)
            {
                case 1:
                    return "Low";
                case 2:
                    return "Medium";
                case 3:
                    return "High";
                default:
                    return "Unknown";
            }
        }

        protected string GetDaysUntilExpiry(object expiryDate)
        {
            if (expiryDate == null || expiryDate == DBNull.Value)
                return "Unknown";

            DateTime expiry = Convert.ToDateTime(expiryDate);
            DateTime today = DateTime.Today;
            int days = (expiry - today).Days;

            if (days < 0)
                return "Expired";
            else if (days == 0)
                return "Expires today";
            else if (days == 1)
                return "1 day";
            else
                return $"{days} days";
        }

        protected void rptReservations_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                int reservationId = Convert.ToInt32(e.CommandArgument);
                // You can implement view functionality here, perhaps showing a modal with details
                ShowReservationDetails(reservationId);
            }
            else if (e.CommandName == "Edit")
            {
                int reservationId = Convert.ToInt32(e.CommandArgument);
                LoadReservationForEdit(reservationId);
            }
            else if (e.CommandName == "Delete")
            {
                int reservationId = Convert.ToInt32(e.CommandArgument);
                DeleteReservation(reservationId);
            }
        }

        private void ShowReservationDetails(int reservationId)
        {
            // This would typically show a modal with detailed information
            // For now, we'll just set a session variable and redirect
            Session["ReservationID"] = reservationId;
            // You could implement a modal here instead of redirecting
        }

        private void LoadReservationForEdit(int reservationId)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM Reservations WHERE ReservationID = @ReservationID", con))
                {
                    cmd.Parameters.AddWithValue("@ReservationID", reservationId);
                    con.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            hfEditMode.Value = "true";
                            hfReservationId.Value = reservationId.ToString();

                            ddlMember.SelectedValue = reader["MemberID"].ToString();
                            ddlBook.SelectedValue = reader["BookID"].ToString();
                            txtReservationDate.Text = Convert.ToDateTime(reader["ReservationDate"]).ToString("yyyy-MM-dd");
                            txtExpiryDate.Text = Convert.ToDateTime(reader["ExpiryDate"]).ToString("yyyy-MM-dd");
                            ddlStatus.SelectedValue = reader["ReservationStatus"].ToString();
                            ddlPriority.SelectedValue = reader["Priority"].ToString();

                            if (reader["NotifiedDate"] != DBNull.Value)
                                txtNotifiedDate.Text = Convert.ToDateTime(reader["NotifiedDate"]).ToString("yyyy-MM-dd");
                            else
                                txtNotifiedDate.Text = "";

                            txtNotes.Text = reader["Notes"].ToString();

                            // Switch to the add/edit tab
                            ScriptManager.RegisterStartupScript(this, GetType(), "switchTab",
                                "document.querySelector('.tab[data-tab=\"add\"]').click();", true);
                        }
                    }
                }
            }
        }

        private void DeleteReservation(int reservationId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Reservations WHERE ReservationID = @ReservationID", con))
                    {
                        cmd.Parameters.AddWithValue("@ReservationID", reservationId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                ShowAlert("Reservation deleted successfully.", true);
                LoadReservations();
                LoadStatistics();
            }
            catch (Exception ex)
            {
                ShowAlert("Error deleting reservation: " + ex.Message, false);
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadReservations();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlMemberFilter.SelectedValue = "0";
            ddlBookFilter.SelectedValue = "0";
            ddlStatusFilter.SelectedValue = "";
            ddlPriorityFilter.SelectedValue = "";
            txtDateFrom.Text = "";
            txtDateTo.Text = "";

            LoadReservations();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    int memberId = Convert.ToInt32(ddlMember.SelectedValue);
                    int bookId = Convert.ToInt32(ddlBook.SelectedValue);
                    DateTime reservationDate = Convert.ToDateTime(txtReservationDate.Text);
                    DateTime expiryDate = Convert.ToDateTime(txtExpiryDate.Text);
                    string status = ddlStatus.SelectedValue;
                    int priority = Convert.ToInt32(ddlPriority.SelectedValue);
                    string notes = txtNotes.Text;

                    DateTime? notifiedDate = null;
                    if (!string.IsNullOrEmpty(txtNotifiedDate.Text))
                        notifiedDate = Convert.ToDateTime(txtNotifiedDate.Text);

                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        string query;
                        if (hfEditMode.Value == "true")
                        {
                            // Update existing reservation
                            query = @"
                                UPDATE Reservations 
                                SET MemberID = @MemberID, BookID = @BookID, ReservationDate = @ReservationDate, 
                                ExpiryDate = @ExpiryDate, ReservationStatus = @ReservationStatus, 
                                Priority = @Priority, NotifiedDate = @NotifiedDate, Notes = @Notes, UpdatedDate = GETDATE()
                                WHERE ReservationID = @ReservationID";
                        }
                        else
                        {
                            // Insert new reservation
                            query = @"
                                INSERT INTO Reservations (MemberID, BookID, ReservationDate, ExpiryDate, 
                                ReservationStatus, Priority, NotifiedDate, Notes, CreatedDate, UpdatedDate)
                                VALUES (@MemberID, @BookID, @ReservationDate, @ExpiryDate, 
                                @ReservationStatus, @Priority, @NotifiedDate, @Notes, GETDATE(), GETDATE())";
                        }

                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@MemberID", memberId);
                            cmd.Parameters.AddWithValue("@BookID", bookId);
                            cmd.Parameters.AddWithValue("@ReservationDate", reservationDate);
                            cmd.Parameters.AddWithValue("@ExpiryDate", expiryDate);
                            cmd.Parameters.AddWithValue("@ReservationStatus", status);
                            cmd.Parameters.AddWithValue("@Priority", priority);
                            cmd.Parameters.AddWithValue("@Notes", notes);

                            if (notifiedDate.HasValue)
                                cmd.Parameters.AddWithValue("@NotifiedDate", notifiedDate.Value);
                            else
                                cmd.Parameters.AddWithValue("@NotifiedDate", DBNull.Value);

                            if (hfEditMode.Value == "true")
                                cmd.Parameters.AddWithValue("@ReservationID", Convert.ToInt32(hfReservationId.Value));

                            con.Open();
                            cmd.ExecuteNonQuery();
                        }
                    }

                    ShowAlert("Reservation saved successfully.", true);
                    ClearForm();
                    LoadReservations();
                    LoadStatistics();

                    // Switch back to list tab
                    ScriptManager.RegisterStartupScript(this, GetType(), "switchTab",
                        "document.querySelector('.tab[data-tab=\"list\"]').click();", true);
                }
                catch (Exception ex)
                {
                    ShowAlert("Error saving reservation: " + ex.Message, false);
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            hfEditMode.Value = "false";
            hfReservationId.Value = "0";

            // Switch back to list tab
            ScriptManager.RegisterStartupScript(this, GetType(), "switchTab",
                "document.querySelector('.tab[data-tab=\"list\"]').click();", true);
        }

        private void ClearForm()
        {
            ddlMember.SelectedValue = "0";
            ddlBook.SelectedValue = "0";
            txtReservationDate.Text = "";
            txtExpiryDate.Text = "";
            ddlStatus.SelectedValue = "Active";
            ddlPriority.SelectedValue = "1";
            txtNotifiedDate.Text = "";
            txtNotes.Text = "";
        }

        private void ShowAlert(string message, bool isSuccess)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = isSuccess ? "alert alert-success" : "alert alert-danger";
            lblMessage.Text = message;

            // Auto-hide the alert after 5 seconds
            ScriptManager.RegisterStartupScript(this, GetType(), "hideAlert",
                "setTimeout(function() { document.querySelector('.alert').style.display = 'none'; }, 5000);", true);
        }
    }
}