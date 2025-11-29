<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="BookReviews.aspx.cs" Inherits="Library_Management_System512.BookReviews" %>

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

        .book-reviews-container {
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
            background: rgba(255, 255, 255, 0.2);
            color: white;
            backdrop-filter: blur(4px);
        }

            .btn-secondary:hover {
                background: rgba(255, 255, 255, 0.3);
            }

        .btn-form-secondary {
            background: #f8fafc;
            color: var(--text-secondary);
            border: 1px solid var(--border);
        }

            .btn-form-secondary:hover {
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

            .stat-card:nth-child(4)::before {
                background: var(--error);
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

        .stat-card:nth-child(4) .stat-icon {
            background: var(--error);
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

        /* Add New Review Section */
        .add-review-section {
            background: var(--surface);
            border-radius: 16px;
            padding: 24px;
            margin-bottom: 30px;
            box-shadow: var(--shadow);
            border: 2px solid var(--primary);
            position: relative;
        }

            .add-review-section::before {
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

        .add-review-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 2px solid var(--border);
        }

        .add-review-title {
            font-size: 24px;
            font-weight: 700;
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 10px;
        }

            .add-review-title i {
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

        .rating-container {
            display: flex;
            gap: 8px;
            margin-top: 5px;
        }

        .rating-star {
            font-size: 24px;
            color: #ddd;
            cursor: pointer;
            transition: color 0.2s;
        }

            .rating-star.active {
                color: #ffc107;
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

        .review-card {
            background: var(--surface);
            border-radius: 16px;
            padding: 24px;
            box-shadow: var(--shadow);
            transition: all 0.3s ease;
            margin-bottom: 20px;
            position: relative;
            overflow: hidden;
        }

            .review-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 6px;
                height: 100%;
                background: var(--primary);
            }

            .review-card:hover {
                transform: translateY(-5px);
                box-shadow: var(--shadow-lg);
            }

        .review-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .review-title {
            font-size: 20px;
            font-weight: 700;
            color: var(--text-primary);
            display: flex;
            align-items: center;
            gap: 10px;
        }

            .review-title i {
                color: var(--primary);
                font-size: 24px;
            }

        .review-badges {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .review-details {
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

        .review-text {
            font-size: 15px;
            line-height: 1.5;
            color: var(--text-primary);
            margin-bottom: 20px;
            max-height: 100px;
            overflow: hidden;
            position: relative;
        }

            .review-text.expanded {
                max-height: none;
            }

        .read-more {
            color: var(--primary);
            cursor: pointer;
            font-weight: 500;
            font-size: 14px;
            margin-top: 8px;
            display: inline-block;
        }

        .review-actions {
            display: flex;
            gap: 12px;
            margin-top: 16px;
        }

        .rating-display {
            display: flex;
            gap: 2px;
        }

            .rating-display .star {
                color: #ffc107;
                font-size: 16px;
            }

                .rating-display .star.empty {
                    color: #ddd;
                }

        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status-approved {
            background: rgba(16, 185, 129, 0.1);
            color: var(--success);
        }

        .status-pending {
            background: rgba(245, 158, 11, 0.1);
            color: var(--warning);
        }

        .helpful-votes {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 14px;
            color: var(--text-secondary);
        }

            .helpful-votes i {
                color: var(--primary);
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

            .review-details {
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
    Book Reviews Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <div class="book-reviews-container">
        <div class="page-header">
            <h1 class="page-title">
                <i class="fas fa-star"></i>
                Book Reviews Management
            </h1>
            <div class="btn-group">
                <asp:Button ID="btnExport" runat="server" Text="Export CSV" CssClass="btn btn-secondary" OnClick="btnExport_Click" />
            </div>
        </div>

        <!-- Add New Review Section -->
        <div class="add-review-section">
            <div class="add-review-header">
                <h2 class="add-review-title">
                    <i class="fas fa-plus-circle"></i>
                    Add New Review
                </h2>
            </div>
            <div class="form-grid">
                <div class="form-group">
                    <label>
                        <i class="fas fa-book"></i>
                        Book *
                    </label>
                    <asp:DropDownList ID="ddlBookModal" runat="server">
                        <asp:ListItem Text="Select Book" Value=""></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvBook" runat="server"
                        ControlToValidate="ddlBookModal"
                        InitialValue=""
                        ErrorMessage="Book is required"
                        ForeColor="Red"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-user"></i>
                        Member *
                    </label>
                    <asp:DropDownList ID="ddlMemberModal" runat="server">
                        <asp:ListItem Text="Select Member" Value=""></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvMember" runat="server"
                        ControlToValidate="ddlMemberModal"
                        InitialValue=""
                        ErrorMessage="Member is required"
                        ForeColor="Red"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-star"></i>
                        Rating *
                    </label>
                    <div class="rating-container" id="ratingContainer">
                        <span class="rating-star" data-rating="1">★</span>
                        <span class="rating-star" data-rating="2">★</span>
                        <span class="rating-star" data-rating="3">★</span>
                        <span class="rating-star" data-rating="4">★</span>
                        <span class="rating-star" data-rating="5">★</span>
                    </div>
                    <asp:HiddenField ID="hfRating" runat="server" Value="0" />
                    <asp:CustomValidator ID="cvRating" runat="server"
                        ClientValidationFunction="validateRating"
                        ErrorMessage="Please select a rating"
                        ForeColor="Red"
                        Display="Dynamic">
                    </asp:CustomValidator>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-heading"></i>
                        Review Title *
                    </label>
                    <asp:TextBox ID="txtReviewTitle" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvReviewTitle" runat="server"
                        ControlToValidate="txtReviewTitle"
                        ErrorMessage="Review title is required"
                        ForeColor="Red"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>
                <div class="form-group full-width">
                    <label>
                        <i class="fas fa-comment-alt"></i>
                        Review Text *
                    </label>
                    <asp:TextBox ID="txtReviewText" runat="server" TextMode="MultiLine" Rows="5"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvReviewText" runat="server"
                        ControlToValidate="txtReviewText"
                        ErrorMessage="Review text is required"
                        ForeColor="Red"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-thumbs-up"></i>
                        Helpful Votes
                    </label>
                    <asp:TextBox ID="txtHelpfulVotes" runat="server" TextMode="Number" Text="0"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-check-circle"></i>
                        Approval Status
                    </label>
                    <div class="checkbox-group">
                        <asp:CheckBox ID="chkIsApproved" runat="server" />
                        <label for="chkIsApproved">Approved</label>
                    </div>
                </div>
            </div>
            <div class="form-actions">
                <asp:Button ID="btnSave" runat="server" Text="Save Review" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                <asp:Button ID="btnClearForm" runat="server" Text="Clear Form" CssClass="btn btn-form-secondary" OnClick="btnClearForm_Click" />
            </div>
        </div>

        <div class="stats-container">
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-comments"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="totalReviews" runat="server">0</div>
                        <div class="stat-label">Total Reviews</div>
                    </div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="approvedReviews" runat="server">0</div>
                        <div class="stat-label">Approved Reviews</div>
                    </div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="pendingReviews" runat="server">0</div>
                        <div class="stat-label">Pending Reviews</div>
                    </div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-star-half-alt"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="avgRating" runat="server">0.0</div>
                        <div class="stat-label">Average Rating</div>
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
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Review Title, Book Title, Member Name..."></asp:TextBox>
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
                        <i class="fas fa-user"></i>
                        Member
                    </label>
                    <asp:DropDownList ID="ddlMember" runat="server">
                        <asp:ListItem Text="All Members" Value=""></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="search-group">
                    <label>
                        <i class="fas fa-star"></i>
                        Rating
                    </label>
                    <asp:DropDownList ID="ddlRating" runat="server">
                        <asp:ListItem Text="All Ratings" Value=""></asp:ListItem>
                        <asp:ListItem Text="5 Stars" Value="5"></asp:ListItem>
                        <asp:ListItem Text="4 Stars" Value="4"></asp:ListItem>
                        <asp:ListItem Text="3 Stars" Value="3"></asp:ListItem>
                        <asp:ListItem Text="2 Stars" Value="2"></asp:ListItem>
                        <asp:ListItem Text="1 Star" Value="1"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="search-group">
                    <label>
                        <i class="fas fa-check-circle"></i>
                        Approval Status
                    </label>
                    <asp:DropDownList ID="ddlApprovalStatus" runat="server">
                        <asp:ListItem Text="All Statuses" Value=""></asp:ListItem>
                        <asp:ListItem Text="Approved" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Pending" Value="0"></asp:ListItem>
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
                <div class="table-title">Book Reviews List</div>
                <div>
                    <asp:Label ID="lblTotal" runat="server" Text="Total: 0 reviews" CssClass="text-secondary"></asp:Label>
                </div>
            </div>
            <div class="table-container">
                <asp:GridView ID="gvBookReviews" runat="server" AutoGenerateColumns="False" CssClass="table"
                    AllowPaging="True" PageSize="10" OnPageIndexChanging="gvBookReviews_PageIndexChanging"
                    OnRowCommand="gvBookReviews_RowCommand" DataKeyNames="ReviewID">
                    <columns>
                        <asp:BoundField DataField="ReviewID" HeaderText="ID" />
                        <asp:BoundField DataField="BookTitle" HeaderText="Book Title" />
                        <asp:BoundField DataField="MemberName" HeaderText="Member Name" />
                        <asp:TemplateField HeaderText="Rating">
                            <itemtemplate>
                                <div class="rating-display">
                                    <%# GetRatingStars(Convert.ToInt32(Eval("Rating"))) %>
                                </div>
                            </itemtemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="ReviewTitle" HeaderText="Review Title" />
                        <asp:TemplateField HeaderText="Status">
                            <itemtemplate>
                                <span class='status-badge status-<%# Convert.ToBoolean(Eval("IsApproved")) ? "approved" : "pending" %>'>
                                    <%# Convert.ToBoolean(Eval("IsApproved")) ? "Approved" : "Pending" %>
                                </span>
                            </itemtemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="HelpfulVotes" HeaderText="Helpful Votes" />
                        <asp:BoundField DataField="CreatedDate" HeaderText="Created Date" DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:TemplateField HeaderText="Actions">
                            <itemtemplate>
                                <div class="action-buttons">
                                    <asp:LinkButton ID="btnEdit" runat="server" CausesValidation="false" CommandName="EditReview" CommandArgument='<%# Eval("ReviewID") %>'
                                        CssClass="btn-icon btn-edit" ToolTip="Edit">
                                        <i class="fas fa-edit"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" CausesValidation="false" CommandName="DeleteReview" CommandArgument='<%# Eval("ReviewID") %>'
                                        CssClass="btn-icon btn-delete" ToolTip="Delete" OnClientClick="return confirm('Are you sure you want to delete this review?');">
                                        <i class="fas fa-trash"></i>
                                    </asp:LinkButton>
                                </div>
                            </itemtemplate>
                        </asp:TemplateField>
                    </columns>
                    <pagerstyle cssclass="pagination" />
                </asp:GridView>
            </div>
        </div>

        <!-- Card View -->
        <div id="cardView" style="display: none;">
            <asp:Repeater ID="rptBookReviews" runat="server" OnItemCommand="rptBookReviews_ItemCommand">
                <itemtemplate>
                    <div class="review-card">
                        <div class="review-header">
                            <div class="review-title">
                                <i class="fas fa-comment-alt"></i>
                                <%# Eval("ReviewTitle") %>
                            </div>
                            <div class="review-badges">
                                <div class="rating-display">
                                    <%# GetRatingStars(Convert.ToInt32(Eval("Rating"))) %>
                                </div>
                                <span class='status-badge status-<%# Convert.ToBoolean(Eval("IsApproved")) ? "approved" : "pending" %>'>
                                    <%# Convert.ToBoolean(Eval("IsApproved")) ? "Approved" : "Pending" %>
                                </span>
                            </div>
                        </div>
                        <div class="review-details">
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-book"></i>
                                    Book
                                </span>
                                <span class="detail-value"><%# Eval("BookTitle") %></span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-user"></i>
                                    Member
                                </span>
                                <span class="detail-value"><%# Eval("MemberName") %></span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-calendar"></i>
                                    Created Date
                                </span>
                                <span class="detail-value"><%# Eval("CreatedDate", "{0:MMM dd, yyyy}") %></span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-thumbs-up"></i>
                                    Helpful Votes
                                </span>
                                <div class="helpful-votes">
                                    <i class="fas fa-thumbs-up"></i>
                                    <span><%# Eval("HelpfulVotes") %></span>
                                </div>
                            </div>
                        </div>
                        <div class="review-text" id="reviewText-<%# Eval("ReviewID") %>">
                            <%# Eval("ReviewText") %>
                        </div>
                        <%# IfNeedsReadMore(Eval("ReviewText").ToString()) %>
                        <div class="review-actions">
                            <asp:LinkButton ID="btnEditCard" runat="server" CommandName="EditReview" CommandArgument='<%# Eval("ReviewID") %>'
                                CssClass="btn btn-primary" style="padding: 8px 16px; font-size: 14px;">
                                <i class="fas fa-edit"></i>Edit
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDeleteCard" runat="server" CommandName="DeleteReview" CommandArgument='<%# Eval("ReviewID") %>'
                                CssClass="btn btn-danger" style="padding: 8px 16px; font-size: 14px;"
                                OnClientClick="return confirm('Are you sure you want to delete this review?');">
                                <i class="fas fa-trash"></i>Delete
                            </asp:LinkButton>
                        </div>
                    </div>
                </itemtemplate>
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

        function toggleReadMore(element) {
            const reviewText = element.previousElementSibling;
            if (reviewText.classList.contains('expanded')) {
                reviewText.classList.remove('expanded');
                element.textContent = 'Read more';
            } else {
                reviewText.classList.add('expanded');
                element.textContent = 'Read less';
            }
        }

        // Custom validation function for rating
        function validateRating(sender, args) {
            const ratingField = document.getElementById('<%= hfRating.ClientID %>');
            const rating = parseInt(ratingField.value);
            args.IsValid = (rating >= 1 && rating <= 5);
        }

        // Rating stars functionality
        document.addEventListener('DOMContentLoaded', function () {
            const ratingStars = document.querySelectorAll('.rating-star');
            const ratingField = document.getElementById('<%= hfRating.ClientID %>');

            // Set initial rating
            if (ratingField && ratingField.value) {
                const initialRating = parseInt(ratingField.value);
                ratingStars.forEach((star, index) => {
                    if (index < initialRating) {
                        star.classList.add('active');
                    }
                });
            }

            ratingStars.forEach(star => {
                star.addEventListener('click', function () {
                    const rating = parseInt(this.getAttribute('data-rating'));
                    ratingField.value = rating;

                    // Update UI
                    ratingStars.forEach((s, index) => {
                        if (index < rating) {
                            s.classList.add('active');
                        } else {
                            s.classList.remove('active');
                        }
                    });
                });

                // Add hover effect
                star.addEventListener('mouseenter', function () {
                    const rating = parseInt(this.getAttribute('data-rating'));
                    ratingStars.forEach((s, index) => {
                        if (index < rating) {
                            s.classList.add('active');
                        }
                    });
                });

                star.addEventListener('mouseleave', function () {
                    const currentRating = parseInt(ratingField.value);
                    ratingStars.forEach((s, index) => {
                        if (index < currentRating) {
                            s.classList.add('active');
                        } else {
                            s.classList.remove('active');
                        }
                    });
                });
            });
        });

        // Function to update rating stars
        function updateRatingStars(rating) {
            const ratingStars = document.querySelectorAll('.rating-star');
            const ratingField = document.getElementById('<%= hfRating.ClientID %>');

            ratingField.value = rating;

            ratingStars.forEach((star, index) => {
                if (index < rating) {
                    star.classList.add('active');
                } else {
                    star.classList.remove('active');
                }
            });
        }
    </script>
</asp:Content>
