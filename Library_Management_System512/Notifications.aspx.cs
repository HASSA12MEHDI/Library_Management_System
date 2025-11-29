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
    public partial class Notifications : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set default dates for filters
                txtDateFrom.Text = DateTime.Now.AddDays(-30).ToString("yyyy-MM-dd");
                txtDateTo.Text = DateTime.Now.ToString("yyyy-MM-dd");

                // Set default expiry date for new notification
                txtExpiryDate.Text = DateTime.Now.AddDays(7).ToString("yyyy-MM-dd");

                // Load members dropdown
                LoadMembers();

                // Load notifications
                LoadNotifications();
            }
            else
            {
                // Check if this is a delete postback
                if (Request.Form["__EVENTTARGET"] == rptNotifications.UniqueID &&
                    Request.Form["__EVENTARGUMENT"] != null &&
                    Request.Form["__EVENTARGUMENT"].ToString().StartsWith("Delete:"))
                {
                    string argument = Request.Form["__EVENTARGUMENT"].ToString();
                    int notificationId;
                    if (int.TryParse(argument.Substring(7), out notificationId))
                    {
                        DeleteNotification(notificationId);
                    }
                }
                // Check if this is a show postback
                else if (Request.Form["__EVENTTARGET"] == rptNotifications.UniqueID &&
                    Request.Form["__EVENTARGUMENT"] != null &&
                    Request.Form["__EVENTARGUMENT"].ToString().StartsWith("Show:"))
                {
                    string argument = Request.Form["__EVENTARGUMENT"].ToString();
                    int notificationId;
                    if (int.TryParse(argument.Substring(5), out notificationId))
                    {
                        ShowNotificationInForm(notificationId);
                    }
                }
            }
        }

        private void LoadMembers()
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT MemberID, FirstName + ' ' + LastName AS FullName, MemberCode FROM Members WHERE Status = 'Active' ORDER BY FullName", con))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            ddlMember.DataSource = dt;
                            ddlMember.DataTextField = "FullName";
                            ddlMember.DataValueField = "MemberID";
                            ddlMember.DataBind();

                            ddlMemberFilter.DataSource = dt;
                            ddlMemberFilter.DataTextField = "FullName";
                            ddlMemberFilter.DataValueField = "MemberID";
                            ddlMemberFilter.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the error or display a friendly message
                System.Diagnostics.Debug.WriteLine("Error loading members: " + ex.Message);
            }
        }

        private void LoadNotifications()
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT n.*, m.FirstName + ' ' + m.LastName AS MemberName, m.MemberCode 
                                        FROM Notifications n 
                                        INNER JOIN Members m ON n.MemberID = m.MemberID 
                                        WHERE 1=1";

                    // Add filters
                    if (!string.IsNullOrEmpty(ddlMemberFilter.SelectedValue))
                    {
                        query += " AND n.MemberID = @MemberID";
                    }

                    if (!string.IsNullOrEmpty(ddlTypeFilter.SelectedValue))
                    {
                        query += " AND n.NotificationType = @NotificationType";
                    }

                    if (!string.IsNullOrEmpty(ddlPriorityFilter.SelectedValue))
                    {
                        query += " AND n.Priority = @Priority";
                    }

                    if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
                    {
                        query += " AND n.IsRead = @IsRead";
                    }

                    if (!string.IsNullOrEmpty(txtDateFrom.Text))
                    {
                        query += " AND n.SentDate >= @DateFrom";
                    }

                    if (!string.IsNullOrEmpty(txtDateTo.Text))
                    {
                        query += " AND n.SentDate <= @DateTo";
                    }

                    query += " ORDER BY n.SentDate DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        // Add parameters
                        if (!string.IsNullOrEmpty(ddlMemberFilter.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@MemberID", ddlMemberFilter.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(ddlTypeFilter.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@NotificationType", ddlTypeFilter.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(ddlPriorityFilter.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@Priority", ddlPriorityFilter.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
                        {
                            cmd.Parameters.AddWithValue("@IsRead", ddlStatusFilter.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(txtDateFrom.Text))
                        {
                            cmd.Parameters.AddWithValue("@DateFrom", Convert.ToDateTime(txtDateFrom.Text));
                        }

                        if (!string.IsNullOrEmpty(txtDateTo.Text))
                        {
                            cmd.Parameters.AddWithValue("@DateTo", Convert.ToDateTime(txtDateTo.Text).AddDays(1).AddSeconds(-1));
                        }

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                rptNotifications.DataSource = dt;
                                rptNotifications.DataBind();
                                pnlEmpty.Visible = false;
                            }
                            else
                            {
                                rptNotifications.DataSource = null;
                                rptNotifications.DataBind();
                                pnlEmpty.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the error or display a friendly message
                System.Diagnostics.Debug.WriteLine("Error loading notifications: " + ex.Message);
            }
        }

        protected string GetMemberName(object memberId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT FirstName + ' ' + LastName AS FullName FROM Members WHERE MemberID = @MemberID", con))
                    {
                        cmd.Parameters.AddWithValue("@MemberID", memberId);
                        con.Open();

                        object result = cmd.ExecuteScalar();
                        return result != null ? result.ToString() : "Unknown Member";
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the error or display a friendly message
                System.Diagnostics.Debug.WriteLine("Error getting member name: " + ex.Message);
                return "Unknown Member";
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadNotifications();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlMemberFilter.SelectedIndex = 0;
            ddlTypeFilter.SelectedIndex = 0;
            ddlPriorityFilter.SelectedIndex = 0;
            ddlStatusFilter.SelectedIndex = 0;
            txtDateFrom.Text = DateTime.Now.AddDays(-30).ToString("yyyy-MM-dd");
            txtDateTo.Text = DateTime.Now.ToString("yyyy-MM-dd");

            LoadNotifications();
        }

        protected void btnCreate_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        string query;

                        // Check if we're updating or creating
                        if (ViewState["NotificationID"] != null)
                        {
                            // Update existing notification
                            query = @"UPDATE Notifications 
                                     SET MemberID = @MemberID, 
                                         NotificationType = @NotificationType, 
                                         Title = @Title, 
                                         Message = @Message, 
                                         ExpiryDate = @ExpiryDate, 
                                         Priority = @Priority 
                                     WHERE NotificationID = @NotificationID";
                        }
                        else
                        {
                            // Create new notification
                            query = @"INSERT INTO Notifications 
                                     (MemberID, NotificationType, Title, Message, IsRead, SentDate, ReadDate, ExpiryDate, Priority) 
                                     VALUES (@MemberID, @NotificationType, @Title, @Message, @IsRead, @SentDate, @ReadDate, @ExpiryDate, @Priority)";
                        }

                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@MemberID", ddlMember.SelectedValue);
                            cmd.Parameters.AddWithValue("@NotificationType", ddlNotificationType.SelectedValue);
                            cmd.Parameters.AddWithValue("@Title", txtTitle.Text);
                            cmd.Parameters.AddWithValue("@Message", txtMessage.Text);
                            cmd.Parameters.AddWithValue("@ExpiryDate", Convert.ToDateTime(txtExpiryDate.Text));
                            cmd.Parameters.AddWithValue("@Priority", ddlPriority.SelectedValue);

                            if (ViewState["NotificationID"] != null)
                            {
                                // Update parameters
                                cmd.Parameters.AddWithValue("@NotificationID", ViewState["NotificationID"]);
                            }
                            else
                            {
                                // Insert parameters
                                cmd.Parameters.AddWithValue("@IsRead", false);
                                cmd.Parameters.AddWithValue("@SentDate", DateTime.Now);
                                cmd.Parameters.AddWithValue("@ReadDate", DBNull.Value);
                            }

                            con.Open();
                            cmd.ExecuteNonQuery();

                            // Clear form
                            ClearForm();

                            // Show success message
                            string action = ViewState["NotificationID"] != null ? "updated" : "created";
                            ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('Notification {action} successfully!');", true);

                            // Set active tab to list and refresh
                            hfActiveTab.Value = "list";
                            LoadNotifications();
                        }
                    }
                }
                catch (Exception ex)
                {
                    // Log the error or display a friendly message
                    System.Diagnostics.Debug.WriteLine("Error creating/updating notification: " + ex.Message);
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Error saving notification. Please try again.');", true);
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();

            // Set active tab to list
            hfActiveTab.Value = "list";
        }

        private void ClearForm()
        {
            ddlMember.SelectedIndex = 0;
            ddlNotificationType.SelectedIndex = 0;
            txtTitle.Text = "";
            txtMessage.Text = "";
            ddlPriority.SelectedIndex = 0;
            txtExpiryDate.Text = DateTime.Now.AddDays(7).ToString("yyyy-MM-dd");

            // Reset button text and clear ViewState
            btnCreate.Text = "Create Notification";
            ViewState["NotificationID"] = null;
        }

        protected void rptNotifications_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                int notificationId = Convert.ToInt32(e.CommandArgument);
                ShowNotificationDetails(notificationId);
            }
            else if (e.CommandName == "Edit")
            {
                int notificationId = Convert.ToInt32(e.CommandArgument);
                LoadNotificationForEdit(notificationId);
            }
            else if (e.CommandName == "Delete")
            {
                int notificationId = Convert.ToInt32(e.CommandArgument);
                DeleteNotification(notificationId);
            }
            else if (e.CommandName == "Show")
            {
                int notificationId = Convert.ToInt32(e.CommandArgument);
                ShowNotificationInForm(notificationId);
            }
        }

        private void ShowNotificationDetails(int notificationId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(@"SELECT n.*, m.FirstName + ' ' + m.LastName AS MemberName, m.MemberCode, m.Email 
                                                        FROM Notifications n 
                                                        INNER JOIN Members m ON n.MemberID = m.MemberID 
                                                        WHERE n.NotificationID = @NotificationID", con))
                    {
                        cmd.Parameters.AddWithValue("@NotificationID", notificationId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string title = reader["Title"].ToString();
                                string memberName = reader["MemberName"].ToString();
                                string memberCode = reader["MemberCode"].ToString();
                                string email = reader["Email"].ToString();
                                string notificationType = reader["NotificationType"].ToString();
                                string priority = reader["Priority"].ToString();
                                string status = Convert.ToBoolean(reader["IsRead"]) ? "Read" : "Unread";
                                string sentDate = Convert.ToDateTime(reader["SentDate"]).ToString("yyyy-MM-dd HH:mm");
                                string readDate = "";

                                if (reader["ReadDate"] != DBNull.Value)
                                {
                                    readDate = Convert.ToDateTime(reader["ReadDate"]).ToString("yyyy-MM-dd HH:mm");
                                }

                                string expiryDate = Convert.ToDateTime(reader["ExpiryDate"]).ToString("yyyy-MM-dd");
                                string message = reader["Message"].ToString();

                                string content = $@"
                                    <div class='notification-details'>
                                        <div class='detail-row'>
                                            <strong>Member:</strong> {memberName} ({memberCode})
                                        </div>
                                        <div class='detail-row'>
                                            <strong>Email:</strong> {email}
                                        </div>
                                        <div class='detail-row'>
                                            <strong>Type:</strong> {notificationType}
                                        </div>
                                        <div class='detail-row'>
                                            <strong>Priority:</strong> {priority}
                                        </div>
                                        <div class='detail-row'>
                                            <strong>Status:</strong> {status}
                                        </div>
                                        <div class='detail-row'>
                                            <strong>Sent Date:</strong> {sentDate}
                                        </div>
                                        {(!string.IsNullOrEmpty(readDate) ? $"<div class='detail-row'><strong>Read Date:</strong> {readDate}</div>" : "")}
                                        <div class='detail-row'>
                                            <strong>Expiry Date:</strong> {expiryDate}
                                        </div>
                                        <div class='detail-row' style='margin-top: 15px;'>
                                            <strong>Message:</strong>
                                        </div>
                                        <div class='detail-message'>
                                            {message}
                                        </div>
                                    </div>";

                                ClientScript.RegisterStartupScript(this.GetType(), "showModal", $"openNotificationModal('{title}', `{content}`);", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the error or display a friendly message
                System.Diagnostics.Debug.WriteLine("Error showing notification details: " + ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Error loading notification details.');", true);
            }
        }

        private void LoadNotificationForEdit(int notificationId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM Notifications WHERE NotificationID = @NotificationID", con))
                    {
                        cmd.Parameters.AddWithValue("@NotificationID", notificationId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Set active tab to create
                                hfActiveTab.Value = "create";

                                // Populate form fields
                                ddlMember.SelectedValue = reader["MemberID"].ToString();
                                ddlNotificationType.SelectedValue = reader["NotificationType"].ToString();
                                txtTitle.Text = reader["Title"].ToString();
                                txtMessage.Text = reader["Message"].ToString();
                                ddlPriority.SelectedValue = reader["Priority"].ToString();
                                txtExpiryDate.Text = Convert.ToDateTime(reader["ExpiryDate"]).ToString("yyyy-MM-dd");

                                // Change button text to Update
                                btnCreate.Text = "Update Notification";

                                // Store notification ID in viewstate for update operation
                                ViewState["NotificationID"] = notificationId;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the error or display a friendly message
                System.Diagnostics.Debug.WriteLine("Error loading notification for edit: " + ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Error loading notification for editing.');", true);
            }
        }

        private void ShowNotificationInForm(int notificationId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(@"SELECT n.*, m.FirstName + ' ' + m.LastName AS MemberName, m.MemberCode, m.Email 
                                                        FROM Notifications n 
                                                        INNER JOIN Members m ON n.MemberID = m.MemberID 
                                                        WHERE n.NotificationID = @NotificationID", con))
                    {
                        cmd.Parameters.AddWithValue("@NotificationID", notificationId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Set active tab to create
                                hfActiveTab.Value = "create";

                                // Populate form fields
                                ddlMember.SelectedValue = reader["MemberID"].ToString();
                                ddlNotificationType.SelectedValue = reader["NotificationType"].ToString();
                                txtTitle.Text = reader["Title"].ToString();
                                txtMessage.Text = reader["Message"].ToString();
                                ddlPriority.SelectedValue = reader["Priority"].ToString();
                                txtExpiryDate.Text = Convert.ToDateTime(reader["ExpiryDate"]).ToString("yyyy-MM-dd");

                                // Store notification ID in viewstate for update operation
                                ViewState["NotificationID"] = notificationId;

                                // Show success message
                                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Notification loaded successfully!');", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the error or display a friendly message
                System.Diagnostics.Debug.WriteLine("Error loading notification for show: " + ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Error loading notification for show.');", true);
            }
        }

        private void DeleteNotification(int notificationId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Notifications WHERE NotificationID = @NotificationID", con))
                    {
                        cmd.Parameters.AddWithValue("@NotificationID", notificationId);
                        con.Open();
                        cmd.ExecuteNonQuery();

                        // Show success message
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Notification deleted successfully!');", true);

                        // Refresh notifications list
                        LoadNotifications();
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the error or display a friendly message
                System.Diagnostics.Debug.WriteLine("Error deleting notification: " + ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Error deleting notification. Please try again.');", true);
            }
        }

        protected void btnUseTemplate1_Click(object sender, EventArgs e)
        {
            UseTemplate("Due Date", "Book Return Due Soon", "This is a reminder that your borrowed book is due for return soon. Please return it by the due date to avoid any late fees.", "High");
        }

        protected void btnUseTemplate2_Click(object sender, EventArgs e)
        {
            UseTemplate("Reminder", "Reserved Book Available", "Good news! The book you reserved is now available for pickup. Please collect it within 3 days, otherwise the reservation will be cancelled.", "Normal");
        }

        protected void btnUseTemplate3_Click(object sender, EventArgs e)
        {
            UseTemplate("System", "Membership Expiry", "Your library membership will expire soon. Please renew your membership to continue enjoying our services.", "Normal");
        }

        protected void btnUseTemplate4_Click(object sender, EventArgs e)
        {
            UseTemplate("Promotion", "New Books Available", "Check out our latest collection of books! We've added new titles in various categories that you might find interesting.", "Low");
        }

        private void UseTemplate(string type, string title, string message, string priority)
        {
            // Set active tab to create
            hfActiveTab.Value = "create";

            // Populate form fields with template values
            ddlNotificationType.SelectedValue = type;
            txtTitle.Text = title;
            txtMessage.Text = message;
            ddlPriority.SelectedValue = priority;
        }
    }
}