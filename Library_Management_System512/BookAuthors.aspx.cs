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
    public partial class BookAuthors : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBookAuthors();
                LoadBooks();
                LoadAuthors();
                LoadStatistics();
            }
        }

        private void LoadBookAuthors()
        {
            string query = @"
                SELECT ba.BookAuthorID, ba.BookID, ba.AuthorID, ba.IsPrimaryAuthor, ba.CreatedDate,
                       b.Title AS BookTitle, 
                       a.FirstName + ' ' + a.LastName AS AuthorName
                FROM BookAuthors ba
                INNER JOIN Books b ON ba.BookID = b.BookID
                INNER JOIN Authors a ON ba.AuthorID = a.AuthorID
                ORDER BY ba.CreatedDate DESC";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);

                        gvBookAuthors.DataSource = dt;
                        gvBookAuthors.DataBind();

                        rptBookAuthors.DataSource = dt;
                        rptBookAuthors.DataBind();

                        lblTotal.Text = $"Total: {dt.Rows.Count} relationships";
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

        private void LoadAuthors()
        {
            string query = "SELECT AuthorID, FirstName + ' ' + LastName AS AuthorName FROM Authors ORDER BY LastName, FirstName";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);

                        ddlAuthor.DataSource = dt;
                        ddlAuthor.DataTextField = "AuthorName";
                        ddlAuthor.DataValueField = "AuthorID";
                        ddlAuthor.DataBind();

                        ddlAuthorModal.DataSource = dt;
                        ddlAuthorModal.DataTextField = "AuthorName";
                        ddlAuthorModal.DataValueField = "AuthorID";
                        ddlAuthorModal.DataBind();
                    }
                }
            }
        }

        private void LoadStatistics()
        {
            string query = @"
                SELECT 
                    COUNT(*) AS TotalRelationships,
                    SUM(CASE WHEN IsPrimaryAuthor = 1 THEN 1 ELSE 0 END) AS PrimaryAuthors,
                    COUNT(DISTINCT AuthorID) AS UniqueAuthors
                FROM BookAuthors";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    connection.Open();
                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            totalRelationships.InnerText = reader["TotalRelationships"].ToString();
                            primaryAuthors.InnerText = reader["PrimaryAuthors"].ToString();
                            uniqueAuthors.InnerText = reader["UniqueAuthors"].ToString();
                        }
                    }
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string query = @"
                    INSERT INTO BookAuthors (BookID, AuthorID, IsPrimaryAuthor)
                    VALUES (@BookID, @AuthorID, @IsPrimaryAuthor)";

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@BookID", ddlBookModal.SelectedValue);
                        command.Parameters.AddWithValue("@AuthorID", ddlAuthorModal.SelectedValue);
                        command.Parameters.AddWithValue("@IsPrimaryAuthor", chkIsPrimaryAuthor.Checked);

                        connection.Open();
                        command.ExecuteNonQuery();
                    }
                }

                LoadBookAuthors();
                LoadStatistics();
                ClearForm();
                ScriptManager.RegisterStartupScript(this, GetType(), "success", "showToast('Book-author relationship added successfully!', 'success');", true);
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
            ddlAuthorModal.SelectedIndex = 0;
            chkIsPrimaryAuthor.Checked = true;
        }

        protected void gvBookAuthors_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditRelationship")
            {
                int relationshipId = Convert.ToInt32(e.CommandArgument);
                LoadRelationshipForEdit(relationshipId);
                // Scroll to add section
                ScriptManager.RegisterStartupScript(this, GetType(), "scrollToForm",
                    "document.querySelector('.add-relationship-section').scrollIntoView({ behavior: 'smooth' });", true);
            }
            else if (e.CommandName == "DeleteRelationship")
            {
                try
                {
                    int relationshipId = Convert.ToInt32(e.CommandArgument);
                    DeleteRelationship(relationshipId);
                    LoadBookAuthors();
                    LoadStatistics();
                    ScriptManager.RegisterStartupScript(this, GetType(), "success", "showToast('Book-author relationship deleted successfully!', 'success');", true);
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "error", $"showToast('Error: {ex.Message}', 'error');", true);
                }
            }
        }

        private void LoadRelationshipForEdit(int relationshipId)
        {
            string query = @"
                SELECT ba.*, b.Title AS BookTitle, a.FirstName + ' ' + a.LastName AS AuthorName
                FROM BookAuthors ba
                INNER JOIN Books b ON ba.BookID = b.BookID
                INNER JOIN Authors a ON ba.AuthorID = a.AuthorID
                WHERE ba.BookAuthorID = @BookAuthorID";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@BookAuthorID", relationshipId);
                    connection.Open();
                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            ddlBookModal.SelectedValue = reader["BookID"].ToString();
                            ddlAuthorModal.SelectedValue = reader["AuthorID"].ToString();
                            chkIsPrimaryAuthor.Checked = Convert.ToBoolean(reader["IsPrimaryAuthor"]);

                            // Change the title and button text for edit mode
                            ScriptManager.RegisterStartupScript(this, GetType(), "editMode",
                                "document.querySelector('.add-relationship-title').innerHTML = '<i class=\"fas fa-edit\"></i> Edit Book-Author Relationship';" +
                                "document.getElementById('" + btnSave.ClientID + "').innerText = 'Update Relationship';", true);
                        }
                    }
                }
            }
        }

        private void DeleteRelationship(int relationshipId)
        {
            string query = "DELETE FROM BookAuthors WHERE BookAuthorID = @BookAuthorID";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@BookAuthorID", relationshipId);
                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        protected void gvBookAuthors_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvBookAuthors.PageIndex = e.NewPageIndex;
            LoadBookAuthors();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            SearchBookAuthors();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            ddlBook.SelectedIndex = 0;
            ddlAuthor.SelectedIndex = 0;
            ddlAuthorRole.SelectedIndex = 0;
            LoadBookAuthors();
        }

        private void SearchBookAuthors()
        {
            string query = @"
                SELECT ba.BookAuthorID, ba.BookID, ba.AuthorID, ba.IsPrimaryAuthor, ba.CreatedDate,
                       b.Title AS BookTitle, 
                       a.FirstName + ' ' + a.LastName AS AuthorName
                FROM BookAuthors ba
                INNER JOIN Books b ON ba.BookID = b.BookID
                INNER JOIN Authors a ON ba.AuthorID = a.AuthorID
                WHERE (b.Title LIKE @Search OR a.FirstName + ' ' + a.LastName LIKE @Search)";

            if (!string.IsNullOrEmpty(ddlBook.SelectedValue))
            {
                query += " AND ba.BookID = @BookID";
            }

            if (!string.IsNullOrEmpty(ddlAuthor.SelectedValue))
            {
                query += " AND ba.AuthorID = @AuthorID";
            }

            if (!string.IsNullOrEmpty(ddlAuthorRole.SelectedValue))
            {
                query += " AND ba.IsPrimaryAuthor = @IsPrimaryAuthor";
            }

            query += " ORDER BY ba.CreatedDate DESC";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@Search", "%" + txtSearch.Text + "%");

                    if (!string.IsNullOrEmpty(ddlBook.SelectedValue))
                    {
                        command.Parameters.AddWithValue("@BookID", ddlBook.SelectedValue);
                    }

                    if (!string.IsNullOrEmpty(ddlAuthor.SelectedValue))
                    {
                        command.Parameters.AddWithValue("@AuthorID", ddlAuthor.SelectedValue);
                    }

                    if (!string.IsNullOrEmpty(ddlAuthorRole.SelectedValue))
                    {
                        command.Parameters.AddWithValue("@IsPrimaryAuthor", ddlAuthorRole.SelectedValue);
                    }

                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);

                        gvBookAuthors.DataSource = dt;
                        gvBookAuthors.DataBind();

                        rptBookAuthors.DataSource = dt;
                        rptBookAuthors.DataBind();

                        lblTotal.Text = $"Total: {dt.Rows.Count} relationships";
                    }
                }
            }
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = GetBookAuthorsData();
                ExportToCSV(dt, "BookAuthors_" + DateTime.Now.ToString("yyyyMMdd_HHmmss") + ".csv");
                ScriptManager.RegisterStartupScript(this, GetType(), "success", "showToast('Book authors exported successfully!', 'success');", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "error", $"showToast('Error exporting data: {ex.Message}', 'error');", true);
            }
        }

        private DataTable GetBookAuthorsData()
        {
            string query = @"
                SELECT ba.BookAuthorID, ba.BookID, ba.AuthorID, ba.IsPrimaryAuthor, ba.CreatedDate,
                       b.Title AS BookTitle, b.ISBN,
                       a.FirstName + ' ' + a.LastName AS AuthorName, a.Email
                FROM BookAuthors ba
                INNER JOIN Books b ON ba.BookID = b.BookID
                INNER JOIN Authors a ON ba.AuthorID = a.AuthorID";

            // Apply the same filters as in SearchBookAuthors method
            bool hasFilters = false;
            var conditions = new StringBuilder();
            var parameters = new System.Collections.Generic.List<SqlParameter>();

            // Check if search is applied
            if (!string.IsNullOrEmpty(txtSearch.Text))
            {
                hasFilters = true;
                conditions.Append(" WHERE (b.Title LIKE @Search OR a.FirstName + ' ' + a.LastName LIKE @Search)");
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
                conditions.Append(" ba.BookID = @BookID");
                parameters.Add(new SqlParameter("@BookID", ddlBook.SelectedValue));
            }

            // Check if author filter is applied
            if (!string.IsNullOrEmpty(ddlAuthor.SelectedValue))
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
                conditions.Append(" ba.AuthorID = @AuthorID");
                parameters.Add(new SqlParameter("@AuthorID", ddlAuthor.SelectedValue));
            }

            // Check if role filter is applied
            if (!string.IsNullOrEmpty(ddlAuthorRole.SelectedValue))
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
                conditions.Append(" ba.IsPrimaryAuthor = @IsPrimaryAuthor");
                parameters.Add(new SqlParameter("@IsPrimaryAuthor", ddlAuthorRole.SelectedValue));
            }

            query += conditions.ToString() + " ORDER BY ba.CreatedDate DESC";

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
                    case "BookAuthorID":
                        columnName = "Relationship ID";
                        break;
                    case "BookTitle":
                        columnName = "Book Title";
                        break;
                    case "AuthorName":
                        columnName = "Author Name";
                        break;
                    case "IsPrimaryAuthor":
                        columnName = "Primary Author";
                        break;
                    case "CreatedDate":
                        columnName = "Created Date";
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