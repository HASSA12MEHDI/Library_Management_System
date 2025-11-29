using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Library_Management_System512
{
    public partial class BookCopies : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBookCopies();
                LoadBooks();
                LoadStatistics();
                // Set default date to today
                txtAcquisitionDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                txtCopyNumber.Text = "1";
            }
        }

        private void LoadBookCopies()
        {
            string query = @"
                SELECT bc.CopyID, bc.Barcode, bc.CopyNumber, bc.AcquisitionDate, bc.AcquisitionPrice, 
                       bc.Condition, bc.CurrentStatus, bc.Notes,
                       b.Title AS BookTitle
                FROM BookCopies bc
                INNER JOIN Books b ON bc.BookID = b.BookID
                ORDER BY bc.CopyID DESC";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);

                        gvBookCopies.DataSource = dt;
                        gvBookCopies.DataBind();

                        rptBookCopies.DataSource = dt;
                        rptBookCopies.DataBind();

                        lblTotal.Text = $"Total: {dt.Rows.Count} copies";
                    }
                }
            }
        }

        private void LoadBooks()
        {
            string query = "SELECT BookID, Title FROM Books ORDER BY Title";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);

                        ddlBook.DataSource = dt;
                        ddlBook.DataTextField = "Title";
                        ddlBook.DataValueField = "BookID";
                        ddlBook.DataBind();

                        ddlBookModal.DataSource = dt;
                        ddlBookModal.DataTextField = "Title";
                        ddlBookModal.DataValueField = "BookID";
                        ddlBookModal.DataBind();
                    }
                }
            }
        }

        private void LoadStatistics()
        {
            string query = @"
                SELECT 
                    COUNT(*) AS TotalCopies,
                    SUM(CASE WHEN CurrentStatus = 'Available' THEN 1 ELSE 0 END) AS AvailableCopies,
                    SUM(CASE WHEN CurrentStatus = 'Checked Out' THEN 1 ELSE 0 END) AS CheckedOutCopies,
                    SUM(CASE WHEN CurrentStatus IN ('Damaged', 'Lost') THEN 1 ELSE 0 END) AS DamagedCopies
                FROM BookCopies";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    connection.Open();
                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            totalCopies.InnerText = reader["TotalCopies"].ToString();
                            availableCopies.InnerText = reader["AvailableCopies"].ToString();
                            checkedOutCopies.InnerText = reader["CheckedOutCopies"].ToString();
                            damagedCopies.InnerText = reader["DamagedCopies"].ToString();
                        }
                    }
                }
            }
        }

        protected string GetStatusClass(string status)
        {
            switch (status)
            {
                case "Available":
                    return "available";
                case "Checked Out":
                    return "checked-out";
                case "Under Maintenance":
                    return "maintenance";
                case "Damaged":
                    return "damaged";
                case "Lost":
                    return "lost";
                default:
                    return "available";
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string query = @"
                    INSERT INTO BookCopies (BookID, Barcode, CopyNumber, AcquisitionDate, AcquisitionPrice, Condition, CurrentStatus, Notes)
                    VALUES (@BookID, @Barcode, @CopyNumber, @AcquisitionDate, @AcquisitionPrice, @Condition, @CurrentStatus, @Notes)";

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@BookID", ddlBookModal.SelectedValue);
                        command.Parameters.AddWithValue("@Barcode", txtBarcode.Text);
                        command.Parameters.AddWithValue("@CopyNumber", txtCopyNumber.Text);
                        command.Parameters.AddWithValue("@AcquisitionDate", txtAcquisitionDate.Text);
                        command.Parameters.AddWithValue("@AcquisitionPrice", txtAcquisitionPrice.Text);
                        command.Parameters.AddWithValue("@Condition", ddlConditionModal.SelectedValue);
                        command.Parameters.AddWithValue("@CurrentStatus", ddlStatusModal.SelectedValue);
                        command.Parameters.AddWithValue("@Notes", txtNotes.Text);

                        connection.Open();
                        command.ExecuteNonQuery();
                    }
                }

                LoadBookCopies();
                LoadStatistics();
                ClearForm();
                ScriptManager.RegisterStartupScript(this, GetType(), "success", "showToast('Book copy added successfully!', 'success');", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "error", $"showToast('Error: {ex.Message}', 'error');", true);
            }
        }

        protected void btnClearForm_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            ddlBookModal.SelectedIndex = 0;
            txtBarcode.Text = string.Empty;
            txtCopyNumber.Text = "1";
            txtAcquisitionDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            txtAcquisitionPrice.Text = string.Empty;
            ddlConditionModal.SelectedIndex = 1; // Default to "Good"
            ddlStatusModal.SelectedIndex = 0; // Default to "Available"
            txtNotes.Text = string.Empty;
        }

        protected void gvBookCopies_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditCopy")
            {
                int copyId = Convert.ToInt32(e.CommandArgument);
                LoadCopyForEdit(copyId);
                // Scroll to add section
                ScriptManager.RegisterStartupScript(this, GetType(), "scrollToForm",
                    "document.querySelector('.add-copy-section').scrollIntoView({ behavior: 'smooth' });", true);
            }
            else if (e.CommandName == "DeleteCopy")
            {
                try
                {
                    int copyId = Convert.ToInt32(e.CommandArgument);
                    DeleteCopy(copyId);
                    LoadBookCopies();
                    LoadStatistics();
                    ScriptManager.RegisterStartupScript(this, GetType(), "success", "showToast('Book copy deleted successfully!', 'success');", true);
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "error", $"showToast('Error: {ex.Message}', 'error');", true);
                }
            }
        }

        private void LoadCopyForEdit(int copyId)
        {
            string query = @"
                SELECT bc.*, b.Title AS BookTitle
                FROM BookCopies bc
                INNER JOIN Books b ON bc.BookID = b.BookID
                WHERE bc.CopyID = @CopyID";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@CopyID", copyId);
                    connection.Open();
                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            ddlBookModal.SelectedValue = reader["BookID"].ToString();
                            txtBarcode.Text = reader["Barcode"].ToString();
                            txtCopyNumber.Text = reader["CopyNumber"].ToString();
                            txtAcquisitionDate.Text = Convert.ToDateTime(reader["AcquisitionDate"]).ToString("yyyy-MM-dd");
                            txtAcquisitionPrice.Text = reader["AcquisitionPrice"].ToString();
                            ddlConditionModal.SelectedValue = reader["Condition"].ToString();
                            ddlStatusModal.SelectedValue = reader["CurrentStatus"].ToString();
                            txtNotes.Text = reader["Notes"].ToString();

                            // Change the title and button text for edit mode
                            ScriptManager.RegisterStartupScript(this, GetType(), "editMode",
                                "document.querySelector('.add-copy-title').innerHTML = '<i class=\"fas fa-edit\"></i> Edit Book Copy';" +
                                "document.getElementById('" + btnSave.ClientID + "').innerText = 'Update Copy';", true);
                        }
                    }
                }
            }
        }

        private void DeleteCopy(int copyId)
        {
            string query = "DELETE FROM BookCopies WHERE CopyID = @CopyID";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@CopyID", copyId);
                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        protected void gvBookCopies_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvBookCopies.PageIndex = e.NewPageIndex;
            LoadBookCopies();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            SearchBookCopies();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            ddlBook.SelectedIndex = 0;
            ddlCondition.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            LoadBookCopies();
        }

        private void SearchBookCopies()
        {
            string query = @"
                SELECT bc.CopyID, bc.Barcode, bc.CopyNumber, bc.AcquisitionDate, bc.AcquisitionPrice, 
                       bc.Condition, bc.CurrentStatus, bc.Notes,
                       b.Title AS BookTitle
                FROM BookCopies bc
                INNER JOIN Books b ON bc.BookID = b.BookID
                WHERE (bc.Barcode LIKE @Search OR b.Title LIKE @Search)";

            if (!string.IsNullOrEmpty(ddlBook.SelectedValue))
            {
                query += " AND bc.BookID = @BookID";
            }

            if (!string.IsNullOrEmpty(ddlCondition.SelectedValue))
            {
                query += " AND bc.Condition = @Condition";
            }

            if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
            {
                query += " AND bc.CurrentStatus = @Status";
            }

            query += " ORDER BY bc.CopyID DESC";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@Search", "%" + txtSearch.Text + "%");

                    if (!string.IsNullOrEmpty(ddlBook.SelectedValue))
                    {
                        command.Parameters.AddWithValue("@BookID", ddlBook.SelectedValue);
                    }

                    if (!string.IsNullOrEmpty(ddlCondition.SelectedValue))
                    {
                        command.Parameters.AddWithValue("@Condition", ddlCondition.SelectedValue);
                    }

                    if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
                    {
                        command.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                    }

                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);

                        gvBookCopies.DataSource = dt;
                        gvBookCopies.DataBind();

                        rptBookCopies.DataSource = dt;
                        rptBookCopies.DataBind();

                        lblTotal.Text = $"Total: {dt.Rows.Count} copies";
                    }
                }
            }
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = GetBookCopiesData();
                ExportToCSV(dt, "BookCopies_" + DateTime.Now.ToString("yyyyMMdd_HHmmss") + ".csv");
                ScriptManager.RegisterStartupScript(this, GetType(), "success", "showToast('Book copies exported successfully!', 'success');", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "error", $"showToast('Error exporting data: {ex.Message}', 'error');", true);
            }
        }

        private DataTable GetBookCopiesData()
        {
            string query = @"
                SELECT bc.CopyID, bc.Barcode, bc.CopyNumber, bc.AcquisitionDate, bc.AcquisitionPrice, 
                       bc.Condition, bc.CurrentStatus, bc.Notes,
                       b.Title AS BookTitle, b.ISBN
                FROM BookCopies bc
                INNER JOIN Books b ON bc.BookID = b.BookID";

            // Apply same filters as in SearchBookCopies method
            bool hasFilters = false;
            var conditions = new StringBuilder();
            var parameters = new System.Collections.Generic.List<SqlParameter>();

            // Check if search is applied
            if (!string.IsNullOrEmpty(txtSearch.Text))
            {
                hasFilters = true;
                conditions.Append(" WHERE (bc.Barcode LIKE @Search OR b.Title LIKE @Search)");
                parameters.Add(new SqlParameter("@Search", "%" + txtSearch.Text + "%"));
            }

            // Check if book filter is applied
            if (!string.IsNullOrEmpty(ddlBook.SelectedValue))
            {
                if (!hasFilters)
                {
                    conditions.Append(" WHERE");
                    hasFilters = true;
                }
                else
                {
                    conditions.Append(" AND");
                }
                conditions.Append(" bc.BookID = @BookID");
                parameters.Add(new SqlParameter("@BookID", ddlBook.SelectedValue));
            }

            // Check if condition filter is applied
            if (!string.IsNullOrEmpty(ddlCondition.SelectedValue))
            {
                if (!hasFilters)
                {
                    conditions.Append(" WHERE");
                    hasFilters = true;
                }
                else
                {
                    conditions.Append(" AND");
                }
                conditions.Append(" bc.Condition = @Condition");
                parameters.Add(new SqlParameter("@Condition", ddlCondition.SelectedValue));
            }

            // Check if status filter is applied
            if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
            {
                if (!hasFilters)
                {
                    conditions.Append(" WHERE");
                    hasFilters = true;
                }
                else
                {
                    conditions.Append(" AND");
                }
                conditions.Append(" bc.CurrentStatus = @Status");
                parameters.Add(new SqlParameter("@Status", ddlStatus.SelectedValue));
            }

            query += conditions.ToString() + " ORDER BY bc.CopyID DESC";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddRange(parameters.ToArray());
                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        return dt;
                    }
                }
            }
        }

        private void ExportToCSV(DataTable dt, string fileName)
        {
            Response.Clear();
            Response.Buffer = true;
            Response.AddHeader("content-disposition", $"attachment;filename={fileName}");
            Response.Charset = "";
            Response.ContentType = "application/text";

            StringBuilder sb = new StringBuilder();

            // Add headers
            for (int i = 0; i < dt.Columns.Count; i++)
            {
                // Format column names to be more readable
                string columnName = dt.Columns[i].ColumnName;
                switch (columnName)
                {
                    case "CopyID":
                        columnName = "Copy ID";
                        break;
                    case "BookTitle":
                        columnName = "Book Title";
                        break;
                    case "CopyNumber":
                        columnName = "Copy #";
                        break;
                    case "AcquisitionDate":
                        columnName = "Acquisition Date";
                        break;
                    case "AcquisitionPrice":
                        columnName = "Acquisition Price";
                        break;
                    case "CurrentStatus":
                        columnName = "Current Status";
                        break;
                }
                sb.Append(columnName);
                if (i < dt.Columns.Count - 1)
                {
                    sb.Append(",");
                }
            }
            sb.AppendLine();

            // Add data rows
            foreach (DataRow dr in dt.Rows)
            {
                for (int i = 0; i < dt.Columns.Count; i++)
                {
                    // Handle special characters in CSV
                    string value = dr[i].ToString();
                    if (value.Contains(",") || value.Contains("\"") || value.Contains("\n"))
                    {
                        // Escape quotes and wrap in quotes if needed
                        value = value.Replace("\"", "\"\"");
                        sb.Append($"\"{value}\"");
                    }
                    else
                    {
                        sb.Append(value);
                    }

                    if (i < dt.Columns.Count - 1)
                    {
                        sb.Append(",");
                    }
                }
                sb.AppendLine();
            }

            Response.Output.Write(sb.ToString());
            Response.Flush();
            Response.End();
        }
    }
}