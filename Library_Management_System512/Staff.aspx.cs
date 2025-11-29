using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Library_Management_System512
{
    public partial class Staff : System.Web.UI.Page
    {
        private string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;
        private string profilePicturesPath = "~/Images/Staff/";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Create the upload directory if it doesn't exist
            string physicalPath = Server.MapPath(profilePicturesPath);
            if (!Directory.Exists(physicalPath))
            {
                try
                {
                    Directory.CreateDirectory(physicalPath);
                }
                catch (Exception ex)
                {
                    ShowAlert("Error creating upload directory: " + ex.Message, "danger");
                }
            }

            if (!IsPostBack)
            {
                LoadStaff();
                LoadStaffStatistics();
                LoadDepartmentStatistics();
                ClearForm();
            }
        }

        private void LoadStaff(string searchTerm = "", string departmentFilter = "", string positionFilter = "", string statusFilter = "")
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Staff WHERE 1=1";

                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        query += " AND (FirstName LIKE @SearchTerm OR LastName LIKE @SearchTerm OR Email LIKE @SearchTerm OR StaffCode LIKE @SearchTerm)";
                    }

                    if (!string.IsNullOrEmpty(departmentFilter))
                    {
                        query += " AND Department = @DepartmentFilter";
                    }

                    if (!string.IsNullOrEmpty(positionFilter))
                    {
                        query += " AND Position = @PositionFilter";
                    }

                    if (!string.IsNullOrEmpty(statusFilter))
                    {
                        query += " AND Status = @StatusFilter";
                    }

                    query += " ORDER BY FirstName, LastName";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        if (!string.IsNullOrEmpty(searchTerm))
                        {
                            cmd.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");
                        }

                        if (!string.IsNullOrEmpty(departmentFilter))
                        {
                            cmd.Parameters.AddWithValue("@DepartmentFilter", departmentFilter);
                        }

                        if (!string.IsNullOrEmpty(positionFilter))
                        {
                            cmd.Parameters.AddWithValue("@PositionFilter", positionFilter);
                        }

                        if (!string.IsNullOrEmpty(statusFilter))
                        {
                            cmd.Parameters.AddWithValue("@StatusFilter", statusFilter);
                        }

                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                rptStaff.Visible = true;
                                pnlEmpty.Visible = false;
                                rptStaff.DataSource = dt;
                                rptStaff.DataBind();
                            }
                            else
                            {
                                rptStaff.Visible = false;
                                pnlEmpty.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading staff: " + ex.Message, "danger");
            }
        }

        private void LoadStaffStatistics()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    // Total staff count
                    using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Staff", con))
                    {
                        lblTotalStaff.Text = cmd.ExecuteScalar().ToString();
                    }

                    // Active staff count
                    using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Staff WHERE Status = 'Active'", con))
                    {
                        lblActiveStaff.Text = cmd.ExecuteScalar().ToString();
                    }

                    // Suspended staff count
                    using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Staff WHERE Status = 'Suspended'", con))
                    {
                        lblSuspendedStaff.Text = cmd.ExecuteScalar().ToString();
                    }

                    // Inactive staff count
                    using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Staff WHERE Status = 'Inactive'", con))
                    {
                        lblInactiveStaff.Text = cmd.ExecuteScalar().ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading staff statistics: " + ex.Message, "danger");
            }
        }

        private void LoadDepartmentStatistics()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"
                        SELECT 
                            Department as DepartmentName,
                            COUNT(*) as StaffCount,
                            SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) as ActiveCount,
                            SUM(CASE WHEN Status = 'Suspended' THEN 1 ELSE 0 END) as SuspendedCount
                        FROM Staff 
                        WHERE Department IS NOT NULL AND Department != ''
                        GROUP BY Department
                        ORDER BY Department";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);

                            rptDepartmentStats.DataSource = dt;
                            rptDepartmentStats.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading department statistics: " + ex.Message, "danger");
            }
        }

        protected void rptStaff_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "View")
            {
                int staffId = Convert.ToInt32(e.CommandArgument);
                ViewStaff(staffId);
            }
            else if (e.CommandName == "Edit")
            {
                int staffId = Convert.ToInt32(e.CommandArgument);
                EditStaff(staffId);
            }
            else if (e.CommandName == "Delete")
            {
                int staffId = Convert.ToInt32(e.CommandArgument);
                DeleteStaff(staffId);
            }
        }

        private void ViewStaff(int staffId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Staff WHERE StaffID = @StaffID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StaffID", staffId);

                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string content = $@"
                                    <div class='book-details-grid'>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Staff Code</div>
                                            <div class='book-detail-value'>{reader["StaffCode"]}</div>
                                        </div>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Full Name</div>
                                            <div class='book-detail-value'>{reader["FirstName"]} {reader["LastName"]}</div>
                                        </div>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Email</div>
                                            <div class='book-detail-value'>{reader["Email"]}</div>
                                        </div>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Phone</div>
                                            <div class='book-detail-value'>{reader["PhoneNumber"]}</div>
                                        </div>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Position</div>
                                            <div class='book-detail-value'>{reader["Position"]}</div>
                                        </div>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Department</div>
                                            <div class='book-detail-value'>{reader["Department"]}</div>
                                        </div>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Date of Birth</div>
                                            <div class='book-detail-value'>{Convert.ToDateTime(reader["DateOfBirth"]).ToString("MMMM dd, yyyy")}</div>
                                        </div>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Hire Date</div>
                                            <div class='book-detail-value'>{Convert.ToDateTime(reader["HireDate"]).ToString("MMMM dd, yyyy")}</div>
                                        </div>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Gender</div>
                                            <div class='book-detail-value'>{reader["Gender"]}</div>
                                        </div>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Salary</div>
                                            <div class='book-detail-value'>${reader["Salary"]:N2}</div>
                                        </div>
                                        <div class='book-detail-item'>
                                            <div class='book-detail-label'>Status</div>
                                            <div class='book-detail-value'>{reader["Status"]}</div>
                                        </div>
                                    </div>
                                    <div class='book-authors'>
                                        <div class='book-detail-label'>Address</div>
                                        <div class='book-detail-value'>{reader["Address"]}</div>
                                    </div>";

                                Page.ClientScript.RegisterStartupScript(this.GetType(), "openModal",
                                    $"openStaffModal('Staff Details', `{content}`);", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading staff details: " + ex.Message, "danger");
            }
        }

        private void EditStaff(int staffId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Staff WHERE StaffID = @StaffID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StaffID", staffId);

                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                hfStaffId.Value = reader["StaffID"].ToString();
                                hfEditMode.Value = "true";

                                txtStaffCode.Text = reader["StaffCode"].ToString();
                                txtFirstName.Text = reader["FirstName"].ToString();
                                txtLastName.Text = reader["LastName"].ToString();
                                txtEmail.Text = reader["Email"].ToString();
                                txtPhoneNumber.Text = reader["PhoneNumber"].ToString();
                                txtAddress.Text = reader["Address"].ToString();
                                txtDateOfBirth.Text = Convert.ToDateTime(reader["DateOfBirth"]).ToString("yyyy-MM-dd");
                                txtHireDate.Text = Convert.ToDateTime(reader["HireDate"]).ToString("yyyy-MM-dd");
                                txtSalary.Text = reader["Salary"].ToString();
                                txtUsername.Text = reader["Username"].ToString();
                                txtPassword.Text = reader["Password"].ToString();
                                ddlGender.SelectedValue = reader["Gender"].ToString();
                                ddlPosition.SelectedValue = reader["Position"].ToString();
                                ddlDepartment.SelectedValue = reader["Department"].ToString();
                                ddlStatus.SelectedValue = reader["Status"].ToString();

                                if (reader["ProfilePicture"] != DBNull.Value && !string.IsNullOrEmpty(reader["ProfilePicture"].ToString()))
                                {
                                    imgProfilePreview.ImageUrl = ResolveUrl(reader["ProfilePicture"].ToString());
                                }
                                else
                                {
                                    imgProfilePreview.ImageUrl = "https://ui-avatars.com/api/?name=" +
                                        reader["FirstName"].ToString() + "+" + reader["LastName"].ToString() + "&background=random";
                                }

                                // Switch to add tab
                                Page.ClientScript.RegisterStartupScript(this.GetType(), "switchToEditTab",
                                    "document.querySelector('.tab[data-tab=\"add\"]').click();", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading staff member: " + ex.Message, "danger");
            }
        }

        private void DeleteStaff(int staffId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "DELETE FROM Staff WHERE StaffID = @StaffID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StaffID", staffId);

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowAlert("Staff member deleted successfully.", "success");
                            LoadStaff(txtSearch?.Text?.Trim() ?? "", ddlDepartmentFilter.SelectedValue, ddlPositionFilter.SelectedValue, ddlStatusFilter.SelectedValue);
                            LoadStaffStatistics();
                            LoadDepartmentStatistics();
                        }
                        else
                        {
                            ShowAlert("Failed to delete staff member.", "danger");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error deleting staff member: " + ex.Message, "danger");
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    // Handle profile picture upload
                    string profilePicturePath = "";
                    if (fuProfilePicture.HasFile)
                    {
                        profilePicturePath = SaveProfilePicture();
                        if (string.IsNullOrEmpty(profilePicturePath))
                        {
                            ShowAlert("Failed to save profile picture. Please try again.", "danger");
                            return;
                        }
                    }

                    bool isEdit = hfEditMode.Value == "true";
                    int staffId = Convert.ToInt32(hfStaffId.Value);

                    // Auto-generate staff code if empty
                    if (string.IsNullOrEmpty(txtStaffCode.Text))
                    {
                        txtStaffCode.Text = GenerateStaffCode();
                    }

                    string query;
                    if (isEdit)
                    {
                        query = @"UPDATE Staff 
                         SET StaffCode = @StaffCode, 
                              FirstName = @FirstName, 
                              LastName = @LastName, 
                              Email = @Email, 
                              PhoneNumber = @PhoneNumber, 
                              Address = @Address, 
                              DateOfBirth = @DateOfBirth, 
                              Gender = @Gender, 
                              Position = @Position, 
                              Department = @Department, 
                              HireDate = @HireDate, 
                              Salary = @Salary, 
                              Status = @Status, 
                              Username = @Username, 
                              Password = @Password,
                              UpdatedDate = GETDATE()";

                        // Only update profile picture if a new one was uploaded
                        if (!string.IsNullOrEmpty(profilePicturePath))
                        {
                            query += ", ProfilePicture = @ProfilePicture";
                        }

                        query += " WHERE StaffID = @StaffID";
                    }
                    else
                    {
                        query = @"INSERT INTO Staff 
                         (StaffCode, FirstName, LastName, Email, PhoneNumber, Address, DateOfBirth, Gender, 
                          Position, Department, HireDate, Salary, Status, Username, Password, LastLogin, CreatedDate, UpdatedDate, ProfilePicture) 
                         VALUES 
                         (@StaffCode, @FirstName, @LastName, @Email, @PhoneNumber, @Address, @DateOfBirth, @Gender, 
                          @Position, @Department, @HireDate, @Salary, @Status, @Username, @Password, GETDATE(), GETDATE(), GETDATE(), @ProfilePicture)";
                    }

                    using (SqlConnection con = new SqlConnection(connectionString))
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StaffCode", txtStaffCode.Text);
                        cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text);
                        cmd.Parameters.AddWithValue("@LastName", txtLastName.Text);
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                        cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text);
                        cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
                        cmd.Parameters.AddWithValue("@DateOfBirth", txtDateOfBirth.Text);
                        cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue);
                        cmd.Parameters.AddWithValue("@Position", ddlPosition.SelectedValue);
                        cmd.Parameters.AddWithValue("@Department", ddlDepartment.SelectedValue);
                        cmd.Parameters.AddWithValue("@HireDate", txtHireDate.Text);
                        cmd.Parameters.AddWithValue("@Salary", txtSalary.Text);
                        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                        cmd.Parameters.AddWithValue("@Username", txtUsername.Text);
                        cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

                        // Always add profile picture parameter
                        if (!string.IsNullOrEmpty(profilePicturePath))
                        {
                            cmd.Parameters.AddWithValue("@ProfilePicture", profilePicturePath);
                        }
                        else if (!isEdit)
                        {
                            // For new staff without a picture, use a default
                            cmd.Parameters.AddWithValue("@ProfilePicture", "");
                        }
                        else
                        {
                            // For edit without new picture, keep existing one
                            cmd.Parameters.AddWithValue("@ProfilePicture", imgProfilePreview.ImageUrl);
                        }

                        if (isEdit)
                        {
                            cmd.Parameters.AddWithValue("@StaffID", staffId);
                        }

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowAlert($"Staff member {(isEdit ? "updated" : "added")} successfully.", "success");
                            ClearForm();
                            LoadStaff(txtSearch?.Text?.Trim() ?? "", ddlDepartmentFilter.SelectedValue, ddlPositionFilter.SelectedValue, ddlStatusFilter.SelectedValue);
                            LoadStaffStatistics();
                            LoadDepartmentStatistics();

                            // Switch back to list tab
                            Page.ClientScript.RegisterStartupScript(this.GetType(), "switchToListTab",
                                "document.querySelector('.tab[data-tab=\"list\"]').click();", true);
                        }
                        else
                        {
                            ShowAlert($"Failed to {(isEdit ? "update" : "add")} staff member.", "danger");
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowAlert("Error saving staff member: " + ex.Message, "danger");
                }
            }
        }

        private string GenerateStaffCode()
        {
            try
            {
                // Generate a unique staff code with format: STF-YYYYMMDD-XXXX
                return "STF-" + DateTime.Now.ToString("yyyyMMdd") + "-" + new Random().Next(1000, 9999).ToString();
            }
            catch
            {
                // Fallback to a simple format
                return "STF-" + DateTime.Now.ToString("yyyyMMdd");
            }
        }

        private string SaveProfilePicture()
        {
            try
            {
                if (fuProfilePicture.HasFile)
                {
                    string fileExtension = Path.GetExtension(fuProfilePicture.PostedFile.FileName).ToLower();
                    if (fileExtension != ".jpg" && fileExtension != ".jpeg" && fileExtension != ".png" && fileExtension != ".gif")
                    {
                        ShowAlert("Only JPG, JPEG, PNG, and GIF image formats are allowed.", "danger");
                        return null;
                    }

                    if (fuProfilePicture.PostedFile.ContentLength > 5242880)
                    {
                        ShowAlert("Image size must be less than 5MB.", "danger");
                        return null;
                    }

                    string fileName = $"staff_{DateTime.Now:yyyyMMddHHmmss}_{Path.GetFileNameWithoutExtension(fuProfilePicture.PostedFile.FileName)}{fileExtension}";
                    string filePath = Server.MapPath(profilePicturesPath) + fileName;

                    fuProfilePicture.SaveAs(filePath);
                    return profilePicturesPath + fileName;
                }
                return null;
            }
            catch (Exception ex)
            {
                ShowAlert("Error saving profile picture: " + ex.Message, "danger");
                return null;
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            Page.ClientScript.RegisterStartupScript(this.GetType(), "switchToListTab",
                "document.querySelector('.tab[data-tab=\"list\"]').click();", true);
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadStaff(txtSearch?.Text?.Trim() ?? "", ddlDepartmentFilter.SelectedValue, ddlPositionFilter.SelectedValue, ddlStatusFilter.SelectedValue);
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlDepartmentFilter.SelectedIndex = 0;
            ddlPositionFilter.SelectedIndex = 0;
            ddlStatusFilter.SelectedIndex = 0;
            LoadStaff();
        }

        private void ClearForm()
        {
            hfStaffId.Value = "0";
            hfEditMode.Value = "false";
            txtStaffCode.Text = GenerateStaffCode(); // Auto-generate staff code
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtEmail.Text = "";
            txtPhoneNumber.Text = "";
            txtAddress.Text = "";
            txtDateOfBirth.Text = "";
            txtHireDate.Text = "";
            txtSalary.Text = "";
            txtUsername.Text = "";
            txtPassword.Text = "";
            ddlGender.SelectedIndex = 0;
            ddlPosition.SelectedIndex = 0;
            ddlDepartment.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            imgProfilePreview.ImageUrl = "https://ui-avatars.com/api/?name=New+Staff&background=random";
        }

        private void ShowAlert(string message, string type)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = $"alert alert-{type}";
            lblMessage.Text = message;

            // Auto-hide after 5 seconds
            Page.ClientScript.RegisterStartupScript(this.GetType(), "hideAlert",
                "setTimeout(function() { document.querySelector('.alert').style.display = 'none'; }, 5000);", true);
        }
    }
}