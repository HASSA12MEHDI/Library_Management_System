<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="BookAuthors.aspx.cs" Inherits="Library_Management_System512.BookAuthors" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        :root {
            --primary: #4f46e5;
            --primary-dark: #3730a3;
            --primary-light: #818cf8;
            --secondary: #64748b;
            --success: #10b981;
            --warning: #f59e0b;
            --error: #ef4444;
            --background: #f1f5f9;
            --surface: #ffffff;
            --text-primary: #1e293b;
            --text-secondary: #64748b;
            --border: #e2e8f0;
            --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            --gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        body {
            background-color: var(--background);
        }

        .book-authors-container {
            padding: 24px;
            max-width: 1400px;
            margin: 0 auto;
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding: 20px;
            background: var(--gradient);
            border-radius: 16px;
            color: white;
            box-shadow: var(--shadow-lg);
        }

        .page-title {
            font-size: 32px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 12px;
        }

            .page-title i {
                font-size: 36px;
            }

        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
        }

        .btn-primary {
            background: white;
            color: var(--primary);
        }

            .btn-primary:hover {
                transform: translateY(-2px);
                box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
            }

        .btn-secondary {
            background: #f8fafc;
            color: var(--text-secondary);
            border: 1px solid var(--border);
        }

            .btn-secondary:hover {
                background: var(--border);
                color: var(--text-primary);
                transform: translateY(-2px);
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
            }

        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 24px;
            margin-bottom: 30px;
        }

        .page-header .btn-secondary {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            backdrop-filter: blur(4px);
            border: none;
        }

            .page-header .btn-secondary:hover {
                background: rgba(255, 255, 255, 0.3);
            }

        .stat-card {
            background: var(--surface);
            border-radius: 16px;
            padding: 24px;
            box-shadow: var(--shadow);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

            .stat-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 6px;
                height: 100%;
            }

            .stat-card:nth-child(1)::before {
                background: var(--primary);
            }

            .stat-card:nth-child(2)::before {
                background: var(--success);
            }

            .stat-card:nth-child(3)::before {
                background: var(--warning);
            }

            .stat-card:hover {
                transform: translateY(-5px);
                box-shadow: var(--shadow-lg);
            }

        .stat-header {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 16px;
        }

        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: white;
        }

        .stat-card:nth-child(1) .stat-icon {
            background: var(--primary);
        }

        .stat-card:nth-child(2) .stat-icon {
            background: var(--success);
        }

        .stat-card:nth-child(3) .stat-icon {
            background: var(--warning);
        }

        .stat-value {
            font-size: 36px;
            font-weight: 700;
            margin-bottom: 8px;
            color: var(--text-primary);
        }

        .stat-label {
            font-size: 16px;
            color: var(--text-secondary);
            font-weight: 500;
        }

        /* Add New Relationship Section */
        .add-relationship-section {
            background: var(--surface);
            border-radius: 16px;
            padding: 24px;
            margin-bottom: 30px;
            box-shadow: var(--shadow);
            border: 2px solid var(--primary);
            position: relative;
        }

            .add-relationship-section::before {
                content: '';
                position: absolute;
                top: -2px;
                left: -2px;
                right: -2px;
                bottom: -2px;
                background: var(--gradient);
                border-radius: 16px;
                z-index: -1;
            }

        .add-relationship-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 2px solid var(--border);
        }

        .add-relationship-title {
            font-size: 24px;
            font-weight: 700;
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 10px;
        }

            .add-relationship-title i {
                font-size: 28px;
            }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

            .form-group.full-width {
                grid-column: span 2;
            }

            .form-group label {
                font-size: 14px;
                font-weight: 600;
                color: var(--text-primary);
                display: flex;
                align-items: center;
                gap: 6px;
            }

                .form-group label i {
                    color: var(--primary);
                    font-size: 16px;
                }

            .form-group input,
            .form-group select,
            .form-group textarea {
                padding: 12px 16px;
                border: 2px solid var(--border);
                border-radius: 10px;
                font-size: 15px;
                transition: all 0.3s ease;
            }

            .form-group textarea {
                resize: vertical;
                min-height: 100px;
            }

                .form-group input:focus,
                .form-group select:focus,
                .form-group textarea:focus {
                    outline: none;
                    border-color: var(--primary);
                    box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
                }

        .form-actions {
            display: flex;
            gap: 12px;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 2px solid var(--border);
        }

        .checkbox-group {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 10px;
        }

            .checkbox-group input[type="checkbox"] {
                width: 20px;
                height: 20px;
                cursor: pointer;
            }

        .search-section {
            background: var(--surface);
            border-radius: 16px;
            padding: 24px;
            margin-bottom: 30px;
            box-shadow: var(--shadow);
        }

        .search-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }

        .search-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

            .search-group label {
                font-size: 14px;
                font-weight: 600;
                color: var(--text-primary);
                display: flex;
                align-items: center;
                gap: 6px;
            }

                .search-group label i {
                    color: var(--primary);
                    font-size: 16px;
                }

            .search-group input,
            .search-group select {
                padding: 12px 16px;
                border: 2px solid var(--border);
                border-radius: 10px;
                font-size: 15px;
                transition: all 0.3s ease;
                background-color: var(--surface);
            }

                .search-group input:focus,
                .search-group select:focus {
                    outline: none;
                    border-color: var(--primary);
                    box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
                }

        .btn-group {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .view-toggle {
            display: flex;
            gap: 8px;
            margin-bottom: 24px;
            background: var(--surface);
            padding: 6px;
            border-radius: 12px;
            box-shadow: var(--shadow);
            width: fit-content;
        }

        .toggle-btn {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 500;
            color: var(--text-secondary);
            background: transparent;
        }

            .toggle-btn.active {
                background: var(--primary);
                color: white;
                box-shadow: 0 4px 6px -1px rgba(79, 70, 229, 0.3);
            }

        .data-table {
            background: var(--surface);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: var(--shadow);
            margin-bottom: 30px;
        }

        .table-header {
            padding: 20px 24px;
            border-bottom: 1px solid var(--border);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .table-title {
            font-size: 20px;
            font-weight: 600;
            color: var(--text-primary);
        }

        .table-container {
            overflow-x: auto;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
        }

            .table th {
                background: #f8fafc;
                padding: 16px;
                text-align: left;
                font-weight: 600;
                font-size: 14px;
                color: var(--text-secondary);
                border-bottom: 1px solid var(--border);
            }

            .table td {
                padding: 16px;
                border-bottom: 1px solid var(--border);
                font-size: 15px;
                color: var(--text-primary);
            }

            .table tr:hover {
                background: #f8fafc;
            }

        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .btn-icon {
            width: 36px;
            height: 36px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
        }

        .btn-edit {
            background: rgba(79, 70, 229, 0.1);
            color: var(--primary);
        }

            .btn-edit:hover {
                background: var(--primary);
                color: white;
                transform: scale(1.1);
            }

        .btn-delete {
            background: rgba(239, 68, 68, 0.1);
            color: var(--error);
        }

            .btn-delete:hover {
                background: var(--error);
                color: white;
                transform: scale(1.1);
            }

        .relationship-card {
            background: var(--surface);
            border-radius: 16px;
            padding: 24px;
            box-shadow: var(--shadow);
            transition: all 0.3s ease;
            margin-bottom: 20px;
            position: relative;
            overflow: hidden;
        }

            .relationship-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 6px;
                height: 100%;
                background: var(--primary);
            }

            .relationship-card:hover {
                transform: translateY(-5px);
                box-shadow: var(--shadow-lg);
            }

        .relationship-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .relationship-title {
            font-size: 20px;
            font-weight: 700;
            color: var(--text-primary);
            display: flex;
            align-items: center;
            gap: 10px;
        }

            .relationship-title i {
                color: var(--primary);
                font-size: 24px;
            }

        .relationship-badges {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .relationship-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
            margin-bottom: 20px;
        }

        .detail-item {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .detail-label {
            font-size: 13px;
            color: var(--text-secondary);
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 6px;
        }

            .detail-label i {
                color: var(--primary);
                font-size: 14px;
            }

        .detail-value {
            font-size: 15px;
            color: var(--text-primary);
            font-weight: 500;
        }

        .relationship-actions {
            display: flex;
            gap: 12px;
            margin-top: 16px;
        }

        .primary-badge {
            background: var(--primary);
            color: white;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .secondary-badge {
            background: var(--secondary);
            color: white;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .toast {
            position: fixed;
            bottom: 30px;
            right: 30px;
            padding: 16px 24px;
            border-radius: 12px;
            color: white;
            font-weight: 500;
            box-shadow: var(--shadow-lg);
            transform: translateY(100px);
            opacity: 0;
            transition: all 0.3s ease;
            z-index: 3000;
            display: flex;
            align-items: center;
            gap: 12px;
        }

            .toast.show {
                transform: translateY(0);
                opacity: 1;
            }

            .toast.success {
                background: var(--success);
            }

            .toast.error {
                background: var(--error);
            }

            .toast.warning {
                background: var(--warning);
            }

            .toast.info {
                background: var(--primary);
            }

        .pagination {
            display: flex;
            justify-content: center;
            gap: 8px;
            margin-top: 20px;
        }

        .page-btn {
            padding: 8px 16px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 500;
        }

            .page-btn.active {
                background: var(--primary);
                color: white;
                border-color: var(--primary);
            }

            .page-btn:hover:not(.active) {
                background: var(--background);
            }

        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-group.full-width {
                grid-column: span 1;
            }

            .stats-container {
                grid-template-columns: repeat(2, 1fr);
            }

            .search-grid {
                grid-template-columns: 1fr;
            }

            .relationship-details {
                grid-template-columns: 1fr;
            }

            .page-header {
                flex-direction: column;
                gap: 16px;
                text-align: center;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Book Authors Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <div class="book-authors-container">
        <div class="page-header">
            <h1 class="page-title">
                <i class="fas fa-user-pen"></i>
                Book Authors Management
            </h1>
            <div class="btn-group">
                <asp:Button ID="btnExport" runat="server" Text="Export CSV" CssClass="btn btn-secondary" OnClick="btnExport_Click" />
            </div>
        </div>

        <!-- Add New Relationship Section -->
        <div class="add-relationship-section">
            <div class="add-relationship-header">
                <h2 class="add-relationship-title">
                    <i class="fas fa-plus-circle"></i>
                    Add New Book-Author Relationship
                </h2>
            </div>
            <div class="form-grid">
                <div class="form-group">
                    <label>
                        <i class="fas fa-book"></i>
                        Book *
                    </label>
                    <asp:DropDownList ID="ddlBookModal" runat="server"></asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-user-edit"></i>
                        Author *
                    </label>
                    <asp:DropDownList ID="ddlAuthorModal" runat="server"></asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-star"></i>
                        Author Role
                    </label>
                    <div class="checkbox-group">
                        <asp:CheckBox ID="chkIsPrimaryAuthor" runat="server" Checked="true" />
                        <label for="chkIsPrimaryAuthor">Primary Author</label>
                    </div>
                </div>
            </div>
            <div class="form-actions">
                <asp:Button ID="btnSave" runat="server" Text="Save Relationship" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                <asp:Button ID="btnClearForm" runat="server" Text="Clear Form" CssClass="btn btn-secondary" OnClick="btnClearForm_Click" />
            </div>
        </div>

        <div class="stats-container">
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-link"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="totalRelationships" runat="server">0</div>
                        <div class="stat-label">Total Relationships</div>
                    </div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-star"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="primaryAuthors" runat="server">0</div>
                        <div class="stat-label">Primary Authors</div>
                    </div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="uniqueAuthors" runat="server">0</div>
                        <div class="stat-label">Unique Authors</div>
                    </div>
                </div>
            </div>
        </div>

        <div class="search-section">
            <div class="search-grid">
                <div class="search-group">
                    <label>
                        <i class="fas fa-search"></i>
                        Search
                    </label>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Book Title, Author Name..."></asp:TextBox>
                </div>
                <div class="search-group">
                    <label>
                        <i class="fas fa-book"></i>
                        Book
                    </label>
                    <asp:DropDownList ID="ddlBook" runat="server">
                        <asp:ListItem Text="All Books" Value=""></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="search-group">
                    <label>
                        <i class="fas fa-user-edit"></i>
                        Author
                    </label>
                    <asp:DropDownList ID="ddlAuthor" runat="server">
                        <asp:ListItem Text="All Authors" Value=""></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="search-group">
                    <label>
                        <i class="fas fa-star"></i>
                        Author Role
                    </label>
                    <asp:DropDownList ID="ddlAuthorRole" runat="server">
                        <asp:ListItem Text="All Roles" Value=""></asp:ListItem>
                        <asp:ListItem Text="Primary Author" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Secondary Author" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="btn-group">
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" />
            </div>
        </div>

        <div class="view-toggle">
            <button type="button" id="btnGridView" class="toggle-btn active" onclick="showGridView()">
                <i class="fas fa-table"></i>Grid View
            </button>
            <button type="button" id="btnCardView" class="toggle-btn" onclick="showCardView()">
                <i class="fas fa-th-large"></i>Card View
            </button>
        </div>

        <!-- Grid View -->
        <div id="gridView" class="data-table">
            <div class="table-header">
                <div class="table-title">Book Authors List</div>
                <div>
                    <asp:Label ID="lblTotal" runat="server" Text="Total: 0 relationships" CssClass="text-secondary"></asp:Label>
                </div>
            </div>
            <div class="table-container">
                <asp:GridView ID="gvBookAuthors" runat="server" AutoGenerateColumns="False" CssClass="table"
                    AllowPaging="True" PageSize="10" OnPageIndexChanging="gvBookAuthors_PageIndexChanging"
                    OnRowCommand="gvBookAuthors_RowCommand" DataKeyNames="BookAuthorID">
                    <Columns>
                        <asp:BoundField DataField="BookAuthorID" HeaderText="ID" />
                        <asp:BoundField DataField="BookTitle" HeaderText="Book Title" />
                        <asp:BoundField DataField="AuthorName" HeaderText="Author Name" />
                        <asp:TemplateField HeaderText="Author Role">
                            <ItemTemplate>
                                <asp:Label ID="lblAuthorRole" runat="server"
                                    CssClass='<%# Convert.ToBoolean(Eval("IsPrimaryAuthor")) ? "primary-badge" : "secondary-badge" %>'
                                    Text='<%# Convert.ToBoolean(Eval("IsPrimaryAuthor")) ? "Primary Author" : "Secondary Author" %>'>
                                </asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="CreatedDate" HeaderText="Created Date" DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <div class="action-buttons">
                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditRelationship" CommandArgument='<%# Eval("BookAuthorID") %>'
                                        CssClass="btn-icon btn-edit" ToolTip="Edit">
                                        <i class="fas fa-edit"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteRelationship" CommandArgument='<%# Eval("BookAuthorID") %>'
                                        CssClass="btn-icon btn-delete" ToolTip="Delete" OnClientClick="return confirm('Are you sure you want to delete this relationship?');">
                                        <i class="fas fa-trash"></i>
                                    </asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <PagerStyle CssClass="pagination" />
                </asp:GridView>
            </div>
        </div>

        <!-- Card View -->
        <div id="cardView" style="display: none;">
            <asp:Repeater ID="rptBookAuthors" runat="server">
                <ItemTemplate>
                    <div class="relationship-card">
                        <div class="relationship-header">
                            <div class="relationship-title">
                                <i class="fas fa-link"></i>
                                Book-Author Relationship
                            </div>
                            <div class="relationship-badges">
                                <asp:Label ID="lblAuthorRoleCard" runat="server"
                                    CssClass='<%# Convert.ToBoolean(Eval("IsPrimaryAuthor")) ? "primary-badge" : "secondary-badge" %>'
                                    Text='<%# Convert.ToBoolean(Eval("IsPrimaryAuthor")) ? "Primary Author" : "Secondary Author" %>'>
                                </asp:Label>
                            </div>
                        </div>
                        <div class="relationship-details">
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-book"></i>
                                    Book
                                </span>
                                <span class="detail-value"><%# Eval("BookTitle") %></span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-user-edit"></i>
                                    Author
                                </span>
                                <span class="detail-value"><%# Eval("AuthorName") %></span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-calendar"></i>
                                    Created Date
                                </span>
                                <span class="detail-value"><%# Eval("CreatedDate", "{0:MMM dd, yyyy}") %></span>
                            </div>
                        </div>
                        <div class="relationship-actions">
                            <asp:LinkButton ID="btnEditCard" runat="server" CommandName="EditRelationship" CommandArgument='<%# Eval("BookAuthorID") %>'
                                CssClass="btn btn-primary" Style="padding: 8px 16px; font-size: 14px;">
                                <i class="fas fa-edit"></i> Edit
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDeleteCard" runat="server" CommandName="DeleteRelationship" CommandArgument='<%# Eval("BookAuthorID") %>'
                                CssClass="btn btn-danger" Style="padding: 8px 16px; font-size: 14px;"
                                OnClientClick="return confirm('Are you sure you want to delete this relationship?');">
                                <i class="fas fa-trash"></i> Delete
                            </asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Toast Notification -->
        <div id="toast" class="toast">
            <i id="toastIcon" class="fas fa-check-circle"></i>
            <span id="toastMessage">Operation completed successfully!</span>
        </div>
    </div>

    <script>
        function showToast(message, type) {
            const toast = document.getElementById('toast');
            const toastMessage = document.getElementById('toastMessage');
            const toastIcon = document.getElementById('toastIcon');

            toastMessage.textContent = message;

            // Remove all classes
            toast.classList.remove('success', 'error', 'warning', 'info');

            // Add appropriate class
            toast.classList.add(type);

            // Set appropriate icon
            if (type === 'success') {
                toastIcon.className = 'fas fa-check-circle';
            } else if (type === 'error') {
                toastIcon.className = 'fas fa-exclamation-circle';
            } else if (type === 'warning') {
                toastIcon.className = 'fas fa-exclamation-triangle';
            } else {
                toastIcon.className = 'fas fa-info-circle';
            }

            // Show toast
            toast.classList.add('show');

            // Hide after 3 seconds
            setTimeout(() => {
                toast.classList.remove('show');
            }, 3000);
        }

        function showGridView() {
            document.getElementById('gridView').style.display = 'block';
            document.getElementById('cardView').style.display = 'none';
            document.getElementById('btnGridView').classList.add('active');
            document.getElementById('btnCardView').classList.remove('active');
        }

        function showCardView() {
            document.getElementById('gridView').style.display = 'none';
            document.getElementById('cardView').style.display = 'block';
            document.getElementById('btnGridView').classList.remove('active');
            document.getElementById('btnCardView').classList.add('active');
        }
    </script>
</asp:Content>
