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
    public partial class BookReviews : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBookReviews();
                LoadBooks();
                LoadMembers();
                LoadStatistics();
            }
        }

        private void LoadBookReviews()
        {
            try
            {
                string query = @"
                    SELECT r.ReviewID, r.BookID, r.MemberID, r.Rating, r.ReviewTitle, r.ReviewText, 
                           r.IsApproved, r.HelpfulVotes, r.CreatedDate, r.UpdatedDate,
                           b.Title AS BookTitle, 
                           m.FirstName + ' ' + m.LastName AS MemberName
                    FROM BookReviews r
                    INNER JOIN Books b ON r.BookID = b.BookID
                    INNER JOIN Members m ON r.MemberID = m.MemberID
                    ORDER BY r.CreatedDate DESC";

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            gvBookReviews.DataSource = dt;
                            gvBookReviews.DataBind();

                            rptBookReviews.DataSource = dt;
                            rptBookReviews.DataBind();

                            lblTotal.Text = $"Total: {dt.Rows.Count} reviews";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError("Error loading book reviews: " + ex.Message);
            }
        }

        private void LoadBooks()
        {
            try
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
            catch (Exception ex)
            {
                ShowError("Error loading books: " + ex.Message);
            }
        }

        private void LoadMembers()
        {
            try
            {
                string query = "SELECT MemberID, FirstName + ' ' + LastName AS MemberName FROM Members ORDER BY LastName, FirstName";

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            ddlMember.DataSource = dt;
                            ddlMember.DataTextField = "MemberName";
                            ddlMember.DataValueField = "MemberID";
                            ddlMember.DataBind();

                            ddlMemberModal.DataSource = dt;
                            ddlMemberModal.DataTextField = "MemberName";
                            ddlMemberModal.DataValueField = "MemberID";
                            ddlMemberModal.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError("Error loading members: " + ex.Message);
            }
        }

        private void LoadStatistics()
        {
            try
            {
                string query = @"
                    SELECT 
                        COUNT(*) AS TotalReviews,
                        SUM(CASE WHEN IsApproved = 1 THEN 1 ELSE 0 END) AS ApprovedReviews,
                        SUM(CASE WHEN IsApproved = 0 THEN 1 ELSE 0 END) AS PendingReviews,
                        AVG(CAST(Rating AS FLOAT)) AS AvgRating
                    FROM BookReviews";

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        connection.Open();
                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                totalReviews.InnerText = reader["TotalReviews"] != DBNull.Value ? reader["TotalReviews"].ToString() : "0";
                                approvedReviews.InnerText = reader["ApprovedReviews"] != DBNull.Value ? reader["ApprovedReviews"].ToString() : "0";
                                pendingReviews.InnerText = reader["PendingReviews"] != DBNull.Value ? reader["PendingReviews"].ToString() : "0";

                                if (reader["AvgRating"] != DBNull.Value)
                                {
                                    avgRating.InnerText = Convert.ToDecimal(reader["AvgRating"]).ToString("0.0");
                                }
                                else
                                {
                                    avgRating.InnerText = "0.0";
                                }
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError("Error loading statistics: " + ex.Message);
            }
        }

        protected string GetRatingStars(int rating)
        {
            StringBuilder stars = new StringBuilder();
            for (int i = 1; i <= 5; i++)
            {
                if (i <= rating)
                {
                    stars.Append("<span class=\"star\">★</span>");
                }
                else
                {
                    stars.Append("<span class=\"star empty\">★</span>");
                }
            }
            return stars.ToString();
        }

        protected string IfNeedsReadMore(string reviewText)
        {
            if (!string.IsNullOrEmpty(reviewText) && reviewText.Length > 200)
            {
                return $"<a href=\"javascript:void(0);\" class=\"read-more\" onclick=\"toggleReadMore('{reviewText}')\">Read more</a>";
            }
            return string.Empty;
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                int rating = 0;
                if (!string.IsNullOrEmpty(hfRating.Value))
                {
                    int.TryParse(hfRating.Value, out rating);
                }

                if (rating < 1 || rating > 5)
                {
                    ShowError("Please select a rating between 1 and 5");
                    return;
                }

                if (string.IsNullOrEmpty(txtReviewTitle.Text) || string.IsNullOrEmpty(txtReviewText.Text))
                {
                    ShowError("Please fill in all required fields");
                    return;
                }

                string query = @"
                    INSERT INTO BookReviews (BookID, MemberID, Rating, ReviewTitle, ReviewText, IsApproved, HelpfulVotes)
                    VALUES (@BookID, @MemberID, @Rating, @ReviewTitle, @ReviewText, @IsApproved, @HelpfulVotes)";

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@BookID", ddlBookModal.SelectedValue);
                        command.Parameters.AddWithValue("@MemberID", ddlMemberModal.SelectedValue);
                        command.Parameters.AddWithValue("@Rating", rating);
                        command.Parameters.AddWithValue("@ReviewTitle", txtReviewTitle.Text);
                        command.Parameters.AddWithValue("@ReviewText", txtReviewText.Text);
                        command.Parameters.AddWithValue("@IsApproved", chkIsApproved.Checked);
                        command.Parameters.AddWithValue("@HelpfulVotes", txtHelpfulVotes.Text);

                        connection.Open();
                        command.ExecuteNonQuery();
                    }
                }

                LoadBookReviews();
                LoadStatistics();
                ClearForm();
                ShowSuccess("Book review added successfully!");
            }
            catch (Exception ex)
            {
                ShowError("Error: " + ex.Message);
            }
        }

        protected void btnClearForm_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            ddlBookModal.SelectedIndex = 0;
            ddlMemberModal.SelectedIndex = 0;
            hfRating.Value = "0";
            txtReviewTitle.Text = string.Empty;
            txtReviewText.Text = string.Empty;
            txtHelpfulVotes.Text = "0";
            chkIsApproved.Checked = false;

            ClientScript.RegisterStartupScript(this.GetType(), "resetRating",
                "document.querySelectorAll('.rating-star').forEach(s => s.classList.remove('active'));", true);
        }

        // GridView Command Handler
        protected void gvBookReviews_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "EditReview")
                {
                    int reviewId = Convert.ToInt32(e.CommandArgument);
                    LoadReviewForEdit(reviewId);
                    ClientScript.RegisterStartupScript(this.GetType(), "scrollToForm",
                        "document.querySelector('.add-review-section').scrollIntoView({ behavior: 'smooth' });", true);
                }
                else if (e.CommandName == "DeleteReview")
                {
                    int reviewId = Convert.ToInt32(e.CommandArgument);
                    DeleteReview(reviewId);
                    LoadBookReviews();
                    LoadStatistics();
                    ShowSuccess("Book review deleted successfully!");
                }
            }
            catch (Exception ex)
            {
                ShowError("Error: " + ex.Message);
            }
        }

        // Repeater Command Handler - THIS WAS MISSING AND IS THE FIX
        protected void rptBookReviews_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "EditReview")
                {
                    int reviewId = Convert.ToInt32(e.CommandArgument);
                    LoadReviewForEdit(reviewId);
                    ClientScript.RegisterStartupScript(this.GetType(), "scrollToForm",
                        "document.querySelector('.add-review-section').scrollIntoView({ behavior: 'smooth' });", true);
                }
                else if (e.CommandName == "DeleteReview")
                {
                    int reviewId = Convert.ToInt32(e.CommandArgument);
                    DeleteReview(reviewId);
                    LoadBookReviews();
                    LoadStatistics();
                    ShowSuccess("Book review deleted successfully!");
                }
            }
            catch (Exception ex)
            {
                ShowError("Error: " + ex.Message);
            }
        }

        private void LoadReviewForEdit(int reviewId)
        {
            try
            {
                string query = @"
                    SELECT r.*, b.Title AS BookTitle, 
                           m.FirstName + ' ' + m.LastName AS MemberName
                    FROM BookReviews r
                    INNER JOIN Books b ON r.BookID = b.BookID
                    INNER JOIN Members m ON r.MemberID = m.MemberID
                    WHERE r.ReviewID = @ReviewID";

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@ReviewID", reviewId);
                        connection.Open();
                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                ddlBookModal.SelectedValue = reader["BookID"].ToString();
                                ddlMemberModal.SelectedValue = reader["MemberID"].ToString();
                                hfRating.Value = reader["Rating"].ToString();
                                txtReviewTitle.Text = reader["ReviewTitle"].ToString();
                                txtReviewText.Text = reader["ReviewText"].ToString();
                                txtHelpfulVotes.Text = reader["HelpfulVotes"].ToString();
                                chkIsApproved.Checked = Convert.ToBoolean(reader["IsApproved"]);

                                ClientScript.RegisterStartupScript(this.GetType(), "updateRating",
                                    $"updateRatingStars({reader["Rating"]});", true);

                                btnSave.Text = "Update Review";
                                ViewState["ReviewID"] = reviewId;

                                ClientScript.RegisterStartupScript(this.GetType(), "editMode",
                                    "document.querySelector('.add-review-title').innerHTML = '<i class=\"fas fa-edit\"></i> Edit Book Review';", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError("Error loading review for edit: " + ex.Message);
            }
        }

        private void DeleteReview(int reviewId)
        {
            try
            {
                string query = "DELETE FROM BookReviews WHERE ReviewID = @ReviewID";

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@ReviewID", reviewId);
                        connection.Open();
                        command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError("Error deleting review: " + ex.Message);
            }
        }

        protected void gvBookReviews_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvBookReviews.PageIndex = e.NewPageIndex;
            LoadBookReviews();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            SearchBookReviews();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            ddlBook.SelectedIndex = 0;
            ddlMember.SelectedIndex = 0;
            ddlRating.SelectedIndex = 0;
            ddlApprovalStatus.SelectedIndex = 0;
            LoadBookReviews();
        }

        private void SearchBookReviews()
        {
            try
            {
                string query = @"
                    SELECT r.ReviewID, r.BookID, r.MemberID, r.Rating, r.ReviewTitle, r.ReviewText, 
                           r.IsApproved, r.HelpfulVotes, r.CreatedDate, r.UpdatedDate,
                           b.Title AS BookTitle, 
                           m.FirstName + ' ' + m.LastName AS MemberName
                    FROM BookReviews r
                    INNER JOIN Books b ON r.BookID = b.BookID
                    INNER JOIN Members m ON r.MemberID = m.MemberID
                    WHERE (r.ReviewTitle LIKE @Search OR r.ReviewText LIKE @Search OR b.Title LIKE @Search OR m.FirstName + ' ' + m.LastName LIKE @Search)";

                if (!string.IsNullOrEmpty(ddlBook.SelectedValue))
                {
                    query += " AND r.BookID = @BookID";
                }

                if (!string.IsNullOrEmpty(ddlMember.SelectedValue))
                {
                    query += " AND r.MemberID = @MemberID";
                }

                if (!string.IsNullOrEmpty(ddlRating.SelectedValue))
                {
                    query += " AND r.Rating = @Rating";
                }

                if (!string.IsNullOrEmpty(ddlApprovalStatus.SelectedValue))
                {
                    query += " AND r.IsApproved = @IsApproved";
                }

                query += " ORDER BY r.CreatedDate DESC";

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Search", "%" + txtSearch.Text + "%");

                        if (!string.IsNullOrEmpty(ddlBook.SelectedValue))
                        {
                            command.Parameters.AddWithValue("@BookID", ddlBook.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(ddlMember.SelectedValue))
                        {
                            command.Parameters.AddWithValue("@MemberID", ddlMember.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(ddlRating.SelectedValue))
                        {
                            command.Parameters.AddWithValue("@Rating", ddlRating.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(ddlApprovalStatus.SelectedValue))
                        {
                            command.Parameters.AddWithValue("@IsApproved", ddlApprovalStatus.SelectedValue);
                        }

                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            gvBookReviews.DataSource = dt;
                            gvBookReviews.DataBind();

                            rptBookReviews.DataSource = dt;
                            rptBookReviews.DataBind();

                            lblTotal.Text = $"Total: {dt.Rows.Count} reviews";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError("Error searching book reviews: " + ex.Message);
            }
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = GetBookReviewsData();
                ExportToCSV(dt, "BookReviews_" + DateTime.Now.ToString("yyyyMMdd_HHmmss") + ".csv");
                ShowSuccess("Book reviews exported successfully!");
            }
            catch (Exception ex)
            {
                ShowError("Error exporting data: " + ex.Message);
            }
        }

        private DataTable GetBookReviewsData()
        {
            try
            {
                string query = @"
                    SELECT r.ReviewID, r.BookID, r.MemberID, r.Rating, r.ReviewTitle, r.ReviewText, 
                           r.IsApproved, r.HelpfulVotes, r.CreatedDate, r.UpdatedDate,
                           b.Title AS BookTitle, b.ISBN,
                           m.FirstName + ' ' + m.LastName AS MemberName, m.Email
                    FROM BookReviews r
                    INNER JOIN Books b ON r.BookID = b.BookID
                    INNER JOIN Members m ON r.MemberID = m.MemberID";

                bool hasFilters = false;
                var conditions = new StringBuilder();
                var parameters = new System.Collections.Generic.List<SqlParameter>();

                if (!string.IsNullOrEmpty(txtSearch.Text))
                {
                    hasFilters = true;
                    conditions.Append(" WHERE (r.ReviewTitle LIKE @Search OR r.ReviewText LIKE @Search OR b.Title LIKE @Search OR m.FirstName + ' ' + m.LastName LIKE @Search)");
                    parameters.Add(new SqlParameter("@Search", "%" + txtSearch.Text + "%"));
                }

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
                    conditions.Append(" r.BookID = @BookID");
                    parameters.Add(new SqlParameter("@BookID", ddlBook.SelectedValue));
                }

                if (!string.IsNullOrEmpty(ddlMember.SelectedValue))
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
                    conditions.Append(" r.MemberID = @MemberID");
                    parameters.Add(new SqlParameter("@MemberID", ddlMember.SelectedValue));
                }

                if (!string.IsNullOrEmpty(ddlRating.SelectedValue))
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
                    conditions.Append(" r.Rating = @Rating");
                    parameters.Add(new SqlParameter("@Rating", ddlRating.SelectedValue));
                }

                if (!string.IsNullOrEmpty(ddlApprovalStatus.SelectedValue))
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
                    conditions.Append(" r.IsApproved = @IsApproved");
                    parameters.Add(new SqlParameter("@IsApproved", ddlApprovalStatus.SelectedValue));
                }

                query += conditions.ToString() + " ORDER BY r.CreatedDate DESC";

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
            catch (Exception ex)
            {
                ShowError("Error getting book reviews data: " + ex.Message);
                return new DataTable();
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

            for (int i = 0; i < dt.Columns.Count; i++)
            {
                string columnName = dt.Columns[i].ColumnName;
                switch (columnName)
                {
                    case "ReviewID": columnName = "Review ID"; break;
                    case "BookTitle": columnName = "Book Title"; break;
                    case "MemberName": columnName = "Member Name"; break;
                    case "ReviewTitle": columnName = "Review Title"; break;
                    case "ReviewText": columnName = "Review Text"; break;
                    case "IsApproved": columnName = "Approved"; break;
                    case "HelpfulVotes": columnName = "Helpful Votes"; break;
                    case "CreatedDate": columnName = "Created Date"; break;
                    case "UpdatedDate": columnName = "Updated Date"; break;
                }
                sb.Append(columnName);
                if (i < dt.Columns.Count - 1)
                {
                    sb.Append(",");
                }
            }
            sb.AppendLine();

            foreach (DataRow dr in dt.Rows)
            {
                for (int i = 0; i < dt.Columns.Count; i++)
                {
                    string value = dr[i].ToString();
                    if (value.Contains(",") || value.Contains("\"") || value.Contains("\n"))
                    {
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

        private void ShowError(string message)
        {
            // Use ClientScriptManager for standard postbacks
            ClientScript.RegisterStartupScript(this.GetType(), "error", $"showToast('{message}', 'error');", true);
        }

        private void ShowSuccess(string message)
        {
            // Use ClientScriptManager for standard postbacks
            ClientScript.RegisterStartupScript(this.GetType(), "success", $"showToast('{message}', 'success');", true);
        }
    }
}