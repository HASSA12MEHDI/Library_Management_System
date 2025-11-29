using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace Library_Management_System512
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                currentTime.InnerText = DateTime.Now.ToString();

                // Check if user is logged in
                if (Session["UserID"] != null)
                {
                    LoadUserProfile();
                }
                else
                {
                    // Check for persistent authentication cookie
                    if (Request.Cookies["UserID"] != null && !string.IsNullOrEmpty(Request.Cookies["UserID"].Value))
                    {
                        int userId;
                        if (int.TryParse(Request.Cookies["UserID"].Value, out userId))
                        {
                            // Load user from database using the cookie
                            LoadUserFromDatabase(userId);
                        }
                        else
                        {
                            Response.Redirect("Login.aspx");
                        }
                    }
                    else
                    {
                        Response.Redirect("Login.aspx");
                    }
                }
            }
        }

        private void LoadUserProfile()
        {
            try
            {
                // Get user info from session
                string fullName = Session["FullName"]?.ToString() ?? "User";
                string role = Session["Position"]?.ToString() ?? "Staff";
                string profilePicture = Session["ProfilePicture"]?.ToString();
                string staffCode = Session["StaffCode"]?.ToString();

                // Update user info in the header
                userName.InnerText = fullName;
                userRole.InnerText = role;

                // Set user avatar - COMPLETELY REWRITTEN PROFILE PICTURE HANDLING
                if (!string.IsNullOrEmpty(profilePicture) && profilePicture.Trim() != "" &&
                    !profilePicture.Equals("NULL", StringComparison.OrdinalIgnoreCase))
                {
                    // Clean and resolve the path
                    string cleanPath = profilePicture.Trim();
                    if (cleanPath.StartsWith("~/"))
                    {
                        cleanPath = cleanPath.Substring(2);
                    }

                    string resolvedPath = ResolveUrl("~/" + cleanPath);
                    string physicalPath = Server.MapPath(resolvedPath);

                    // Check if file exists
                    if (File.Exists(physicalPath))
                    {
                        // Use ASP.NET Image control for reliable display
                        userAvatar.InnerHtml = $"<img src='{resolvedPath}' alt='Profile Picture' />";
                        userAvatar.Attributes["class"] = "profile-avatar has-image";

                        // Remove background styles
                        userAvatar.Style.Remove("background");
                        userAvatar.Style.Remove("background-color");
                    }
                    else
                    {
                        // File doesn't exist, use initials
                        SetInitialsAvatar(fullName, staffCode);
                    }
                }
                else
                {
                    // No profile picture, use initials
                    SetInitialsAvatar(fullName, staffCode);
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading user profile: " + ex.Message);
                // Fallback to initials
                SetInitialsAvatar("User", "");
            }
        }

        private void SetInitialsAvatar(string fullName, string staffCode)
        {
            try
            {
                // Use initials as fallback
                string[] nameParts = fullName.Split(' ');
                string initials = "";
                if (nameParts.Length >= 2)
                {
                    initials = nameParts[0].Substring(0, 1) + nameParts[nameParts.Length - 1].Substring(0, 1);
                }
                else if (nameParts.Length == 1)
                {
                    initials = nameParts[0].Length > 1 ?
                        nameParts[0].Substring(0, 2) :
                        nameParts[0].Substring(0, 1);
                }

                userAvatar.InnerHtml = initials.ToUpper();
                userAvatar.Attributes["class"] = "profile-avatar";

                // Set background color
                if (!string.IsNullOrEmpty(staffCode))
                {
                    int hash = staffCode.GetHashCode();
                    string[] colors = { "#2563eb", "#059669", "#dc2626", "#7c3aed", "#db2777", "#ea580c" };
                    string color = colors[Math.Abs(hash) % colors.Length];
                    userAvatar.Style["background"] = color;
                }
                else
                {
                    userAvatar.Style["background"] = "linear-gradient(135deg, var(--primary), var(--primary-dark))";
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error setting initials avatar: " + ex.Message);
            }
        }

        private void LoadUserFromDatabase(int userId)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT StaffID, StaffCode, FirstName, LastName, Position, ProfilePicture, Email, Department, Username FROM Staff WHERE StaffID = @StaffID AND Status = 'Active'", con))
                    {
                        cmd.Parameters.AddWithValue("@StaffID", userId);

                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Store user information in session
                                int staffId = Convert.ToInt32(reader["StaffID"]);
                                string staffCode = reader["StaffCode"].ToString();
                                string firstName = reader["FirstName"].ToString();
                                string lastName = reader["LastName"].ToString();
                                string fullName = firstName + " " + lastName;
                                string position = reader["Position"].ToString();
                                string username = reader["Username"].ToString();

                                // Handle NULL profile picture properly
                                string profilePicture = "";
                                if (reader["ProfilePicture"] != DBNull.Value)
                                {
                                    profilePicture = reader["ProfilePicture"].ToString();
                                }

                                string email = reader["Email"].ToString();
                                string department = reader["Department"].ToString();

                                Session["UserID"] = staffId;
                                Session["UserType"] = "Staff";
                                Session["ReferenceID"] = staffId;
                                Session["FullName"] = fullName;
                                Session["Position"] = position;
                                Session["ProfilePicture"] = profilePicture;
                                Session["StaffCode"] = staffCode;
                                Session["Email"] = email;
                                Session["Department"] = department;
                                Session["FirstName"] = firstName;
                                Session["LastName"] = lastName;
                                Session["Username"] = username;

                                // Load the user profile
                                LoadUserProfile();
                            }
                            else
                            {
                                Response.Redirect("Login.aspx");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading user from database: " + ex.Message);
                Response.Redirect("Login.aspx");
            }
        }

        protected void LogoutButton_Click(object sender, EventArgs e)
        {
            // Clear session
            Session.Clear();
            Session.Abandon();

            // Clear authentication cookie
            if (Request.Cookies["UserID"] != null)
            {
                Response.Cookies["UserID"].Expires = DateTime.Now.AddDays(-1);
            }

            // Redirect to login page
            Response.Redirect("Login.aspx");
        }
    }
}