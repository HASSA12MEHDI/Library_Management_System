using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace Library_Management_System512
{
    public partial class AuditLog : System.Web.UI.Page
    {
        private string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        // Helper methods to find controls
        private TextBox GetTxtDateFrom() => FindControlRecursive("txtDateFrom") as TextBox;
        private TextBox GetTxtDateTo() => FindControlRecursive("txtDateTo") as TextBox;
        private TextBox GetTxtChangedBy() => FindControlRecursive("txtChangedBy") as TextBox;
        private DropDownList GetDdlTableName() => FindControlRecursive("ddlTableName") as DropDownList;
        private DropDownList GetDdlAction() => FindControlRecursive("ddlAction") as DropDownList;
        private GridView GetGvAuditLog() => FindControlRecursive("gvAuditLog") as GridView;
        private Label GetLblDetailLogID() => FindControlRecursive("lblDetailLogID") as Label;
        private Label GetLblDetailTable() => FindControlRecursive("lblDetailTable") as Label;
        private Label GetLblDetailRecordID() => FindControlRecursive("lblDetailRecordID") as Label;
        private Label GetLblDetailAction() => FindControlRecursive("lblDetailAction") as Label;
        private Label GetLblDetailChangedBy() => FindControlRecursive("lblDetailChangedBy") as Label;
        private Label GetLblDetailChangedDate() => FindControlRecursive("lblDetailChangedDate") as Label;
        private Label GetLblDetailIP() => FindControlRecursive("lblDetailIP") as Label;
        private Label GetLblDetailUserAgent() => FindControlRecursive("lblDetailUserAgent") as Label;
        private Label GetLblOldValues() => FindControlRecursive("lblOldValues") as Label;
        private Label GetLblNewValues() => FindControlRecursive("lblNewValues") as Label;
        private Label GetLblSummary() => FindControlRecursive("lblSummary") as Label;
        private HtmlGenericControl GetDetailsModal() => FindControlRecursive("detailsModal") as HtmlGenericControl;
        private HtmlGenericControl GetNotificationDiv() => FindControlRecursive("notificationDiv") as HtmlGenericControl;

        // Recursive method to find controls
        private Control FindControlRecursive(string controlId)
        {
            return FindControlRecursive(Page, controlId);
        }

        private Control FindControlRecursive(Control root, string controlId)
        {
            if (root.ID == controlId)
                return root;

            foreach (Control control in root.Controls)
            {
                Control foundControl = FindControlRecursive(control, controlId);
                if (foundControl != null)
                    return foundControl;
            }
            return null;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set default date range (last 30 days)
                var txtDateFrom = GetTxtDateFrom();
                var txtDateTo = GetTxtDateTo();

                if (txtDateFrom != null && txtDateTo != null)
                {
                    txtDateFrom.Text = DateTime.Now.AddDays(-30).ToString("yyyy-MM-dd");
                    txtDateTo.Text = DateTime.Now.ToString("yyyy-MM-dd");
                }

                LoadAuditLogs();
                UpdateSummary();
            }
        }

        private void LoadAuditLogs()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    StringBuilder query = new StringBuilder(@"
                    SELECT LogID, TableName, RecordID, Action, ChangedBy, 
                           ChangedDate, IPAddress, UserAgent
                    FROM AuditLog 
                    WHERE 1=1");

                    // Get filter controls
                    var ddlTableName = GetDdlTableName();
                    var ddlAction = GetDdlAction();
                    var txtDateFrom = GetTxtDateFrom();
                    var txtDateTo = GetTxtDateTo();
                    var txtChangedBy = GetTxtChangedBy();

                    // Build WHERE clause based on filters
                    if (ddlTableName != null && !string.IsNullOrEmpty(ddlTableName.SelectedValue))
                    {
                        query.Append(" AND TableName = @TableName");
                    }

                    if (ddlAction != null && !string.IsNullOrEmpty(ddlAction.SelectedValue))
                    {
                        query.Append(" AND Action = @Action");
                    }

                    if (txtDateFrom != null && !string.IsNullOrEmpty(txtDateFrom.Text))
                    {
                        query.Append(" AND CAST(ChangedDate AS DATE) >= @DateFrom");
                    }

                    if (txtDateTo != null && !string.IsNullOrEmpty(txtDateTo.Text))
                    {
                        query.Append(" AND CAST(ChangedDate AS DATE) <= @DateTo");
                    }

                    if (txtChangedBy != null && !string.IsNullOrEmpty(txtChangedBy.Text))
                    {
                        query.Append(" AND ChangedBy LIKE @ChangedBy");
                    }

                    query.Append(" ORDER BY ChangedDate DESC");

                    using (SqlCommand cmd = new SqlCommand(query.ToString(), con))
                    {
                        // Add parameters
                        if (ddlTableName != null && !string.IsNullOrEmpty(ddlTableName.SelectedValue))
                            cmd.Parameters.AddWithValue("@TableName", ddlTableName.SelectedValue);

                        if (ddlAction != null && !string.IsNullOrEmpty(ddlAction.SelectedValue))
                            cmd.Parameters.AddWithValue("@Action", ddlAction.SelectedValue);

                        if (txtDateFrom != null && !string.IsNullOrEmpty(txtDateFrom.Text))
                            cmd.Parameters.AddWithValue("@DateFrom", txtDateFrom.Text);

                        if (txtDateTo != null && !string.IsNullOrEmpty(txtDateTo.Text))
                            cmd.Parameters.AddWithValue("@DateTo", txtDateTo.Text);

                        if (txtChangedBy != null && !string.IsNullOrEmpty(txtChangedBy.Text))
                            cmd.Parameters.AddWithValue("@ChangedBy", "%" + txtChangedBy.Text + "%");

                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);

                            var gvAuditLog = GetGvAuditLog();
                            if (gvAuditLog != null)
                            {
                                gvAuditLog.DataSource = dt;
                                gvAuditLog.DataBind();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error loading audit logs: " + ex.Message, "error");
            }
        }

        protected void gvAuditLog_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            var gvAuditLog = GetGvAuditLog();
            if (gvAuditLog != null)
            {
                gvAuditLog.PageIndex = e.NewPageIndex;
                LoadAuditLogs();
            }
        }

        protected void gvAuditLog_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // You can add any row-specific formatting here
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            var gvAuditLog = GetGvAuditLog();
            if (gvAuditLog != null)
            {
                gvAuditLog.PageIndex = 0; // Reset to first page
            }
            LoadAuditLogs();
            UpdateSummary();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            var ddlTableName = GetDdlTableName();
            var ddlAction = GetDdlAction();
            var txtDateFrom = GetTxtDateFrom();
            var txtDateTo = GetTxtDateTo();
            var txtChangedBy = GetTxtChangedBy();
            var gvAuditLog = GetGvAuditLog();

            if (ddlTableName != null) ddlTableName.SelectedIndex = 0;
            if (ddlAction != null) ddlAction.SelectedIndex = 0;
            if (txtDateFrom != null) txtDateFrom.Text = DateTime.Now.AddDays(-30).ToString("yyyy-MM-dd");
            if (txtDateTo != null) txtDateTo.Text = DateTime.Now.ToString("yyyy-MM-dd");
            if (txtChangedBy != null) txtChangedBy.Text = "";

            if (gvAuditLog != null) gvAuditLog.PageIndex = 0;

            LoadAuditLogs();
            UpdateSummary();
        }

        protected void lnkShowDetails_Click(object sender, EventArgs e)
        {
            LinkButton lnk = (LinkButton)sender;
            int logId = Convert.ToInt32(lnk.CommandArgument);
            ShowLogDetails(logId);
        }

        private void ShowLogDetails(int logId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT * FROM AuditLog WHERE LogID = @LogID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@LogID", logId);

                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Get detail labels
                                var lblDetailLogID = GetLblDetailLogID();
                                var lblDetailTable = GetLblDetailTable();
                                var lblDetailRecordID = GetLblDetailRecordID();
                                var lblDetailAction = GetLblDetailAction();
                                var lblDetailChangedBy = GetLblDetailChangedBy();
                                var lblDetailChangedDate = GetLblDetailChangedDate();
                                var lblDetailIP = GetLblDetailIP();
                                var lblDetailUserAgent = GetLblDetailUserAgent();
                                var lblOldValues = GetLblOldValues();
                                var lblNewValues = GetLblNewValues();

                                if (lblDetailLogID != null) lblDetailLogID.Text = reader["LogID"].ToString();
                                if (lblDetailTable != null) lblDetailTable.Text = reader["TableName"].ToString();
                                if (lblDetailRecordID != null) lblDetailRecordID.Text = reader["RecordID"].ToString();
                                if (lblDetailAction != null) lblDetailAction.Text = reader["Action"].ToString();
                                if (lblDetailChangedBy != null) lblDetailChangedBy.Text = reader["ChangedBy"].ToString();
                                if (lblDetailChangedDate != null) lblDetailChangedDate.Text = Convert.ToDateTime(reader["ChangedDate"]).ToString("yyyy-MM-dd HH:mm:ss");
                                if (lblDetailIP != null) lblDetailIP.Text = reader["IPAddress"].ToString();
                                if (lblDetailUserAgent != null) lblDetailUserAgent.Text = reader["UserAgent"].ToString();

                                // Format JSON values for better readability
                                string oldValues = reader["OldValues"].ToString();
                                string newValues = reader["NewValues"].ToString();

                                if (lblOldValues != null) lblOldValues.Text = FormatJson(oldValues);
                                if (lblNewValues != null) lblNewValues.Text = FormatJson(newValues);

                                // Show modal
                                ScriptManager.RegisterStartupScript(this, GetType(), "ShowModal", "showDetailsModal();", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error loading log details: " + ex.Message, "error");
            }
        }

        private string FormatJson(string json)
        {
            if (string.IsNullOrEmpty(json)) return "No data";

            try
            {
                // Simple formatting for JSON-like strings
                return json.Replace("{", "{\n  ")
                          .Replace(",", ",\n  ")
                          .Replace("}", "\n}");
            }
            catch
            {
                return json;
            }
        }

        protected void btnExportCSV_Click(object sender, EventArgs e)
        {
            ExportToCSV();
        }

        protected void btnExportPDF_Click(object sender, EventArgs e)
        {
            ShowNotification("PDF export feature coming soon!", "success");
        }

        private void ExportToCSV()
        {
            try
            {
                Response.Clear();
                Response.Buffer = true;
                Response.AddHeader("content-disposition", "attachment;filename=AuditLog_" + DateTime.Now.ToString("yyyyMMdd") + ".csv");
                Response.Charset = "";
                Response.ContentType = "application/text";

                StringBuilder sb = new StringBuilder();

                // Add headers
                sb.Append("LogID,TableName,RecordID,Action,ChangedBy,ChangedDate,IPAddress\n");

                // Get data for export
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    var txtDateFrom = GetTxtDateFrom();
                    var txtDateTo = GetTxtDateTo();

                    string query = @"SELECT LogID, TableName, RecordID, Action, ChangedBy, ChangedDate, IPAddress 
                               FROM AuditLog 
                               WHERE CAST(ChangedDate AS DATE) BETWEEN @DateFrom AND @DateTo
                               ORDER BY ChangedDate DESC";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@DateFrom", txtDateFrom?.Text ?? DateTime.Now.AddDays(-30).ToString("yyyy-MM-dd"));
                        cmd.Parameters.AddWithValue("@DateTo", txtDateTo?.Text ?? DateTime.Now.ToString("yyyy-MM-dd"));

                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                sb.Append(reader["LogID"].ToString() + ",");
                                sb.Append(reader["TableName"].ToString() + ",");
                                sb.Append(reader["RecordID"].ToString() + ",");
                                sb.Append(reader["Action"].ToString() + ",");
                                sb.Append(reader["ChangedBy"].ToString() + ",");
                                sb.Append(Convert.ToDateTime(reader["ChangedDate"]).ToString("yyyy-MM-dd HH:mm") + ",");
                                sb.Append(reader["IPAddress"].ToString() + "\n");
                            }
                        }
                    }
                }

                Response.Output.Write(sb.ToString());
                Response.Flush();
                Response.End();
            }
            catch (Exception ex)
            {
                ShowNotification("Error exporting CSV: " + ex.Message, "error");
            }
        }

        private void UpdateSummary()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    var txtDateFrom = GetTxtDateFrom();
                    var txtDateTo = GetTxtDateTo();
                    var gvAuditLog = GetGvAuditLog();
                    var lblSummary = GetLblSummary();

                    if (txtDateFrom == null || txtDateTo == null || gvAuditLog == null || lblSummary == null)
                        return;

                    string query = "SELECT COUNT(*) FROM AuditLog WHERE CAST(ChangedDate AS DATE) BETWEEN @DateFrom AND @DateTo";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@DateFrom", txtDateFrom.Text);
                        cmd.Parameters.AddWithValue("@DateTo", txtDateTo.Text);

                        con.Open();
                        int totalRecords = (int)cmd.ExecuteScalar();
                        int startRecord = (gvAuditLog.PageIndex * gvAuditLog.PageSize) + 1;
                        int endRecord = Math.Min((gvAuditLog.PageIndex + 1) * gvAuditLog.PageSize, totalRecords);

                        lblSummary.Text = $"Showing {startRecord}-{endRecord} of {totalRecords} records";
                    }
                }
            }
            catch (Exception )
            {
                var lblSummary = GetLblSummary();
                if (lblSummary != null)
                    lblSummary.Text = "Error loading summary";
            }
        }

        private void ShowNotification(string message, string type)
        {
            var notificationDiv = GetNotificationDiv();
            if (notificationDiv != null)
            {
                notificationDiv.InnerText = message;
                notificationDiv.Attributes["class"] = "notification " + type;
                notificationDiv.Style["display"] = "block";

                // Auto-hide after 5 seconds
                ScriptManager.RegisterStartupScript(this, GetType(), "HideNotification",
                    "setTimeout(function() { document.getElementById('" + notificationDiv.ClientID + "').style.display = 'none'; }, 5000);", true);
            }
            else
            {
                // Fallback: use ClientScript if notification div not found
                ClientScript.RegisterStartupScript(this.GetType(), "ShowAlert",
                    $"alert('{message.Replace("'", "\\'")}');", true);
            }
        }
    }
}