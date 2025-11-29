using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace Library_Management_System512
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                pnlAlert.Visible = false;
                LoadUserProfile();
            }
        }

        private void LoadUserProfile()
        {
            int staffId = Convert.ToInt32(Session["UserID"]);

            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // UPDATED: Removed Notes column from query
                    string query = @"SELECT StaffID, StaffCode, FirstName, LastName, Email, PhoneNumber, 
                                            Address, DateOfBirth, Gender, Position, Department, 
                                            HireDate, Salary, Status, Username, ProfilePicture
                                     FROM Staff 
                                     WHERE StaffID = @StaffID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StaffID", staffId);

                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Personal Information
                                txtFirstName.Text = reader["FirstName"].ToString();
                                txtLastName.Text = reader["LastName"].ToString();
                                txtEmail.Text = reader["Email"].ToString();
                                txtPhone.Text = reader["PhoneNumber"].ToString();
                                txtAddress.Text = reader["Address"].ToString();

                                if (reader["DateOfBirth"] != DBNull.Value)
                                {
                                    DateTime dob = Convert.ToDateTime(reader["DateOfBirth"]);
                                    txtDateOfBirth.Text = dob.ToString("yyyy-MM-dd");
                                }

                                ddlGender.SelectedValue = reader["Gender"].ToString();

                                // Account Information
                                txtUsername.Text = reader["Username"].ToString();
                                txtStaffCode.Text = reader["StaffCode"].ToString();
                                txtPosition.Text = reader["Position"].ToString();
                                txtDepartment.Text = reader["Department"].ToString();

                                if (reader["HireDate"] != DBNull.Value)
                                {
                                    DateTime hireDate = Convert.ToDateTime(reader["HireDate"]);
                                    txtHireDate.Text = hireDate.ToString("yyyy-MM-dd");
                                    lblMemberSince.InnerText = hireDate.Year.ToString();
                                }

                                txtStatus.Text = reader["Status"].ToString();

                                // UPDATED: Remove Notes reference since column doesn't exist
                                // txtNotes.Text = reader["Notes"] != DBNull.Value ? reader["Notes"].ToString() : "";

                                // Profile Display
                                lblProfileName.InnerText = reader["FirstName"] + " " + reader["LastName"];
                                lblProfilePosition.InnerText = reader["Position"].ToString();
                                lblStaffCode.InnerText = reader["StaffCode"].ToString();

                                // Profile Picture
                                string profilePicture = "";
                                if (reader["ProfilePicture"] != DBNull.Value)
                                {
                                    profilePicture = reader["ProfilePicture"].ToString();
                                }

                                SetProfilePicture(profilePicture, reader["FirstName"] + " " + reader["LastName"]);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading profile: " + ex.Message, "error");
                System.Diagnostics.Debug.WriteLine("Load profile error: " + ex.Message);
            }
        }

        private void SetProfilePicture(string profilePicture, string fullName)
        {
            if (!string.IsNullOrEmpty(profilePicture) && profilePicture.Trim() != "" &&
                !profilePicture.Equals("NULL", StringComparison.OrdinalIgnoreCase))
            {
                string cleanPath = profilePicture.Trim();
                if (cleanPath.StartsWith("~/"))
                {
                    cleanPath = cleanPath.Substring(2);
                }

                string resolvedPath = ResolveUrl("~/" + cleanPath);
                string physicalPath = Server.MapPath(resolvedPath);

                if (File.Exists(physicalPath))
                {
                    profileAvatarLarge.InnerHtml = $"<img src='{resolvedPath}' alt='Profile Picture' />";
                    profileAvatarLarge.Attributes["class"] = "profile-avatar-large has-image";
                }
                else
                {
                    SetInitialsAvatar(fullName);
                }
            }
            else
            {
                SetInitialsAvatar(fullName);
            }
        }

        private void SetInitialsAvatar(string fullName)
        {
            string[] nameParts = fullName.Split(' ');
            string initials = "";
            if (nameParts.Length >= 2)
            {
                initials = nameParts[0].Substring(0, 1) + nameParts[nameParts.Length - 1].Substring(0, 1);
            }
            else if (nameParts.Length == 1)
            {
                initials = nameParts[0].Length > 1 ? nameParts[0].Substring(0, 2) : nameParts[0].Substring(0, 1);
            }

            profileAvatarLarge.InnerHtml = initials.ToUpper();
            profileAvatarLarge.Attributes["class"] = "profile-avatar-large";
        }

        protected void btnUpdatePersonal_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int staffId = Convert.ToInt32(Session["UserID"]);

            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"UPDATE Staff SET 
                                    FirstName = @FirstName,
                                    LastName = @LastName,
                                    Email = @Email,
                                    PhoneNumber = @PhoneNumber,
                                    Address = @Address,
                                    DateOfBirth = @DateOfBirth,
                                    Gender = @Gender,
                                    UpdatedDate = GETDATE()
                                    WHERE StaffID = @StaffID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
                        cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@PhoneNumber", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                        cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue);
                        cmd.Parameters.AddWithValue("@StaffID", staffId);

                        if (!string.IsNullOrEmpty(txtDateOfBirth.Text))
                        {
                            cmd.Parameters.AddWithValue("@DateOfBirth", Convert.ToDateTime(txtDateOfBirth.Text));
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@DateOfBirth", DBNull.Value);
                        }

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            // Update session
                            Session["FullName"] = txtFirstName.Text.Trim() + " " + txtLastName.Text.Trim();
                            Session["FirstName"] = txtFirstName.Text.Trim();
                            Session["LastName"] = txtLastName.Text.Trim();
                            Session["Email"] = txtEmail.Text.Trim();

                            ShowAlert("Personal information updated successfully!", "success");
                            LoadUserProfile(); // Reload to show changes
                        }
                        else
                        {
                            ShowAlert("Failed to update personal information.", "error");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error updating personal information: " + ex.Message, "error");
                System.Diagnostics.Debug.WriteLine("Update personal info error: " + ex.Message);
            }
        }

        protected void btnUpdateAccount_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int staffId = Convert.ToInt32(Session["UserID"]);

            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // UPDATED: Removed Notes from update query
                    string query = @"UPDATE Staff SET 
                                    Username = @Username,
                                    UpdatedDate = GETDATE()
                                    WHERE StaffID = @StaffID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim());
                        cmd.Parameters.AddWithValue("@StaffID", staffId);

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            Session["Username"] = txtUsername.Text.Trim();
                            ShowAlert("Account information updated successfully!", "success");
                        }
                        else
                        {
                            ShowAlert("Failed to update account information.", "error");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error updating account information: " + ex.Message, "error");
                System.Diagnostics.Debug.WriteLine("Update account info error: " + ex.Message);
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            string currentPassword = txtCurrentPassword.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmNewPassword.Text.Trim();

            if (string.IsNullOrEmpty(currentPassword) || string.IsNullOrEmpty(newPassword) || string.IsNullOrEmpty(confirmPassword))
            {
                ShowAlert("Please fill in all password fields.", "error");
                return;
            }

            if (newPassword != confirmPassword)
            {
                ShowAlert("New passwords do not match.", "error");
                return;
            }

            if (newPassword.Length < 8)
            {
                ShowAlert("New password must be at least 8 characters long.", "error");
                return;
            }

            int staffId = Convert.ToInt32(Session["UserID"]);

            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                // First verify current password
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string verifyQuery = "SELECT Password FROM Staff WHERE StaffID = @StaffID";
                    using (SqlCommand verifyCmd = new SqlCommand(verifyQuery, con))
                    {
                        verifyCmd.Parameters.AddWithValue("@StaffID", staffId);
                        con.Open();
                        string dbPassword = verifyCmd.ExecuteScalar()?.ToString();

                        if (dbPassword != currentPassword)
                        {
                            ShowAlert("Current password is incorrect.", "error");
                            return;
                        }
                    }
                }

                // Update password
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string updateQuery = "UPDATE Staff SET Password = @NewPassword, UpdatedDate = GETDATE() WHERE StaffID = @StaffID";
                    using (SqlCommand updateCmd = new SqlCommand(updateQuery, con))
                    {
                        updateCmd.Parameters.AddWithValue("@NewPassword", newPassword); // In real app, hash this
                        updateCmd.Parameters.AddWithValue("@StaffID", staffId);

                        con.Open();
                        int rowsAffected = updateCmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            // Clear password fields
                            txtCurrentPassword.Text = "";
                            txtNewPassword.Text = "";
                            txtConfirmNewPassword.Text = "";

                            ShowAlert("Password changed successfully!", "success");

                            if (chkLogoutOtherDevices.Checked)
                            {
                                // In real app, you would invalidate other sessions here
                                System.Diagnostics.Debug.WriteLine("Other devices logged out for staff ID: " + staffId);
                            }
                        }
                        else
                        {
                            ShowAlert("Failed to change password.", "error");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error changing password: " + ex.Message, "error");
                System.Diagnostics.Debug.WriteLine("Change password error: " + ex.Message);
            }
        }

        protected void btnUploadPhoto_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!fileProfilePicture.HasFile)
            {
                ShowAlert("Please select a file to upload.", "error");
                return;
            }

            string fileName = fileProfilePicture.FileName;
            string fileExtension = Path.GetExtension(fileName).ToLower();

            if (fileExtension != ".jpg" && fileExtension != ".jpeg" && fileExtension != ".png" && fileExtension != ".gif")
            {
                ShowAlert("Please select a valid image file (JPG, JPEG, PNG, GIF).", "error");
                return;
            }

            if (fileProfilePicture.PostedFile.ContentLength > 5242880) // 5MB
            {
                ShowAlert("File size must be less than 5MB.", "error");
                return;
            }

            int staffId = Convert.ToInt32(Session["UserID"]);

            try
            {
                // Create directory if it doesn't exist
                string uploadDir = Server.MapPath("~/Images/Staff/");
                if (!Directory.Exists(uploadDir))
                {
                    Directory.CreateDirectory(uploadDir);
                }

                // Generate unique filename
                string newFileName = $"staff_{DateTime.Now:yyyyMMddHHmmss}_{staffId}{fileExtension}";
                string filePath = Path.Combine(uploadDir, newFileName);

                // Save file
                fileProfilePicture.SaveAs(filePath);

                // Update database with relative path
                string relativePath = $"~/Images/Staff/{newFileName}";

                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "UPDATE Staff SET ProfilePicture = @ProfilePicture, UpdatedDate = GETDATE() WHERE StaffID = @StaffID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@ProfilePicture", relativePath);
                        cmd.Parameters.AddWithValue("@StaffID", staffId);

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            Session["ProfilePicture"] = relativePath;
                            ShowAlert("Profile picture updated successfully!", "success");
                            LoadUserProfile(); // Reload to show new picture
                        }
                        else
                        {
                            ShowAlert("Failed to update profile picture.", "error");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error uploading profile picture: " + ex.Message, "error");
                System.Diagnostics.Debug.WriteLine("Upload profile picture error: " + ex.Message);
            }
        }

        protected void btnDeactivate_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int staffId = Convert.ToInt32(Session["UserID"]);

            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "UPDATE Staff SET Status = 'Inactive', UpdatedDate = GETDATE() WHERE StaffID = @StaffID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StaffID", staffId);

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            // Logout user
                            Session.Clear();
                            Session.Abandon();
                            Response.Redirect("Login.aspx?message=account_deactivated");
                        }
                        else
                        {
                            ShowAlert("Failed to deactivate account.", "error");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error deactivating account: " + ex.Message, "error");
                System.Diagnostics.Debug.WriteLine("Deactivate account error: " + ex.Message);
            }
        }

        private void ShowAlert(string message, string type)
        {
            pnlAlert.Visible = true;
            lblAlertMessage.Text = message;
            pnlAlert.CssClass = "alert alert-" + type;

            // Register script to scroll to top
            ScriptManager.RegisterStartupScript(this, GetType(), "ScrollToTop", "window.scrollTo(0, 0);", true);
        }
    }
}