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
    public partial class Authors : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAuthors();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadAuthors();
        }

        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearchAuthors.Text = "";
            LoadAuthors();
        }

        protected void btnSaveAuthor_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtFirstName.Text) || string.IsNullOrEmpty(txtLastName.Text))
            {
                ShowNotification("Error", "Please enter both first name and last name", "error");
                return;
            }

            if (string.IsNullOrEmpty(txtEmail.Text))
            {
                ShowNotification("Error", "Please enter an email address", "error");
                return;
            }

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    string query = @"INSERT INTO Authors (FirstName, LastName, Email, Nationality, 
                                     DateOfBirth, DateOfDeath, Biography, Website, CreatedDate, UpdatedDate) 
                                     VALUES (@FirstName, @LastName, @Email, @Nationality, 
                                     @DateOfBirth, @DateOfDeath, @Biography, @Website, GETDATE(), GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text);
                        cmd.Parameters.AddWithValue("@LastName", txtLastName.Text);
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                        cmd.Parameters.AddWithValue("@Nationality", txtNationality.Text);
                        cmd.Parameters.AddWithValue("@DateOfBirth", Convert.ToDateTime(txtDateOfBirth.Text));

                        if (string.IsNullOrEmpty(txtDateOfDeath.Text))
                        {
                            cmd.Parameters.AddWithValue("@DateOfDeath", DBNull.Value);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@DateOfDeath", Convert.ToDateTime(txtDateOfDeath.Text));
                        }

                        cmd.Parameters.AddWithValue("@Biography", txtBiography.Text);
                        cmd.Parameters.AddWithValue("@Website", txtWebsite.Text);

                        cmd.ExecuteNonQuery();
                    }
                }

                ShowNotification("Success", "Author added successfully", "success");
                ClearForm();
                LoadAuthors();
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while adding the author: " + ex.Message, "error");
            }
        }

        protected void btnClearForm_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void rptAuthors_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetails")
            {
                int authorId = Convert.ToInt32(e.CommandArgument);
                // Show author details in a modal
                ScriptManager.RegisterStartupScript(this, GetType(), "ShowAuthorDetails",
                    $"showAuthorDetails({authorId});", true);
            }
            else if (e.CommandName == "Edit")
            {
                int authorId = Convert.ToInt32(e.CommandArgument);
                // Load author details into form for editing
                LoadAuthorForEdit(authorId);

                // Switch to add/edit tab
                ScriptManager.RegisterStartupScript(this, GetType(), "SwitchToAddTab",
                    "showTab('add-tab');", true);
            }
            else if (e.CommandName == "Delete")
            {
                int authorId = Convert.ToInt32(e.CommandArgument);
                DeleteAuthor(authorId);
            }
        }

        protected void btnCloseNotification_Click(object sender, EventArgs e)
        {
            pnlNotification.Visible = false;
        }

        #region Helper Methods

        private void LoadAuthors()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT a.AuthorID, a.FirstName, a.LastName, a.Email, a.Nationality, 
                                    a.DateOfBirth, a.DateOfDeath, a.Biography, a.Website, a.CreatedDate
                                    FROM Authors a";

                    // Add search filter if provided
                    if (!string.IsNullOrEmpty(txtSearchAuthors.Text))
                    {
                        query += @" WHERE a.FirstName LIKE @Search OR a.LastName LIKE @Search 
                                         OR a.Email LIKE @Search OR a.Nationality LIKE @Search";
                    }

                    query += " ORDER BY a.LastName, a.FirstName";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        if (!string.IsNullOrEmpty(txtSearchAuthors.Text))
                        {
                            cmd.Parameters.AddWithValue("@Search", "%" + txtSearchAuthors.Text + "%");
                        }

                        connection.Open();

                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                rptAuthors.DataSource = dt;
                                rptAuthors.DataBind();
                                pnlAuthorsList.Visible = true;
                                pnlEmptyAuthors.Visible = false;
                            }
                            else
                            {
                                rptAuthors.DataSource = null;
                                rptAuthors.DataBind();
                                pnlAuthorsList.Visible = false;
                                pnlEmptyAuthors.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while loading authors: " + ex.Message, "error");
            }
        }

        private void LoadAuthorForEdit(int authorId)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Authors WHERE AuthorID = @AuthorID";

                    using (SqlCommand cmd = new SqlCommand(query, connection))
                    {
                        cmd.Parameters.AddWithValue("@AuthorID", authorId);
                        connection.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtFirstName.Text = reader["FirstName"].ToString();
                                txtLastName.Text = reader["LastName"].ToString();
                                txtEmail.Text = reader["Email"].ToString();
                                txtNationality.Text = reader["Nationality"].ToString();
                                txtDateOfBirth.Text = Convert.ToDateTime(reader["DateOfBirth"]).ToString("yyyy-MM-dd");

                                if (reader["DateOfDeath"] != DBNull.Value)
                                {
                                    txtDateOfDeath.Text = Convert.ToDateTime(reader["DateOfDeath"]).ToString("yyyy-MM-dd");
                                }
                                else
                                {
                                    txtDateOfDeath.Text = "";
                                }

                                txtBiography.Text = reader["Biography"].ToString();
                                txtWebsite.Text = reader["Website"].ToString();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while loading author details: " + ex.Message, "error");
            }
        }

        private void DeleteAuthor(int authorId)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    // Check if author has associated books
                    string checkQuery = "SELECT COUNT(*) FROM BookAuthors WHERE AuthorID = @AuthorID";

                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, connection))
                    {
                        checkCmd.Parameters.AddWithValue("@AuthorID", authorId);
                        int bookCount = (int)checkCmd.ExecuteScalar();

                        if (bookCount > 0)
                        {
                            ShowNotification("Error", "Cannot delete author. This author is associated with one or more books.", "error");
                            return;
                        }
                    }

                    // Delete author
                    string deleteQuery = "DELETE FROM Authors WHERE AuthorID = @AuthorID";

                    using (SqlCommand deleteCmd = new SqlCommand(deleteQuery, connection))
                    {
                        deleteCmd.Parameters.AddWithValue("@AuthorID", authorId);
                        deleteCmd.ExecuteNonQuery();
                    }
                }

                ShowNotification("Success", "Author deleted successfully", "success");
                LoadAuthors();
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "An error occurred while deleting the author: " + ex.Message, "error");
            }
        }

        private void ClearForm()
        {
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtEmail.Text = "";
            txtNationality.Text = "";
            txtDateOfBirth.Text = "";
            txtDateOfDeath.Text = "";
            txtBiography.Text = "";
            txtWebsite.Text = "";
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

        #endregion
    }
}