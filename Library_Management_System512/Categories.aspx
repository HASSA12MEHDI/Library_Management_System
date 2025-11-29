<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="Library_Management_System512.Categories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* All the existing CSS styles remain the same */
        .tab-container {
            margin-bottom: 24px;
        }
        
        .tab-buttons {
            display: flex;
            border-bottom: 2px solid var(--border);
            margin-bottom: 24px;
        }
        
        .tab-button {
            padding: 12px 24px;
            background: none;
            border: none;
            border-bottom: 3px solid transparent;
            font-weight: 600;
            color: var(--text-secondary);
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .tab-button.active {
            color: var(--primary);
            border-bottom-color: var(--primary);
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        .form-section {
            background: var(--surface);
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
            box-shadow: var(--shadow);
        }
        
        .form-section h3 {
            margin-bottom: 20px;
            color: var(--text-primary);
            font-size: 18px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .form-group {
            flex: 1;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: var(--text-primary);
        }
        
        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 14px;
            transition: border-color 0.3s ease;
        }
        
        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }
        
        .btn {
            padding: 10px 16px;
            border: none;
            border-radius: 6px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-primary {
            background: var(--primary);
            color: white;
        }
        
        .btn-primary:hover {
            background: var(--primary-dark);
        }
        
        .btn-secondary {
            background: var(--secondary);
            color: white;
        }
        
        .btn-success {
            background: var(--success);
            color: white;
        }
        
        .btn-warning {
            background: var(--warning);
            color: white;
        }
        
        .btn-danger {
            background: var(--error);
            color: white;
        }
        
        .btn-sm {
            padding: 6px 12px;
            font-size: 12px;
        }
        
        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 20px;
        }
        
        .category-card {
            background: var(--surface);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: var(--shadow);
            display: flex;
            align-items: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .category-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        
        .category-icon {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 28px;
            font-weight: 700;
            margin-right: 20px;
            flex-shrink: 0;
        }
        
        .category-info {
            flex: 1;
        }
        
        .category-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 5px;
            color: var(--text-primary);
        }
        
        .category-meta {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 10px;
        }
        
        .category-meta-item {
            display: flex;
            align-items: center;
            font-size: 14px;
            color: var(--text-secondary);
        }
        
        .category-meta-item i {
            margin-right: 5px;
            color: var(--primary);
        }
        
        .category-description {
            color: var(--text-secondary);
            line-height: 1.5;
            max-height: 60px;
            overflow: hidden;
            position: relative;
        }
        
        .category-description.expanded {
            max-height: none;
        }
        
        .description-toggle {
            position: absolute;
            bottom: 0;
            right: 0;
            background: var(--primary);
            color: white;
            border: none;
            padding: 4px 8px;
            font-size: 12px;
            cursor: pointer;
            border-radius: 4px 0 0 4px 4px;
        }
        
        .category-stats {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        
        .stat-item {
            background: rgba(37, 99, 235, 0.1);
            padding: 8px 12px;
            border-radius: 6px;
            font-size: 14px;
            color: var(--primary);
            font-weight: 500;
        }
        
        .search-container {
            position: relative;
            margin-bottom: 24px;
        }
        
        .search-input {
            width: 100%;
            padding: 12px 16px 12px 44px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 14px;
        }
        
        .search-icon {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-secondary);
        }
        
        .empty-state {
            text-align: center;
            padding: 40px;
            color: var(--text-secondary);
        }
        
        .empty-state i {
            font-size: 48px;
            margin-bottom: 16px;
            opacity: 0.5;
        }
        
        .notification {
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .notification.success {
            background: rgba(16, 185, 129, 0.1);
            color: var(--success);
            border-left: 4px solid var(--success);
        }
        
        .notification.error {
            background: rgba(239, 68, 68, 0.1);
            color: var(--error);
            border-left: 4px solid var(--error);
        }
        
        .notification.warning {
            background: rgba(245, 158, 11, 0.1);
            color: var(--warning);
            border-left: 4px solid var(--warning);
        }
        
        .notification i {
            font-size: 20px;
        }
        
        .notification-content {
            flex: 1;
        }
        
        .notification-title {
            font-weight: 600;
            margin-bottom: 4px;
        }
        
        .notification-message {
            font-size: 14px;
        }
        
        .close-notification {
            background: none;
            border: none;
            color: inherit;
            cursor: pointer;
            font-size: 16px;
        }
        
        /* Modal styles */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            overflow: auto;
        }
        
        .modal-content {
            background-color: var(--surface);
            margin: 10% auto;
            padding: 20px;
            border-radius: 12px;
            width: 90%;
            max-width: 800px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            position: relative;
        }
        
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--border);
        }
        
        .modal-title {
            font-size: 20px;
            font-weight: 600;
            color: var(--text-primary);
        }
        
        .close-modal {
            background: none;
            border: none;
            font-size: 24px;
            cursor: pointer;
            color: var(--text-secondary);
        }
        
        .modal-body {
            max-height: 70vh;
            overflow-y: auto;
        }
        
        .hierarchy-view {
            margin-left: 20px;
            border-left: 2px solid var(--border);
            padding-left: 20px;
        }
        
        .hierarchy-item {
            margin-bottom: 15px;
            position: relative;
        }
        
        .hierarchy-item:before {
            content: "";
            position: absolute;
            left: -22px;
            top: 10px;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background: var(--primary);
        }
        
        .hierarchy-content {
            background: rgba(37, 99, 235, 0.05);
            padding: 10px 15px;
            border-radius: 6px;
            border-left: 3px solid var(--primary);
        }
        
        /* Parent Category Helper Styles */
        .category-preview {
            background: rgba(37, 99, 235, 0.05);
            border: 1px solid var(--primary);
            border-radius: 6px;
            padding: 15px;
            min-height: 38px;
            display: flex;
            align-items: center;
            color: var(--text-secondary);
            transition: all 0.3s ease;
        }
        
        .category-preview.has-parent {
            background: rgba(16, 185, 129, 0.05);
            border-color: var(--success);
        }
        
        .category-preview.has-parent i {
            color: var(--success);
        }
        
        .breadcrumb {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 14px;
        }
        
        .breadcrumb-item {
            color: var(--primary);
        }
        
        .breadcrumb-separator {
            color: var(--text-secondary);
            margin: 0 5px;
        }
        
        /* Category Structure Demo */
        .category-structure-demo {
            background: #f8f9fa;
            border: 1px solid #e9ecef;
            border-radius: 6px;
            padding: 15px;
            min-height: 100px;
        }
        
        .structure-item {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 8px;
            padding: 5px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }
        
        .structure-item.root {
            background: rgba(37, 99, 235, 0.1);
            color: var(--primary);
            font-weight: 500;
        }
        
        .structure-item.child {
            background: white;
            margin-left: 25px;
            position: relative;
        }
        
        .structure-item.child:before {
            content: "";
            position: absolute;
            left: -15px;
            top: 50%;
            width: 10px;
            height: 1px;
            background: var(--border);
        }
        
        .structure-item i {
            width: 16px;
            text-align: center;
        }
        
        /* Loading spinner */
        .loading-spinner {
            display: inline-block;
            width: 16px;
            height: 16px;
            border: 2px solid rgba(0, 0, 0, 0.1);
            border-radius: 50%;
            border-top-color: var(--primary);
            animation: spin 1s ease-in-out infinite;
        }
        
        @keyframes spin {
            to { transform: rotate(360deg); }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Categories Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <div class="tab-container">
        <div class="tab-buttons">
            <button type="button" class="tab-button active" onclick="showTab('list-tab')">
                <i class="fas fa-tags"></i> Categories List
            </button>
            <button type="button" class="tab-button" onclick="showTab('add-tab')">
                <i class="fas fa-plus"></i> Add Category
            </button>
            <button type="button" class="tab-button" onclick="showTab('hierarchy-tab')">
                <i class="fas fa-sitemap"></i> Category Hierarchy
            </button>
        </div>
        
        <!-- Categories List Tab -->
        <div id="list-tab" class="tab-content active">
            <div class="form-section">
                <h3><i class="fas fa-search"></i> Search Categories</h3>
                <div class="search-container">
                    <i class="fas fa-search search-icon"></i>
                    <asp:TextBox ID="txtSearchCategories" runat="server" CssClass="search-input" placeholder="Search by name or code..."></asp:TextBox>
                </div>
                
                <div class="btn-group">
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnClearSearch" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClearSearch_Click" />
                </div>
            </div>
            
            <div class="form-section">
                <h3><i class="fas fa-tags"></i> Categories</h3>
                <asp:Panel ID="pnlCategoriesList" runat="server">
                    <asp:Repeater ID="rptCategories" runat="server" OnItemCommand="rptCategories_ItemCommand">
                        <ItemTemplate>
                            <div class="category-card" data-category-id='<%# Eval("CategoryID") %>'>
                                <div class="category-icon">
                                    <%# Eval("CategoryName").ToString().Substring(0, 1).ToUpper() %>
                                </div>
                                <div class="category-info">
                                    <div class="category-name">
                                        <%# Eval("CategoryName") %>
                                        <span style="font-size: 14px; color: var(--text-secondary); margin-left: 10px;">
                                            (<%# Eval("CategoryCode") %>)
                                        </span>
                                    </div>
                                    <div class="category-meta">
                                        <div class="category-meta-item">
                                            <i class="fas fa-calendar"></i>
                                            Created: <%# Convert.ToDateTime(Eval("CreatedDate")).ToString("dd MMM yyyy") %>
                                        </div>
                                        <div class="category-meta-item">
                                            <i class="fas fa-sync"></i>
                                            Updated: <%# Convert.ToDateTime(Eval("UpdatedDate")).ToString("dd MMM yyyy") %>
                                        </div>
                                    </div>
                                    <div class="category-description" id="desc-<%# Eval("CategoryID") %>">
                                        <%# Eval("Description") %>
                                    </div>
                                    <button class="description-toggle" onclick="toggleDescription('desc-<%# Eval("CategoryID") %>')">
                                        Read More
                                    </button>
                                    <div class="category-stats">
                                        <div class="stat-item">
                                            <i class="fas fa-book"></i>
                                            <span id="bookCount-<%# Eval("CategoryID") %>">
                                                <%# Eval("BookCount") %> Books
                                            </span>
                                        </div>
                                        <div class="stat-item">
                                            <i class="fas fa-layer-group"></i>
                                            <span id="subcatCount-<%# Eval("CategoryID") %>">
                                                <%# Eval("SubcategoryCount") %> Subcategories
                                            </span>
                                        </div>
                                    </div>
                                    <div class="btn-group" style="margin-top: 15px;">
                                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditCategory" CommandArgument='<%# Eval("CategoryID") %>' CssClass="btn btn-primary btn-sm">
                                            <i class="fas fa-edit"></i> Edit
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteCategory" CommandArgument='<%# Eval("CategoryID") %>' CssClass="btn btn-danger btn-sm"
                                            OnClientClick="return confirm('Are you sure you want to delete this category?');">
                                            <i class="fas fa-trash"></i> Delete
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </asp:Panel>
                
                <asp:Panel ID="pnlEmptyCategories" runat="server" Visible="false" CssClass="empty-state">
                    <i class="fas fa-tags"></i>
                    <h4>No categories found</h4>
                    <p>Try adjusting your search criteria or add a new category.</p>
                </asp:Panel>
            </div>
        </div>
        
        <!-- Add Category Tab -->
        <div id="add-tab" class="tab-content">
            <asp:HiddenField ID="hfCategoryID" runat="server" />
            <div class="form-section">
                <h3><i class="fas fa-tag"></i> <span id="formTitle" runat="server">Add New Category</span></h3>
                <div class="form-row">
                    <div class="form-group">
                        <label for="txtCategoryName">Category Name</label>
                        <asp:TextBox ID="txtCategoryName" runat="server" CssClass="form-control" placeholder="Enter category name"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtCategoryCode">Category Code</label>
                        <asp:TextBox ID="txtCategoryCode" runat="server" CssClass="form-control" placeholder="Enter category code"></asp:TextBox>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="txtDescription">Description</label>
                    <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" placeholder="Enter category description"></asp:TextBox>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlParentCategory">Parent Category</label>
                        <asp:DropDownList ID="ddlParentCategory" runat="server" CssClass="form-control">
                            <asp:ListItem Text="None (Root Category)" Value=""></asp:ListItem>
                        </asp:DropDownList>
                        <small style="color: var(--text-secondary); margin-top: 5px; display: block;">
                            <i class="fas fa-info-circle" style="color: var(--primary); margin-right: 5px;"></i>
                            Select a parent category to create a subcategory hierarchy
                        </small>
                    </div>
                    <div class="form-group">
                        <label>Category Structure Preview</label>
                        <div id="categoryPreview" class="category-preview">
                            <i class="fas fa-sitemap" style="color: var(--primary); margin-right: 10px;"></i>
                            <span id="previewText">Root Level Category</span>
                        </div>
                    </div>
                </div>
                
                <div class="btn-group">
                    <asp:Button ID="btnSaveCategory" runat="server" Text="Save Category" CssClass="btn btn-success" OnClick="btnSaveCategory_Click" />
                    <asp:Button ID="btnClearForm" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClearForm_Click" />
                </div>
            </div>
        </div>
        
        <!-- Category Hierarchy Tab -->
        <div id="hierarchy-tab" class="tab-content">
            <div class="form-section">
                <h3><i class="fas fa-sitemap"></i> Category Hierarchy</h3>
                <asp:Panel ID="pnlHierarchy" runat="server">
                    <div id="hierarchyContainer" runat="server">
                        <!-- Hierarchy will be populated from code-behind -->
                    </div>
                </asp:Panel>
            </div>
        </div>
        
        <!-- Notification Panel -->
        <asp:Panel ID="pnlNotification" runat="server" Visible="false" CssClass="notification">
            <i id="notificationIcon" runat="server"></i>
            <div class="notification-content">
                <div class="notification-title" id="notificationTitle" runat="server"></div>
                <div class="notification-message" id="notificationMessage" runat="server"></div>
            </div>
            <asp:Button ID="btnCloseNotification" runat="server" Text="×" CssClass="close-notification" OnClick="btnCloseNotification_Click" />
        </asp:Panel>
    </div>
    
    <!-- Modal for category details -->
    <div id="categoryModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3 class="modal-title">Category Details</h3>
                <button type="button" class="close-modal" onclick="closeModal()">&times;</button>
            </div>
            <div class="modal-body" id="modalBody">
                <!-- Content will be loaded dynamically -->
            </div>
        </div>
    </div>
    
    <script type="text/javascript">
        function showTab(tabId) {
            // Hide all tabs
            const tabs = document.querySelectorAll('.tab-content');
            tabs.forEach(tab => {
                tab.classList.remove('active');
            });

            // Remove active class from all buttons
            const buttons = document.querySelectorAll('.tab-button');
            buttons.forEach(button => {
                button.classList.remove('active');
            });

            // Show selected tab
            document.getElementById(tabId).classList.add('active');

            // Add active class to clicked button
            event.target.closest('.tab-button').classList.add('active');
        }

        function toggleDescription(descId) {
            const desc = document.getElementById(descId);
            const button = desc.nextElementSibling;

            if (desc.classList.contains('expanded')) {
                desc.classList.remove('expanded');
                button.textContent = 'Read More';
            } else {
                desc.classList.add('expanded');
                button.textContent = 'Read Less';
            }
        }

        function closeModal() {
            document.getElementById('categoryModal').style.display = 'none';
        }

        // Function to update category preview based on parent selection
        function updateCategoryPreview() {
            const ddlParent = document.getElementById('<%= ddlParentCategory.ClientID %>');
            const preview = document.getElementById('categoryPreview');
            const previewText = document.getElementById('previewText');
            
            if (ddlParent.value === '') {
                preview.className = 'category-preview';
                previewText.innerHTML = 'Root Level Category';
            } else {
                preview.className = 'category-preview has-parent';
                const selectedOption = ddlParent.options[ddlParent.selectedIndex];
                previewText.innerHTML = '<div class="breadcrumb">' +
                    '<span class="breadcrumb-item">' + selectedOption.text + '</span>' +
                    '<span class="breadcrumb-separator">→</span>' +
                    '<span class="breadcrumb-item">New Subcategory</span>' +
                    '</div>';
            }
        }

        // Initialize event listeners when page loads
        document.addEventListener('DOMContentLoaded', function() {
            // Set up parent category preview
            const ddlParent = document.getElementById('<%= ddlParentCategory.ClientID %>');
            if (ddlParent) {
                ddlParent.addEventListener('change', updateCategoryPreview);
                updateCategoryPreview(); // Initialize preview
            }
        });
    </script>
</asp:Content>