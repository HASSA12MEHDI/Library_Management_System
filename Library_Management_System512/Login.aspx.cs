using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace Library_Management_System512
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                // Clear alert on postback
                alertMessage.Style["display"] = "none";
            }

            // Check if user is already logged in
            if (Session["UserID"] != null)
            {
                Response.Redirect("Dashboard.aspx");
                return;
            }

            // Check for remember me cookie
            if (!IsPostBack && Request.Cookies["UserID"] != null)
            {
                string userIdStr = Request.Cookies["UserID"].Value;
                if (!string.IsNullOrEmpty(userIdStr))
                {
                    AutoLoginWithCookie(userIdStr);
                }
            }

            // Auto-focus on username field
            if (!IsPostBack)
            {
                txtUsername.Focus();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Basic validation
            if (string.IsNullOrEmpty(username))
            {
                ShowAlert("Please enter username", "error");
                return;
            }

            if (string.IsNullOrEmpty(password))
            {
                ShowAlert("Please enter password", "error");
                return;
            }

            try
            {
                AuthenticateUser(username, password);
            }
            catch (Exception ex)
            {
                ShowAlert("Login failed. Please try again.", "error");
                System.Diagnostics.Debug.WriteLine("Login error: " + ex.Message);
            }
        }

        private void AuthenticateUser(string username, string password)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT StaffID, StaffCode, FirstName, LastName, Position, 
                                        ProfilePicture, Password, Status, Email, Department, Username
                                 FROM Staff 
                                 WHERE (Username = @Username OR Email = @Username) AND Status = 'Active'";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Username", username);

                    con.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            string dbPassword = reader["Password"].ToString();
                            string status = reader["Status"].ToString();

                            // Check password (plain text comparison)
                            if (password == dbPassword)
                            {
                                // Login successful
                                ProcessSuccessfulLogin(reader);
                            }
                            else
                            {
                                ShowAlert("Invalid username or password", "error");
                            }
                        }
                        else
                        {
                            ShowAlert("Invalid username or password", "error");
                        }
                    }
                }
            }
        }

        private void ProcessSuccessfulLogin(SqlDataReader reader)
        {
            try
            {
                // Get user data
                int staffId = Convert.ToInt32(reader["StaffID"]);
                string firstName = reader["FirstName"].ToString();
                string lastName = reader["LastName"].ToString();
                string position = reader["Position"].ToString();
                string email = reader["Email"].ToString();
                string department = reader["Department"].ToString();
                string staffCode = reader["StaffCode"].ToString();
                string username = reader["Username"].ToString();

                // Handle NULL profile picture properly
                string profilePicture = "";
                if (reader["ProfilePicture"] != DBNull.Value)
                {
                    profilePicture = reader["ProfilePicture"].ToString();
                }

                // Set session variables
                Session["UserID"] = staffId;
                Session["UserType"] = "Staff";
                Session["ReferenceID"] = staffId;
                Session["FullName"] = firstName + " " + lastName;
                Session["FirstName"] = firstName;
                Session["LastName"] = lastName;
                Session["Position"] = position;
                Session["Email"] = email;
                Session["Department"] = department;
                Session["StaffCode"] = staffCode;
                Session["ProfilePicture"] = profilePicture;
                Session["Username"] = username;

                // Update last login
                UpdateLastLogin(staffId);

                // Set remember me cookie
                if (chkRememberMe.Checked)
                {
                    HttpCookie cookie = new HttpCookie("UserID", staffId.ToString());
                    cookie.Expires = DateTime.Now.AddDays(30);
                    Response.Cookies.Add(cookie);
                }

                // Redirect to dashboard
                Response.Redirect("Dashboard.aspx");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in ProcessSuccessfulLogin: " + ex.Message);
                ShowAlert("Error during login process. Please try again.", "error");
            }
        }

        private void UpdateLastLogin(int staffId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "UPDATE Staff SET LastLogin = GETDATE() WHERE StaffID = @StaffID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StaffID", staffId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error updating last login: " + ex.Message);
            }
        }

        private void AutoLoginWithCookie(string userIdStr)
        {
            try
            {
                int userId = Convert.ToInt32(userIdStr);
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT StaffID, StaffCode, FirstName, LastName, Position, 
                                            ProfilePicture, Status, Email, Department, Username
                                     FROM Staff 
                                     WHERE StaffID = @StaffID AND Status = 'Active'";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StaffID", userId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                ProcessSuccessfulLogin(reader);
                            }
                            else
                            {
                                // Clear invalid cookie
                                Response.Cookies["UserID"].Expires = DateTime.Now.AddDays(-1);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Clear invalid cookie on error
                Response.Cookies["UserID"].Expires = DateTime.Now.AddDays(-1);
                System.Diagnostics.Debug.WriteLine("Auto-login error: " + ex.Message);
            }
        }

        protected void lnkForgotPassword_Click(object sender, EventArgs e)
        {
            try
            {
                System.Diagnostics.Debug.WriteLine("Forgot password button clicked");
                // Use a more reliable redirect method
                Response.Redirect("~/ForgotPassword.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Redirect error: " + ex.Message);
                // Show error message to user
                ShowAlert("Unable to redirect: " + ex.Message, "error");
            }
        }

        private void ShowAlert(string message, string type)
        {
            alertMessage.InnerText = message;
            alertMessage.Attributes["class"] = "alert alert-" + type;
            alertMessage.Style["display"] = "block";

            // Clear password on error
            if (type == "error")
            {
                txtPassword.Text = "";
                txtPassword.Focus();
            }
        }
    }
}