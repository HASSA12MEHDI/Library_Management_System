using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Diagnostics;

namespace Library_Management_System512
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        private int currentStaffId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlAlert.Visible = false;
                userInfoBox.Visible = false;

                // Ensure step 1 is visible
                ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep1", "goToStep(1);", true);
            }
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            string usernameEmail = txtUsernameEmail.Text.Trim();

            try
            {
                if (string.IsNullOrEmpty(usernameEmail))
                {
                    ShowAlert("Please enter your username or email address.", "error");
                    ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep1", "goToStep(1);", true);
                    return;
                }

                if (VerifyUserIdentity(usernameEmail))
                {
                    // User info load karo aur show karo
                    LoadUserInfo();
                    userInfoBox.Visible = true;

                    // IMPORTANT: Pehle UpdatePanel ko update karo
                    ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep2", "setTimeout(function() { goToStep(2); }, 100);", true);
                    ShowAlert("Account found. You can now reset your password.", "success");

                    // Debugging ke liye
                    Debug.WriteLine("Step 2 par redirect kar raha hoon");
                }
                else
                {
                    ShowAlert("No active account found with that username or email.", "error");
                    ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep1", "goToStep(1);", true);
                }
            }
            catch (Exception ex)
            {
                ShowAlert("An error occurred. Please try again.", "error");
                Debug.WriteLine("Error in btnVerify_Click: " + ex.Message);
                ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep1", "goToStep(1);", true);
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrEmpty(newPassword))
            {
                ShowAlert("Please enter a new password.", "error");
                ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep2", "setTimeout(function() { goToStep(2); }, 100);", true);
                return;
            }

            if (newPassword.Length < 8)
            {
                ShowAlert("Password must be at least 8 characters long.", "error");
                ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep2", "setTimeout(function() { goToStep(2); }, 100);", true);
                return;
            }

            if (newPassword != confirmPassword)
            {
                ShowAlert("Passwords do not match.", "error");
                ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep2", "setTimeout(function() { goToStep(2); }, 100);", true);
                return;
            }

            if (currentStaffId == 0 && Session["ResetStaffID"] != null)
            {
                currentStaffId = Convert.ToInt32(Session["ResetStaffID"]);
            }

            if (currentStaffId == 0)
            {
                ShowAlert("Session expired. Please start over.", "error");
                ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep1", "goToStep(1);", true);
                return;
            }

            try
            {
                // DEBUGGING: Check karo kya values sahi hain
                Debug.WriteLine($"DEBUG: StaffID = {currentStaffId}, Password Length = {newPassword.Length}");

                if (ResetPassword(currentStaffId, newPassword))
                {
                    // Success - step 3 par jao
                    ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep3", "setTimeout(function() { goToStep(3); }, 100);", true);
                    ShowAlert("Password has been reset successfully!", "success");
                }
                else
                {
                    ShowAlert("Failed to reset password. No rows were updated in database.", "error");
                    ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep2", "setTimeout(function() { goToStep(2); }, 100);", true);
                }
            }
            catch (Exception ex)
            {
                // DETAILED ERROR MESSAGE
                string detailedError = $"Error resetting password: {ex.Message}";
                if (ex.InnerException != null)
                {
                    detailedError += $" Inner Exception: {ex.InnerException.Message}";
                }

                ShowAlert(detailedError, "error");
                Debug.WriteLine("Reset password error: " + detailedError);
                ScriptManager.RegisterStartupScript(this, GetType(), "GoToStep2", "setTimeout(function() { goToStep(2); }, 100);", true);
            }
        }
        private bool VerifyUserIdentity(string usernameEmail)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"]?.ConnectionString;
            if (string.IsNullOrEmpty(connectionString))
            {
                throw new InvalidOperationException("Connection string 'LibraryConnectionString' is missing in Web.config.");
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT StaffID FROM Staff 
                                 WHERE (Username = @UsernameEmail OR Email = @UsernameEmail) 
                                 AND Status = 'Active'";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UsernameEmail", usernameEmail);
                    con.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null && int.TryParse(result.ToString(), out currentStaffId))
                    {
                        Session["ResetStaffID"] = currentStaffId;
                        return true;
                    }
                }
            }
            return false;
        }

        private void LoadUserInfo()
        {
            if (currentStaffId == 0 && Session["ResetStaffID"] != null)
            {
                currentStaffId = Convert.ToInt32(Session["ResetStaffID"]);
            }

            if (currentStaffId > 0)
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"]?.ConnectionString;
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT FirstName, LastName, Position, Email, Username 
                                     FROM Staff 
                                     WHERE StaffID = @StaffID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StaffID", currentStaffId);
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblUserName.InnerText = reader["FirstName"].ToString() + " " + reader["LastName"].ToString();
                                lblUserPosition.InnerText = reader["Position"].ToString();
                                lblUserEmail.InnerText = reader["Email"].ToString();
                                lblFinalUsername.InnerText = reader["Username"].ToString();
                            }
                        }
                    }
                }
            }
        }

        private bool ResetPassword(int staffId, string newPassword)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"]?.ConnectionString;

            if (string.IsNullOrEmpty(connectionString))
            {
                throw new InvalidOperationException("Connection string 'LibraryConnectionString' is missing in Web.config.");
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                // Sirf password update karo, LastLogin ko change na karo
                string query = "UPDATE Staff SET Password = @Password WHERE StaffID = @StaffID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Password", newPassword);
                    cmd.Parameters.AddWithValue("@StaffID", staffId);

                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    return rowsAffected > 0;
                }
            }
        }
        protected void btnBackToLogin_Click(object sender, EventArgs e)
        {
            Session.Remove("ResetStaffID");
            Response.Redirect("~/Login.aspx");
        }

        protected void btnGoToLogin_Click(object sender, EventArgs e)
        {
            Session.Remove("ResetStaffID");
            Response.Redirect("~/Login.aspx");
        }

        private void ShowAlert(string message, string type)
        {
            pnlAlert.Visible = true;
            lblAlertMessage.Text = message;

            switch (type.ToLower())
            {
                case "success":
                    pnlAlert.CssClass = "alert alert-success";
                    break;
                case "error":
                    pnlAlert.CssClass = "alert alert-error";
                    break;
                case "info":
                    pnlAlert.CssClass = "alert alert-info";
                    break;
                default:
                    pnlAlert.CssClass = "alert alert-info";
                    break;
            }
        }
    }
}