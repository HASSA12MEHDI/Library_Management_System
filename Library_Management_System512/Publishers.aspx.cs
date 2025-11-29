using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Library_Management_System512
{
    public partial class Publishers : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPublishers();
            }
        }

        private void LoadPublishers(string searchTerm = "")
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT PublisherID, PublisherName, ContactPerson, Email, PhoneNumber, Address, Website, EstablishedYear FROM Publishers";

                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        query += " WHERE PublisherName LIKE @SearchTerm OR ContactPerson LIKE @SearchTerm OR Email LIKE @SearchTerm";
                    }

                    query += " ORDER BY PublisherName";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        if (!string.IsNullOrEmpty(searchTerm))
                        {
                            cmd.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");
                        }

                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                pnlPublishersList.Visible = true;
                                pnlEmptyPublishers.Visible = false;
                                rptPublishers.DataSource = dt;
                                rptPublishers.DataBind();
                            }
                            else
                            {
                                pnlPublishersList.Visible = false;
                                pnlEmptyPublishers.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load publishers: " + ex.Message, "error");
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadPublishers(txtSearchPublishers.Text.Trim());
        }

        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearchPublishers.Text = string.Empty;
            LoadPublishers();
        }

        protected void btnSavePublisher_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(txtPublisherName.Text) ||
                    string.IsNullOrWhiteSpace(txtContactPerson.Text) ||
                    string.IsNullOrWhiteSpace(txtEmail.Text))
                {
                    ShowNotification("Validation Error", "Please fill in all required fields.", "warning");
                    return;
                }

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query;

                    // Check if we're updating or inserting
                    if (ViewState["PublisherID"] != null)
                    {
                        // UPDATE existing publisher
                        query = @"UPDATE Publishers 
                         SET PublisherName = @PublisherName, 
                             ContactPerson = @ContactPerson, 
                             Email = @Email, 
                             PhoneNumber = @PhoneNumber, 
                             Address = @Address, 
                             Website = @Website, 
                             EstablishedYear = @EstablishedYear,
                             UpdatedDate = GETDATE()
                         WHERE PublisherID = @PublisherID";
                    }
                    else
                    {
                        // INSERT new publisher
                        query = @"INSERT INTO Publishers 
                         (PublisherName, ContactPerson, Email, PhoneNumber, Address, Website, EstablishedYear, CreatedDate, UpdatedDate) 
                         VALUES 
                         (@PublisherName, @ContactPerson, @Email, @PhoneNumber, @Address, @Website, @EstablishedYear, GETDATE(), GETDATE())";
                    }

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@PublisherName", txtPublisherName.Text.Trim());
                        cmd.Parameters.AddWithValue("@ContactPerson", txtContactPerson.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text.Trim());
                        cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                        cmd.Parameters.AddWithValue("@Website", txtWebsite.Text.Trim());

                        if (int.TryParse(txtEstablishedYear.Text, out int year))
                        {
                            cmd.Parameters.AddWithValue("@EstablishedYear", year);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@EstablishedYear", DBNull.Value);
                        }

                        // Add PublisherID parameter only for UPDATE
                        if (ViewState["PublisherID"] != null)
                        {
                            cmd.Parameters.AddWithValue("@PublisherID", ViewState["PublisherID"]);
                        }

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                string message = ViewState["PublisherID"] != null ? "Publisher updated successfully." : "Publisher added successfully.";
                ShowNotification("Success", message, "success");

                // Clear form and ViewState
                ClearForm();
                ViewState["PublisherID"] = null;
                btnSavePublisher.Text = "Save Publisher"; // Reset button text

                // Reload the publishers list
                LoadPublishers();

                // Switch back to list tab
                ScriptManager.RegisterStartupScript(this, GetType(), "switchToList", "showTab('list-tab');", true);
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to save publisher: " + ex.Message, "error");
            }
        }
        protected void btnClearForm_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            txtPublisherName.Text = string.Empty;
            txtContactPerson.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtPhoneNumber.Text = string.Empty;
            txtAddress.Text = string.Empty;
            txtWebsite.Text = string.Empty;
            txtEstablishedYear.Text = string.Empty;

            // Reset button text and clear ViewState
            btnSavePublisher.Text = "Save Publisher";
            ViewState["PublisherID"] = null;
        }

        protected void rptPublishers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "EditPublisher")
            {
                int publisherId = Convert.ToInt32(e.CommandArgument);
                LoadPublisherForEdit(publisherId);

                // Switch to add/edit tab
                ScriptManager.RegisterStartupScript(this, GetType(), "switchTab", "showTab('add-tab');", true);
            }
            else if (e.CommandName == "DeletePublisher")
            {
                int publisherId = Convert.ToInt32(e.CommandArgument);
                DeletePublisher(publisherId);
            }
        }

        private void LoadPublisherForEdit(int publisherId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Publishers WHERE PublisherID = @PublisherID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@PublisherID", publisherId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtPublisherName.Text = reader["PublisherName"].ToString();
                                txtContactPerson.Text = reader["ContactPerson"].ToString();
                                txtEmail.Text = reader["Email"].ToString();
                                txtPhoneNumber.Text = reader["PhoneNumber"].ToString();
                                txtAddress.Text = reader["Address"].ToString();
                                txtWebsite.Text = reader["Website"].ToString();
                                txtEstablishedYear.Text = reader["EstablishedYear"].ToString();

                                // Store publisher ID in both ViewState and HiddenField
                                ViewState["PublisherID"] = publisherId;
                                hfPublisherID.Value = publisherId.ToString();

                                // Change button text to indicate update mode
                                btnSavePublisher.Text = "Update Publisher";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load publisher details: " + ex.Message, "error");
            }
        }
        private void DeletePublisher(int publisherId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Check if publisher has any books
                    string checkQuery = "SELECT COUNT(*) FROM Books WHERE PublisherID = @PublisherID";

                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.AddWithValue("@PublisherID", publisherId);
                        con.Open();

                        int bookCount = Convert.ToInt32(checkCmd.ExecuteScalar());

                        if (bookCount > 0)
                        {
                            ShowNotification("Cannot Delete", "This publisher has " + bookCount + " books associated with it. Cannot delete.", "warning");
                            return;
                        }

                        // Delete the publisher
                        string deleteQuery = "DELETE FROM Publishers WHERE PublisherID = @PublisherID";

                        using (SqlCommand deleteCmd = new SqlCommand(deleteQuery, con))
                        {
                            deleteCmd.Parameters.AddWithValue("@PublisherID", publisherId);
                            deleteCmd.ExecuteNonQuery();

                            ShowNotification("Success", "Publisher deleted successfully.", "success");
                            LoadPublishers();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to delete publisher: " + ex.Message, "error");
            }
        }

        protected void btnCloseNotification_Click(object sender, EventArgs e)
        {
            pnlNotification.Visible = false;
        }

        private void ShowNotification(string title, string message, string type)
        {
            notificationTitle.InnerText = title;
            notificationMessage.InnerText = message;

            // Set icon based on type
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

            pnlNotification.Visible = true;
        }

        [WebMethod]
        public static List<BookCount> GetBookCounts(List<int> publisherIds)
        {
            List<BookCount> bookCounts = new List<BookCount>();
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Create a comma-separated list of publisher IDs for the IN clause
                    string ids = string.Join(",", publisherIds);

                    string query = $"SELECT PublisherID, COUNT(*) AS BookCount FROM Books WHERE PublisherID IN ({ids}) GROUP BY PublisherID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                bookCounts.Add(new BookCount
                                {
                                    PublisherId = Convert.ToInt32(reader["PublisherID"]),
                                    Books = Convert.ToInt32(reader["BookCount"])
                                });
                            }
                        }
                    }
                }

                // Add publishers with 0 books
                foreach (int id in publisherIds)
                {
                    if (!bookCounts.Any(bc => bc.PublisherId == id))
                    {
                        bookCounts.Add(new BookCount
                        {
                            PublisherId = id,
                            Books = 0
                        });
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                System.Diagnostics.Debug.WriteLine("Error getting book counts: " + ex.Message);
            }

            return bookCounts;
        }

        [WebMethod]
        public static PublisherDetails GetPublisherDetails(int publisherId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;
            PublisherDetails publisher = new PublisherDetails();

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT p.*, COUNT(b.BookID) AS BookCount 
                                   FROM Publishers p 
                                   LEFT JOIN Books b ON p.PublisherID = b.PublisherID 
                                   WHERE p.PublisherID = @PublisherID 
                                   GROUP BY p.PublisherID, p.PublisherName, p.ContactPerson, p.Email, 
                                   p.PhoneNumber, p.Address, p.Website, p.EstablishedYear, p.CreatedDate, p.UpdatedDate";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@PublisherID", publisherId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                publisher.PublisherId = Convert.ToInt32(reader["PublisherID"]);
                                publisher.PublisherName = reader["PublisherName"].ToString();
                                publisher.ContactPerson = reader["ContactPerson"].ToString();
                                publisher.Email = reader["Email"].ToString();
                                publisher.PhoneNumber = reader["PhoneNumber"].ToString();
                                publisher.Address = reader["Address"].ToString();
                                publisher.Website = reader["Website"].ToString();
                                publisher.EstablishedYear = reader["EstablishedYear"].ToString();
                                publisher.BookCount = Convert.ToInt32(reader["BookCount"]);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                System.Diagnostics.Debug.WriteLine("Error getting publisher details: " + ex.Message);
            }

            return publisher;
        }
    }

    public class BookCount
    {
        public int PublisherId { get; set; }
        public int Books { get; set; }
    }

    public class PublisherDetails
    {
        public int PublisherId { get; set; }
        public string PublisherName { get; set; }
        public string ContactPerson { get; set; }
        public string Email { get; set; }
        public string PhoneNumber { get; set; }
        public string Address { get; set; }
        public string Website { get; set; }
        public string EstablishedYear { get; set; }
        public int BookCount { get; set; }
    }
}