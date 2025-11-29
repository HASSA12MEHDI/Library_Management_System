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
    public partial class Members : System.Web.UI.Page
    {
        protected int TotalMembers = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set default dates for filters
                txtMembershipFrom.Text = DateTime.Now.AddMonths(-1).ToString("yyyy-MM-dd");
                txtMembershipTo.Text = DateTime.Now.ToString("yyyy-MM-dd");

                // Set default dates for new member
                txtMembershipStartDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                txtMembershipEndDate.Text = DateTime.Now.AddYears(1).ToString("yyyy-MM-dd");
            }

            // Always load members on every page load
            LoadMembers();

            if (!IsPostBack)
            {
                LoadStatistics();
            }
        }

        private void LoadMembers()
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT m.* 
                                    FROM Members m 
                                    WHERE 1=1";

                    // Add filters
                    if (!string.IsNullOrEmpty(txtSearch.Text))
                    {
                        query += " AND (m.FirstName LIKE @Search OR m.LastName LIKE @Search OR m.Email LIKE @Search OR m.MemberCode LIKE @Search)";
                    }

                    if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
                    {
                        query += " AND m.Status = @Status";
                    }

                    if (!string.IsNullOrEmpty(ddlMembershipTypeFilter.SelectedValue))
                    {
                        query += " AND m.MembershipType = @MembershipType";
                    }

                    if (!string.IsNullOrEmpty(ddlGenderFilter.SelectedValue))
                    {
                        query += " AND m.Gender = @Gender";
                    }

                    if (!string.IsNullOrEmpty(txtMembershipFrom.Text))
                    {
                        query += " AND m.MembershipStartDate >= @MembershipFrom";
                    }

                    if (!string.IsNullOrEmpty(txtMembershipTo.Text))
                    {
                        query += " AND m.MembershipStartDate <= @MembershipTo";
                    }

                    query += " ORDER BY m.LastName, m.FirstName";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        // Add parameters
                        if (!string.IsNullOrEmpty(txtSearch.Text))
                        {
                            cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text + "%");
                        }

                        if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@Status", ddlStatusFilter.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(ddlMembershipTypeFilter.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@MembershipType", ddlMembershipTypeFilter.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(ddlGenderFilter.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@Gender", ddlGenderFilter.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(txtMembershipFrom.Text))
                        {
                            cmd.Parameters.AddWithValue("@MembershipFrom", Convert.ToDateTime(txtMembershipFrom.Text));
                        }

                        if (!string.IsNullOrEmpty(txtMembershipTo.Text))
                        {
                            cmd.Parameters.AddWithValue("@MembershipTo", Convert.ToDateTime(txtMembershipTo.Text).AddDays(1).AddSeconds(-1));
                        }

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                rptMembers.DataSource = dt;
                                rptMembers.DataBind();
                                pnlEmpty.Visible = false;
                            }
                            else
                            {
                                rptMembers.DataSource = null;
                                rptMembers.DataBind();
                                pnlEmpty.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle exception
                ClientScript.RegisterStartupScript(this.GetType(), "error", "alert('Error loading members: " + ex.Message.Replace("'", @"\'") + "');", true);
            }
        }

        private void LoadStatistics()
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Load overall statistics
                    using (SqlCommand cmd = new SqlCommand(@"
                        SELECT 
                            COUNT(*) AS TotalMembers,
                            COUNT(CASE WHEN Status = 'Active' THEN 1 END) AS ActiveMembers,
                            COUNT(CASE WHEN MembershipStartDate >= DATEADD(month, -1, GETDATE()) THEN 1 END) AS NewMembers,
                            COUNT(CASE WHEN MembershipEndDate BETWEEN GETDATE() AND DATEADD(day, 30, GETDATE()) THEN 1 END) AS ExpiringMembers
                        FROM Members", con))
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblTotalMembers.Text = reader["TotalMembers"].ToString();
                                lblActiveMembers.Text = reader["ActiveMembers"].ToString();
                                lblNewMembers.Text = reader["NewMembers"].ToString();
                                lblExpiringMembers.Text = reader["ExpiringMembers"].ToString();
                                TotalMembers = Convert.ToInt32(reader["TotalMembers"]);
                            }
                        }
                    }

                    // Load membership type statistics
                    using (SqlCommand cmd = new SqlCommand(@"
                        SELECT 
                            MembershipType,
                            COUNT(*) AS MemberCount,
                            AVG(MaxBooksAllowed) AS AvgBooksAllowed
                        FROM Members
                        GROUP BY MembershipType
                        ORDER BY MemberCount DESC", con))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            rptMembershipStats.DataSource = dt;
                            rptMembershipStats.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle exception
                ClientScript.RegisterStartupScript(this.GetType(), "error", "alert('Error loading statistics: " + ex.Message.Replace("'", @"\'") + "');", true);
            }
        }

        protected string GetInitials(object firstName, object lastName)
        {
            string first = firstName != null ? firstName.ToString() : "";
            string last = lastName != null ? lastName.ToString() : "";

            if (string.IsNullOrEmpty(first) && string.IsNullOrEmpty(last))
                return "??";

            string initials = "";
            if (!string.IsNullOrEmpty(first) && first.Length > 0)
                initials += first.Substring(0, 1).ToUpper();

            if (!string.IsNullOrEmpty(last) && last.Length > 0)
                initials += last.Substring(0, 1).ToUpper();

            return initials;
        }

        protected int GetActiveLoansCount(object memberId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(@"
                        SELECT COUNT(*) 
                        FROM Loans 
                        WHERE MemberID = @MemberID AND LoanStatus = 'Active'", con))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", memberId);
                        con.Open();

                        object result = cmd.ExecuteScalar();
                        return result != null ? Convert.ToInt32(result) : 0;
                    }
                }
            }
            catch (Exception)
            {
                return 0;
            }
        }

        protected decimal GetOutstandingFines(object memberId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(@"
                        SELECT ISNULL(SUM(FineAmount - PaidAmount), 0) 
                        FROM Fines 
                        WHERE MemberID = @MemberID AND FineStatus <> 'Paid'", con))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", memberId);
                        con.Open();

                        object result = cmd.ExecuteScalar();
                        return result != null ? Convert.ToDecimal(result) : 0;
                    }
                }
            }
            catch (Exception)
            {
                return 0;
            }
        }

        protected string GetPercentage(int count, int total)
        {
            if (total == 0) return "0";

            decimal percentage = (decimal)count / total * 100;
            return Math.Round(percentage, 1).ToString();
        }

        protected void BtnFilter_Click(object sender, EventArgs e)
        {
            LoadMembers();
        }

        protected void BtnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlStatusFilter.SelectedIndex = 0;
            ddlMembershipTypeFilter.SelectedIndex = 0;
            ddlGenderFilter.SelectedIndex = 0;
            txtMembershipFrom.Text = DateTime.Now.AddMonths(-1).ToString("yyyy-MM-dd");
            txtMembershipTo.Text = DateTime.Now.ToString("yyyy-MM-dd");

            LoadMembers();
        }

        protected void BtnSave_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    // Validate unique member code
                    if (!IsMemberCodeUnique(txtMemberCode.Text, hfMemberId.Value != "0" ? (int?)Convert.ToInt32(hfMemberId.Value) : null))
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "error", "alert('Member Code already exists. Please use a different code.');", true);
                        return;
                    }

                    // Validate unique email
                    if (!IsEmailUnique(txtEmail.Text, hfMemberId.Value != "0" ? (int?)Convert.ToInt32(hfMemberId.Value) : null))
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "error", "alert('Email already exists. Please use a different email.');", true);
                        return;
                    }

                    string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        // Check if we're updating or inserting
                        if (hfEditMode.Value == "true")
                        {
                            // Update existing member
                            using (SqlCommand cmd = new SqlCommand(@"
                                UPDATE Members SET 
                                    MemberCode = @MemberCode, 
                                    FirstName = @FirstName, 
                                    LastName = @LastName, 
                                    Email = @Email, 
                                    PhoneNumber = @PhoneNumber, 
                                    Address = @Address, 
                                    DateOfBirth = @DateOfBirth, 
                                    Gender = @Gender, 
                                    MembershipType = @MembershipType, 
                                    MembershipStartDate = @MembershipStartDate, 
                                    MembershipEndDate = @MembershipEndDate, 
                                    Status = @Status, 
                                    MaxBooksAllowed = @MaxBooksAllowed, 
                                    Notes = @Notes,
                                    UpdatedDate = GETDATE()
                                WHERE MemberID = @MemberID", con))
                            {
                                cmd.Parameters.AddWithValue("@MemberID", Convert.ToInt32(hfMemberId.Value));
                                AddMemberParameters(cmd);

                                con.Open();
                                int rowsAffected = cmd.ExecuteNonQuery();

                                if (rowsAffected > 0)
                                {
                                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Member updated successfully!');", true);
                                }
                            }
                        }
                        else
                        {
                            // Insert new member
                            using (SqlCommand cmd = new SqlCommand(@"
                                INSERT INTO Members (MemberCode, FirstName, LastName, Email, PhoneNumber, Address, 
                                                 DateOfBirth, Gender, MembershipType, MembershipStartDate, MembershipEndDate, 
                                                 Status, MaxBooksAllowed, Notes)
                                VALUES (@MemberCode, @FirstName, @LastName, @Email, @PhoneNumber, @Address, 
                                        @DateOfBirth, @Gender, @MembershipType, @MembershipStartDate, @MembershipEndDate, 
                                        @Status, @MaxBooksAllowed, @Notes)", con))
                            {
                                AddMemberParameters(cmd);

                                con.Open();
                                int rowsAffected = cmd.ExecuteNonQuery();

                                if (rowsAffected > 0)
                                {
                                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Member saved successfully!');", true);
                                }
                            }
                        }

                        // Clear form and reset
                        ClearForm();

                        // Reset edit mode
                        hfEditMode.Value = "false";
                        hfMemberId.Value = "0";

                        // Switch to list tab
                        ClientScript.RegisterStartupScript(this.GetType(), "switchTab", "document.querySelector('.tab[data-tab=\"list\"]').click();", true);

                        // Refresh members list and statistics
                        LoadMembers();
                        LoadStatistics();
                    }
                }
                catch (Exception ex)
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "error", "alert('Error saving member: " + ex.Message.Replace("'", @"\'") + "');", true);
                }
            }
        }

        private void AddMemberParameters(SqlCommand cmd)
        {
            cmd.Parameters.AddWithValue("@MemberCode", txtMemberCode.Text);
            cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text);
            cmd.Parameters.AddWithValue("@LastName", txtLastName.Text);
            cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text);
            cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
            cmd.Parameters.AddWithValue("@DateOfBirth", Convert.ToDateTime(txtDateOfBirth.Text));
            cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue);
            cmd.Parameters.AddWithValue("@MembershipType", ddlMembershipType.SelectedValue);
            cmd.Parameters.AddWithValue("@MembershipStartDate", Convert.ToDateTime(txtMembershipStartDate.Text));
            cmd.Parameters.AddWithValue("@MembershipEndDate", Convert.ToDateTime(txtMembershipEndDate.Text));
            cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
            cmd.Parameters.AddWithValue("@MaxBooksAllowed", Convert.ToInt32(txtMaxBooksAllowed.Text));
            cmd.Parameters.AddWithValue("@Notes", txtNotes.Text ?? "");
        }

        private void ClearForm()
        {
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtEmail.Text = "";
            txtPhoneNumber.Text = "";
            txtDateOfBirth.Text = "";
            ddlGender.SelectedIndex = 0;
            txtAddress.Text = "";
            txtMemberCode.Text = "";
            ddlMembershipType.SelectedIndex = 0;
            txtMembershipStartDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            txtMembershipEndDate.Text = DateTime.Now.AddYears(1).ToString("yyyy-MM-dd");
            ddlStatus.SelectedIndex = 0;
            txtMaxBooksAllowed.Text = "5";
            txtNotes.Text = "";

            // Reset button text
            btnSave.Text = "Save Member";
        }

        protected void BtnCancel_Click(object sender, EventArgs e)
        {
            // Clear form
            ClearForm();

            // Reset edit mode
            hfEditMode.Value = "false";
            hfMemberId.Value = "0";

            // Switch to list tab
            ClientScript.RegisterStartupScript(this.GetType(), "switchTab", "document.querySelector('.tab[data-tab=\"list\"]').click();", true);
        }

        protected void RptMembers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                int memberId = Convert.ToInt32(e.CommandArgument);
                ShowMemberDetails(memberId);
            }
            else if (e.CommandName == "Edit")
            {
                int memberId = Convert.ToInt32(e.CommandArgument);
                LoadMemberForEdit(memberId);
            }
            else if (e.CommandName == "Delete")
            {
                int memberId = Convert.ToInt32(e.CommandArgument);
                DeleteMember(memberId);
            }
        }

        private void ShowMemberDetails(int memberId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM Members WHERE MemberID = @MemberID", con))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", memberId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string name = reader["FirstName"].ToString() + " " + reader["LastName"].ToString();

                                string content = "<div class='member-details-grid'>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Member Code</div><div class='member-detail-value'>" + reader["MemberCode"].ToString() + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Name</div><div class='member-detail-value'>" + reader["FirstName"].ToString() + " " + reader["LastName"].ToString() + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Email</div><div class='member-detail-value'>" + reader["Email"].ToString() + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Phone Number</div><div class='member-detail-value'>" + reader["PhoneNumber"].ToString() + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Date of Birth</div><div class='member-detail-value'>" + Convert.ToDateTime(reader["DateOfBirth"]).ToString("dd MMM yyyy") + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Gender</div><div class='member-detail-value'>" + reader["Gender"].ToString() + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Membership Type</div><div class='member-detail-value'>" + reader["MembershipType"].ToString() + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Status</div><div class='member-detail-value'>" + reader["Status"].ToString() + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Membership Start Date</div><div class='member-detail-value'>" + Convert.ToDateTime(reader["MembershipStartDate"]).ToString("dd MMM yyyy") + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Membership End Date</div><div class='member-detail-value'>" + Convert.ToDateTime(reader["MembershipEndDate"]).ToString("dd MMM yyyy") + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Max Books Allowed</div><div class='member-detail-value'>" + reader["MaxBooksAllowed"].ToString() + "</div></div>" +
                                    "<div class='member-detail-item'><div class='member-detail-label'>Active Loans</div><div class='member-detail-value'>" + GetActiveLoansCount(memberId).ToString() + "</div></div>" +
                                "</div>" +
                                "<div style='margin-top: 20px;'><div class='member-detail-label'>Address</div><div class='member-detail-value' style='line-height: 1.5;'>" + reader["Address"].ToString() + "</div></div>" +
                                "<div style='margin-top: 20px;'><div class='member-detail-label'>Notes</div><div class='member-detail-value' style='line-height: 1.5;'>" + reader["Notes"].ToString() + "</div></div>";

                                ClientScript.RegisterStartupScript(this.GetType(), "showModal", "openMemberModal('" + name.Replace("'", @"\'") + "', `" + content + "`);", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "error", "alert('Error showing member details: " + ex.Message.Replace("'", @"\'") + "');", true);
            }
        }

        private void LoadMemberForEdit(int memberId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Get member details
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM Members WHERE MemberID = @MemberID", con))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", memberId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Populate form fields
                                txtFirstName.Text = reader["FirstName"].ToString();
                                txtLastName.Text = reader["LastName"].ToString();
                                txtEmail.Text = reader["Email"].ToString();
                                txtPhoneNumber.Text = reader["PhoneNumber"].ToString();

                                if (reader["DateOfBirth"] != DBNull.Value)
                                    txtDateOfBirth.Text = Convert.ToDateTime(reader["DateOfBirth"]).ToString("yyyy-MM-dd");

                                ddlGender.SelectedValue = reader["Gender"].ToString();
                                txtAddress.Text = reader["Address"].ToString();
                                txtMemberCode.Text = reader["MemberCode"].ToString();
                                ddlMembershipType.SelectedValue = reader["MembershipType"].ToString();

                                if (reader["MembershipStartDate"] != DBNull.Value)
                                    txtMembershipStartDate.Text = Convert.ToDateTime(reader["MembershipStartDate"]).ToString("yyyy-MM-dd");

                                if (reader["MembershipEndDate"] != DBNull.Value)
                                    txtMembershipEndDate.Text = Convert.ToDateTime(reader["MembershipEndDate"]).ToString("yyyy-MM-dd");

                                ddlStatus.SelectedValue = reader["Status"].ToString();
                                txtMaxBooksAllowed.Text = reader["MaxBooksAllowed"].ToString();
                                txtNotes.Text = reader["Notes"].ToString();
                            }
                        }
                    }
                }

                // Set edit mode
                hfEditMode.Value = "true";
                hfMemberId.Value = memberId.ToString();

                // Change save button text to update
                btnSave.Text = "Update Member";

                // Switch to add tab
                ClientScript.RegisterStartupScript(this.GetType(), "switchTab", "document.querySelector('.tab[data-tab=\"add\"]').click();", true);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "error", "alert('Error loading member for edit: " + ex.Message.Replace("'", @"\'") + "');", true);
            }
        }

        private void DeleteMember(int memberId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // First check if the member has any active loans
                    using (SqlCommand cmd = new SqlCommand(@"
                        SELECT COUNT(*) FROM Loans 
                        WHERE MemberID = @MemberID AND ReturnDate IS NULL", con))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", memberId);
                        con.Open();

                        int activeLoans = Convert.ToInt32(cmd.ExecuteScalar());

                        if (activeLoans > 0)
                        {
                            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Cannot delete member with active loans. Please wait for all books to be returned.');", true);
                            return;
                        }
                    }

                    // Delete the member
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Members WHERE MemberID = @MemberID", con))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", memberId);
                        cmd.ExecuteNonQuery();
                    }

                    // Show success message
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Member deleted successfully!');", true);

                    // Refresh members list
                    LoadMembers();
                    LoadStatistics();
                }
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "error", "alert('Error deleting member: " + ex.Message.Replace("'", @"\'") + "');", true);
            }
        }

        private bool IsMemberCodeUnique(string memberCode, int? excludeMemberId = null)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT COUNT(*) FROM Members WHERE MemberCode = @MemberCode";
                    if (excludeMemberId.HasValue)
                        query += " AND MemberID != @MemberID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@MemberCode", memberCode);
                        if (excludeMemberId.HasValue)
                            cmd.Parameters.AddWithValue("@MemberID", excludeMemberId.Value);

                        con.Open();
                        int count = (int)cmd.ExecuteScalar();
                        return count == 0;
                    }
                }
            }
            catch
            {
                return false;
            }
        }

        private bool IsEmailUnique(string email, int? excludeMemberId = null)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT COUNT(*) FROM Members WHERE Email = @Email";
                    if (excludeMemberId.HasValue)
                        query += " AND MemberID != @MemberID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        if (excludeMemberId.HasValue)
                            cmd.Parameters.AddWithValue("@MemberID", excludeMemberId.Value);

                        con.Open();
                        int count = (int)cmd.ExecuteScalar();
                        return count == 0;
                    }
                }
            }
            catch
            {
                return false;
            }
        }
    }
}