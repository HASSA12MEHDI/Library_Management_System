using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Library_Management_System512
{
    public partial class Categories : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadParentCategories();
                LoadCategoryHierarchy();
            }
        }

        private void LoadCategories(string searchTerm = "")
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT c.CategoryID, c.CategoryName, c.CategoryCode, c.Description, 
                            c.ParentCategoryID, c.CreatedDate, c.UpdatedDate,
                            ISNULL(books.BookCount, 0) AS BookCount,
                            ISNULL(subcats.SubcategoryCount, 0) AS SubcategoryCount
                            FROM Categories c
                            LEFT JOIN (
                                SELECT CategoryID, COUNT(*) AS BookCount
                                FROM Books
                                GROUP BY CategoryID
                            ) books ON c.CategoryID = books.CategoryID
                            LEFT JOIN (
                                SELECT ParentCategoryID, COUNT(*) AS SubcategoryCount
                                FROM Categories
                                WHERE ParentCategoryID IS NOT NULL
                                GROUP BY ParentCategoryID
                            ) subcats ON c.CategoryID = subcats.ParentCategoryID";

                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        query += " WHERE c.CategoryName LIKE @SearchTerm OR c.CategoryCode LIKE @SearchTerm";
                    }

                    query += " ORDER BY c.CategoryName";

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

                            if (dt.Rows.Count > 0)
                            {
                                pnlCategoriesList.Visible = true;
                                pnlEmptyCategories.Visible = false;
                                rptCategories.DataSource = dt;
                                rptCategories.DataBind();
                            }
                            else
                            {
                                pnlCategoriesList.Visible = false;
                                pnlEmptyCategories.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load categories: " + ex.Message, "error");
            }
        }
        private void LoadParentCategories()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);

                            // Add a "None" option at the beginning
                            DataRow noneRow = dt.NewRow();
                            noneRow["CategoryID"] = 0;
                            noneRow["CategoryName"] = "-- None --";
                            dt.Rows.InsertAt(noneRow, 0);

                            ddlParentCategory.DataSource = dt;
                            ddlParentCategory.DataTextField = "CategoryName";
                            ddlParentCategory.DataValueField = "CategoryID";
                            ddlParentCategory.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load parent categories: " + ex.Message, "error");
            }
        }
        private void LoadCategoryHierarchy()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT CategoryID, CategoryName, CategoryCode, ParentCategoryID FROM Categories ORDER BY CategoryName";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);

                            // Build hierarchy
                            var hierarchy = BuildCategoryHierarchy(dt);

                            // Render hierarchy
                            string html = RenderCategoryHierarchy(hierarchy);
                            hierarchyContainer.InnerHtml = html;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load category hierarchy: " + ex.Message, "error");
            }
        }

        private List<CategoryNode> BuildCategoryHierarchy(DataTable dt)
        {
            var allCategories = new List<CategoryNode>();
            var categoryLookup = new Dictionary<int, CategoryNode>();

            // First pass: create all nodes
            foreach (DataRow row in dt.Rows)
            {
                var category = new CategoryNode
                {
                    CategoryID = Convert.ToInt32(row["CategoryID"]),
                    CategoryName = row["CategoryName"].ToString(),
                    CategoryCode = row["CategoryCode"].ToString(),
                    ParentCategoryID = row["ParentCategoryID"] != DBNull.Value ? Convert.ToInt32(row["ParentCategoryID"]) : (int?)null,
                    Children = new List<CategoryNode>()
                };

                allCategories.Add(category);
                categoryLookup[category.CategoryID] = category;
            }

            // Second pass: build hierarchy
            var rootCategories = new List<CategoryNode>();

            foreach (var category in allCategories)
            {
                if (category.ParentCategoryID.HasValue)
                {
                    if (categoryLookup.TryGetValue(category.ParentCategoryID.Value, out CategoryNode parent))
                    {
                        parent.Children.Add(category);
                    }
                }
                else
                {
                    rootCategories.Add(category);
                }
            }

            return rootCategories;
        }

        private string RenderCategoryHierarchy(List<CategoryNode> categories, int level = 0)
        {
            var html = new StringBuilder();

            foreach (var category in categories)
            {
                html.Append("<div class=\"hierarchy-item\">");
                html.Append("<div class=\"hierarchy-content\">");
                html.Append("<strong>" + category.CategoryName + "</strong> (" + category.CategoryCode + ")");
                html.Append("</div>");

                if (category.Children.Count > 0)
                {
                    html.Append("<div class=\"hierarchy-view\">");
                    html.Append(RenderCategoryHierarchy(category.Children, level + 1));
                    html.Append("</div>");
                }

                html.Append("</div>");
            }

            return html.ToString();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadCategories(txtSearchCategories.Text.Trim());
        }

        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearchCategories.Text = string.Empty;
            LoadCategories();
        }

        protected void btnSaveCategory_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(txtCategoryName.Text) ||
                    string.IsNullOrWhiteSpace(txtCategoryCode.Text))
                {
                    ShowNotification("Validation Error", "Please fill in all required fields.", "warning");
                    return;
                }

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query;

                    // Check if we're updating or inserting
                    if (!string.IsNullOrEmpty(hfCategoryID.Value))
                    {
                        // UPDATE existing category
                        query = @"UPDATE Categories 
                         SET CategoryName = @CategoryName, 
                             CategoryCode = @CategoryCode, 
                             Description = @Description, 
                             ParentCategoryID = @ParentCategoryID,
                             UpdatedDate = GETDATE()
                         WHERE CategoryID = @CategoryID";
                    }
                    else
                    {
                        // INSERT new category
                        query = @"INSERT INTO Categories 
                         (CategoryName, CategoryCode, Description, ParentCategoryID, CreatedDate, UpdatedDate) 
                         VALUES 
                         (@CategoryName, @CategoryCode, @Description, @ParentCategoryID, GETDATE(), GETDATE())";
                    }

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@CategoryName", txtCategoryName.Text.Trim());
                        cmd.Parameters.AddWithValue("@CategoryCode", txtCategoryCode.Text.Trim());
                        cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());

                        // Handle parent category ID
                        if (ddlParentCategory.SelectedValue != "0" && !string.IsNullOrEmpty(ddlParentCategory.SelectedValue))
                        {
                            // Prevent circular reference - a category can't be its own parent
                            int parentCategoryId = Convert.ToInt32(ddlParentCategory.SelectedValue);
                            int currentCategoryId = !string.IsNullOrEmpty(hfCategoryID.Value) ? Convert.ToInt32(hfCategoryID.Value) : 0;

                            if (parentCategoryId != currentCategoryId)
                            {
                                cmd.Parameters.AddWithValue("@ParentCategoryID", parentCategoryId);
                            }
                            else
                            {
                                cmd.Parameters.AddWithValue("@ParentCategoryID", DBNull.Value);
                            }
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@ParentCategoryID", DBNull.Value);
                        }

                        // Add CategoryID parameter only for UPDATE
                        if (!string.IsNullOrEmpty(hfCategoryID.Value))
                        {
                            cmd.Parameters.AddWithValue("@CategoryID", Convert.ToInt32(hfCategoryID.Value));
                        }

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                string message = !string.IsNullOrEmpty(hfCategoryID.Value) ? "Category updated successfully." : "Category added successfully.";
                ShowNotification("Success", message, "success");

                // Clear form and hidden field
                ClearForm();

                // Reload data
                LoadCategories();
                LoadParentCategories();
                LoadCategoryHierarchy();

                // Switch back to list tab
                ScriptManager.RegisterStartupScript(this, GetType(), "switchToList", "showTab('list-tab');", true);
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to save category: " + ex.Message, "error");
            }
        }
        protected void btnClearForm_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            txtCategoryName.Text = string.Empty;
            txtCategoryCode.Text = string.Empty;
            txtDescription.Text = string.Empty;
            ddlParentCategory.SelectedIndex = 0;

            // Reset hidden field and button text
            hfCategoryID.Value = string.Empty;
            btnSaveCategory.Text = "Save Category";
            formTitle.InnerText = "Add New Category";
        }

        protected void rptCategories_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "EditCategory")
            {
                int categoryId = Convert.ToInt32(e.CommandArgument);
                LoadCategoryForEdit(categoryId);

                // Switch to add/edit tab
                ScriptManager.RegisterStartupScript(this, GetType(), "switchTab", "showTab('add-tab');", true);
            }
            else if (e.CommandName == "DeleteCategory")
            {
                int categoryId = Convert.ToInt32(e.CommandArgument);
                DeleteCategory(categoryId);
            }
        }

        private void LoadCategoryForEdit(int categoryId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Categories WHERE CategoryID = @CategoryID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@CategoryID", categoryId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtCategoryName.Text = reader["CategoryName"].ToString();
                                txtCategoryCode.Text = reader["CategoryCode"].ToString();
                                txtDescription.Text = reader["Description"].ToString();

                                // Handle parent category selection
                                if (reader["ParentCategoryID"] != DBNull.Value)
                                {
                                    int parentCategoryId = Convert.ToInt32(reader["ParentCategoryID"]);

                                    // Check if the parent category exists in the dropdown
                                    ListItem item = ddlParentCategory.Items.FindByValue(parentCategoryId.ToString());
                                    if (item != null)
                                    {
                                        ddlParentCategory.SelectedValue = parentCategoryId.ToString();
                                    }
                                    else
                                    {
                                        // If not found (e.g., trying to set itself as parent), select "None"
                                        ddlParentCategory.SelectedValue = "0";
                                    }
                                }
                                else
                                {
                                    ddlParentCategory.SelectedValue = "0";
                                }

                                // Store category ID in hidden field
                                hfCategoryID.Value = categoryId.ToString();

                                // Change button text and title to indicate update mode
                                btnSaveCategory.Text = "Update Category";
                                formTitle.InnerText = "Edit Category";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to load category details: " + ex.Message, "error");
            }
        }
        private void DeleteCategory(int categoryId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Check if category has any books
                    string checkQuery = "SELECT COUNT(*) FROM Books WHERE CategoryID = @CategoryID";

                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.AddWithValue("@CategoryID", categoryId);
                        con.Open();

                        int bookCount = Convert.ToInt32(checkCmd.ExecuteScalar());

                        if (bookCount > 0)
                        {
                            ShowNotification("Cannot Delete", "This category has " + bookCount + " books associated with it. Cannot delete.", "warning");
                            return;
                        }

                        // Check if category has any subcategories
                        string subcatQuery = "SELECT COUNT(*) FROM Categories WHERE ParentCategoryID = @CategoryID";

                        using (SqlCommand subcatCmd = new SqlCommand(subcatQuery, con))
                        {
                            subcatCmd.Parameters.AddWithValue("@CategoryID", categoryId);

                            int subcatCount = Convert.ToInt32(subcatCmd.ExecuteScalar());

                            if (subcatCount > 0)
                            {
                                ShowNotification("Cannot Delete", "This category has " + subcatCount + " subcategories associated with it. Cannot delete.", "warning");
                                return;
                            }

                            // Delete category
                            string deleteQuery = "DELETE FROM Categories WHERE CategoryID = @CategoryID";

                            using (SqlCommand deleteCmd = new SqlCommand(deleteQuery, con))
                            {
                                deleteCmd.Parameters.AddWithValue("@CategoryID", categoryId);
                                deleteCmd.ExecuteNonQuery();

                                ShowNotification("Success", "Category deleted successfully.", "success");
                                LoadCategories();
                                LoadParentCategories();
                                LoadCategoryHierarchy();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error", "Failed to delete category: " + ex.Message, "error");
            }
        }

        protected void btnCloseNotification_Click(object sender, EventArgs e)
        {
            pnlNotification.Visible = false;
        }

        private void ShowNotification(string title, string message, string type)
        {
            notificationTitle.InnerText = title;
            notificationMessage.InnerText = message;

            // Set icon based on type
            if (type == "success")
            {
                notificationIcon.Attributes["class"] = "fas fa-check-circle";
                pnlNotification.CssClass = "notification success";
            }
            else if (type == "error")
            {
                notificationIcon.Attributes["class"] = "fas fa-exclamation-circle";
                pnlNotification.CssClass = "notification error";
            }
            else if (type == "warning")
            {
                notificationIcon.Attributes["class"] = "fas fa-exclamation-triangle";
                pnlNotification.CssClass = "notification warning";
            }

            pnlNotification.Visible = true;
        }

        [WebMethod]
        public static List<CategoryStats> GetCategoryStats(List<int> categoryIds)
        {
            List<CategoryStats> stats = new List<CategoryStats>();
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Create a comma-separated list of category IDs for IN clause
                    string ids = string.Join(",", categoryIds);

                    string query = $"SELECT c.CategoryID, COUNT(b.BookID) AS BookCount, COUNT(sub.CategoryID) AS SubcategoryCount " +
                                 $"FROM Categories c " +
                                 $"LEFT JOIN Books b ON c.CategoryID = b.CategoryID " +
                                 $"LEFT JOIN Categories sub ON c.CategoryID = sub.ParentCategoryID " +
                                 $"WHERE c.CategoryID IN ({ids}) " +
                                 $"GROUP BY c.CategoryID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                stats.Add(new CategoryStats
                                {
                                    CategoryId = Convert.ToInt32(reader["CategoryID"]),
                                    BookCount = Convert.ToInt32(reader["BookCount"]),
                                    SubcategoryCount = Convert.ToInt32(reader["SubcategoryCount"])
                                });
                            }
                        }
                    }
                }

                // Add categories with 0 books or subcategories
                foreach (int id in categoryIds)
                {
                    if (!stats.Any(s => s.CategoryId == id))
                    {
                        stats.Add(new CategoryStats
                        {
                            CategoryId = id,
                            BookCount = 0,
                            SubcategoryCount = 0
                        });
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                System.Diagnostics.Debug.WriteLine("Error getting category stats: " + ex.Message);
            }

            return stats;
        }

        [WebMethod]
        public static CategoryDetails GetCategoryDetails(int categoryId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;
            CategoryDetails category = new CategoryDetails();

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT c.*, COUNT(b.BookID) AS BookCount, COUNT(sub.CategoryID) AS SubcategoryCount 
                                   FROM Categories c 
                                   LEFT JOIN Books b ON c.CategoryID = b.CategoryID 
                                   LEFT JOIN Categories sub ON c.CategoryID = sub.ParentCategoryID 
                                   WHERE c.CategoryID = @CategoryID 
                                   GROUP BY c.CategoryID, c.CategoryName, c.CategoryCode, c.Description, c.ParentCategoryID, c.CreatedDate, c.UpdatedDate";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@CategoryID", categoryId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                category.CategoryId = Convert.ToInt32(reader["CategoryID"]);
                                category.CategoryName = reader["CategoryName"].ToString();
                                category.CategoryCode = reader["CategoryCode"].ToString();
                                category.Description = reader["Description"].ToString();
                                category.ParentCategoryId = reader["ParentCategoryID"] != DBNull.Value ? (int?)Convert.ToInt32(reader["ParentCategoryID"]) : null;
                                category.CreatedDate = Convert.ToDateTime(reader["CreatedDate"]);
                                category.UpdatedDate = Convert.ToDateTime(reader["UpdatedDate"]);
                                category.BookCount = Convert.ToInt32(reader["BookCount"]);
                                category.SubcategoryCount = Convert.ToInt32(reader["SubcategoryCount"]);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                System.Diagnostics.Debug.WriteLine("Error getting category details: " + ex.Message);
            }

            return category;
        }
    }

    public class CategoryNode
    {
        public int CategoryID { get; set; }
        public string CategoryName { get; set; }
        public string CategoryCode { get; set; }
        public int? ParentCategoryID { get; set; }
        public List<CategoryNode> Children { get; set; }
    }

    public class CategoryStats
    {
        public int CategoryId { get; set; }
        public int BookCount { get; set; }
        public int SubcategoryCount { get; set; }
    }

    public class CategoryDetails
    {
        public int CategoryId { get; set; }
        public string CategoryName { get; set; }
        public string CategoryCode { get; set; }
        public string Description { get; set; }
        public int? ParentCategoryId { get; set; }
        public DateTime CreatedDate { get; set; }
        public DateTime UpdatedDate { get; set; }
        public int BookCount { get; set; }
        public int SubcategoryCount { get; set; }
    }
}