using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace Library_Management_System512
{
    public partial class Settings : System.Web.UI.Page
    {
        private string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSettings();
            }
        }

        private void LoadSettings(string searchTerm = "")
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Settings";

                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        query += " WHERE SettingKey LIKE @SearchTerm OR Description LIKE @SearchTerm";
                    }

                    query += " ORDER BY SettingType, SettingKey";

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

                            gvSettings.DataSource = dt;
                            gvSettings.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error loading settings: " + ex.Message, "error");
            }
        }

        protected void gvSettings_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvSettings.PageIndex = e.NewPageIndex;
            LoadSettings(txtSearch?.Text?.Trim() ?? "");
        }

        protected void gvSettings_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditSetting")
            {
                int settingId = Convert.ToInt32(e.CommandArgument);
                EditSetting(settingId);
            }
            else if (e.CommandName == "DeleteSetting")
            {
                int settingId = Convert.ToInt32(e.CommandArgument);
                DeleteSetting(settingId);
            }
        }

        protected void gvSettings_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Format the UpdatedDate column
                if (e.Row.Cells[6].Text != "&nbsp;")
                {
                    DateTime date = Convert.ToDateTime(e.Row.Cells[6].Text);
                    e.Row.Cells[6].Text = date.ToString("yyyy-MM-dd HH:mm");
                }
            }
        }

        private void EditSetting(int settingId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Settings WHERE SettingID = @SettingID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@SettingID", settingId);

                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                hfSettingID.Value = reader["SettingID"].ToString();
                                txtSettingKey.Text = reader["SettingKey"].ToString();
                                txtSettingValue.Text = reader["SettingValue"].ToString();
                                txtDescription.Text = reader["Description"].ToString();
                                ddlSettingType.SelectedValue = reader["SettingType"].ToString();
                                modalTitle.InnerText = "Edit Setting";
                                settingModal.Style["display"] = "block";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error loading setting: " + ex.Message, "error");
            }
        }

        private void DeleteSetting(int settingId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "DELETE FROM Settings WHERE SettingID = @SettingID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@SettingID", settingId);

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowNotification("Setting deleted successfully.", "success");
                            LoadSettings(txtSearch?.Text?.Trim() ?? "");
                        }
                        else
                        {
                            ShowNotification("Failed to delete setting.", "error");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error deleting setting: " + ex.Message, "error");
            }
        }

        protected void btnAddNew_Click(object sender, EventArgs e)
        {
            hfSettingID.Value = "0";
            txtSettingKey.Text = "";
            txtSettingValue.Text = "";
            txtDescription.Text = "";
            ddlSettingType.SelectedIndex = 0;
            modalTitle.InnerText = "Add New Setting";
            settingModal.Style["display"] = "block";
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string query;
                bool isEdit = hfSettingID.Value != "0";

                if (isEdit)
                {
                    query = @"UPDATE Settings 
                             SET SettingKey = @SettingKey, 
                                 SettingValue = @SettingValue, 
                                 Description = @Description, 
                                 SettingType = @SettingType,
                                 UpdatedBy = @UpdatedBy,
                                 UpdatedDate = GETDATE()
                             WHERE SettingID = @SettingID";
                }
                else
                {
                    query = @"INSERT INTO Settings 
                             (SettingKey, SettingValue, Description, SettingType, UpdatedBy, UpdatedDate) 
                             VALUES 
                             (@SettingKey, @SettingValue, @Description, @SettingType, @UpdatedBy, GETDATE())";
                }

                using (SqlConnection con = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@SettingKey", txtSettingKey.Text);
                    cmd.Parameters.AddWithValue("@SettingValue", txtSettingValue.Text);
                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text);
                    cmd.Parameters.AddWithValue("@SettingType", ddlSettingType.SelectedValue);

                    // Get current user ID (this would come from your authentication system)
                    // For now, we'll use a placeholder value
                    cmd.Parameters.AddWithValue("@UpdatedBy", 1);

                    if (isEdit)
                    {
                        cmd.Parameters.AddWithValue("@SettingID", hfSettingID.Value);
                    }

                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        ShowNotification($"Setting {(isEdit ? "updated" : "added")} successfully.", "success");
                        settingModal.Style["display"] = "none";
                        LoadSettings(txtSearch?.Text?.Trim() ?? "");
                    }
                    else
                    {
                        ShowNotification($"Failed to {(isEdit ? "update" : "add")} setting.", "error");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error saving setting: " + ex.Message, "error");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            settingModal.Style["display"] = "none";
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadSettings(txtSearch?.Text?.Trim() ?? "");
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadSettings();
        }

        private void ShowNotification(string message, string type)
        {
            notificationDiv.InnerText = message;
            notificationDiv.Attributes["class"] = "notification " + type;
            notificationDiv.Style["display"] = "block";

            // Auto-hide after 5 seconds
            ClientScript.RegisterStartupScript(this.GetType(), "HideNotification",
                "setTimeout(function() { document.getElementById('" + notificationDiv.ClientID + "').style.display = 'none'; }, 5000);", true);
        }
    }
}