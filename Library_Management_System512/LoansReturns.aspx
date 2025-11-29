<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="LoansReturns.aspx.cs" Inherits="Library_Management_System512.LoansReturns" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .tab-container {
            margin-bottom: 24px;
        }
        
        .tab-buttons {
            display: flex;
            border-bottom: 2px solid #dee2e6;
            margin-bottom: 24px;
        }
        
        .tab-button {
            padding: 12px 24px;
            background: none;
            border: none;
            border-bottom: 3px solid transparent;
            font-weight: 600;
            color: #6c757d;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .tab-button.active {
            color: #007bff;
            border-bottom-color: #007bff;
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        .form-section {
            background: #fff;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .form-section h3 {
            margin-bottom: 20px;
            color: #343a40;
            font-size: 18px;
            font-weight: 600;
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
            color: #343a40;
        }
        
        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            font-size: 14px;
            transition: border-color 0.3s ease;
        }
        
        .form-control:focus {
            outline: none;
            border-color: #007bff;
            box-shadow: 0 0 0 3px rgba(0,123,255,0.1);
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
            background: #007bff;
            color: white;
        }
        
        .btn-primary:hover {
            background: #0056b3;
        }
        
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        
        .btn-success {
            background: #28a745;
            color: white;
        }
        
        .btn-warning {
            background: #ffc107;
            color: white;
        }
        
        .btn-danger {
            background: #dc3545;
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
        
        .book-info {
            background: #f1f5f9;
            padding: 16px;
            border-radius: 8px;
            margin-top: 16px;
        }
        
        .book-info h4 {
            margin-bottom: 8px;
            color: #007bff;
        }
        
        .book-info p {
            margin-bottom: 4px;
        }
        
        .book-info .label {
            font-weight: 600;
            display: inline-block;
            width: 120px;
        }
        
        .search-container {
            position: relative;
            margin-bottom: 24px;
        }
        
        .search-input {
            width: 100%;
            padding: 12px 16px 12px 44px;
            border: 1px solid #ced4da;
            border-radius: 8px;
            font-size: 14px;
        }
        
        .search-icon {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
        }
        
        .empty-state {
            text-align: center;
            padding: 40px;
            color: #6c757d;
        }
        
        .empty-state i {
            font-size: 48px;
            margin-bottom: 16px;
            opacity: 0.5;
        }
        
        .fine-info {
            background: rgba(220, 53, 69, 0.05);
            border: 1px solid rgba(220, 53, 69, 0.2);
            border-radius: 8px;
            padding: 16px;
            margin-top: 16px;
        }
        
        .fine-info h4 {
            color: #dc3545;
            margin-bottom: 8px;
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
            background: rgba(40, 167, 69, 0.1);
            color: #28a745;
            border-left: 4px solid #28a745;
        }
        
        .notification.error {
            background: rgba(220, 53, 69, 0.1);
            color: #dc3545;
            border-left: 4px solid #dc3545;
        }
        
        .notification.warning {
            background: rgba(255, 193, 7, 0.1);
            color: #ffc107;
            border-left: 4px solid #ffc107;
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
        
        .table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        
        .table th, .table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #dee2e6;
        }
        
        .table th {
            background-color: #f8f9fa;
            font-weight: 600;
        }
        
        .table-striped tr:nth-child(even) {
            background-color: #f8f9fa;
        }
        
        .gridview-button {
            padding: 6px 12px;
            font-size: 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 5px;
        }
        
        .gridview-button-primary {
            background-color: #007bff;
            color: white;
        }
        
        .gridview-button-success {
            background-color: #28a745;
            color: white;
        }
        
        .gridview-button-warning {
            background-color: #ffc107;
            color: white;
        }
        
        .member-preview {
            background: rgba(0, 123, 255, 0.05);
            border: 1px solid rgba(0, 123, 255, 0.2);
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 20px;
        }
        
        .member-preview h4 {
            color: #007bff;
            margin-bottom: 8px;
        }
        
        .book-preview {
            background: rgba(40, 167, 69, 0.05);
            border: 1px solid rgba(40, 167, 69, 0.2);
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 20px;
        }
        
        .book-preview h4 {
            color: #28a745;
            margin-bottom: 8px;
        }
        
        .loan-summary {
            background: rgba(255, 193, 7, 0.05);
            border: 1px solid rgba(255, 193, 7, 0.2);
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 20px;
        }
        
        .loan-summary h4 {
            color: #ffc107;
            margin-bottom: 8px;
        }
        
        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
        }
        
        .summary-label {
            font-weight: 600;
        }
        
        .summary-value {
            font-weight: 500;
        }
        
        .search-hint {
            font-size: 12px;
            color: #6c757d;
            margin-top: 4px;
        }
        
        .status-badge {
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }
        
        .status-active {
            background-color: rgba(0, 123, 255, 0.1);
            color: #007bff;
        }
        
        .status-overdue {
            background-color: rgba(220, 53, 69, 0.1);
            color: #dc3545;
        }
        
        .stats-container {
            display: flex;
            gap: 20px;
            margin-bottom: 24px;
        }
        
        .stat-card {
            flex: 1;
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            text-align: center;
        }
        
        .stat-value {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 8px;
        }
        
        .stat-label {
            font-size: 14px;
            color: #6c757d;
        }
        
        .stat-card.primary {
            border-top: 4px solid #007bff;
        }
        
        .stat-card.success {
            border-top: 4px solid #28a745;
        }
        
        .stat-card.warning {
            border-top: 4px solid #ffc107;
        }
        
        .stat-card.error {
            border-top: 4px solid #dc3545;
        }
        
        .view-toggle {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .view-toggle button {
            padding: 8px 16px;
            border: 1px solid #ced4da;
            background: white;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .view-toggle button.active {
            background: #007bff;
            color: white;
            border-color: #007bff;
        }
        
        .loans-list-container {
            display: none;
        }
        
        .loans-list-container.active {
            display: block;
        }
        
        .loan-card {
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            border-left: 4px solid #007bff;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .loan-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.1);
        }
        
        .loan-card.overdue {
            border-left-color: #dc3545;
        }
        
        .loan-card.due-soon {
            border-left-color: #ffc107;
        }
        
        .loan-card-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }
        
        .loan-card-title {
            flex: 1;
        }
        
        .loan-card-title h4 {
            margin: 0 0 5px 0;
            color: #343a40;
            font-size: 18px;
        }
        
        .loan-card-title p {
            margin: 0;
            color: #6c757d;
            font-size: 14px;
        }
        
        .loan-card-status {
            text-align: right;
        }
        
        .loan-card-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 15px;
        }
        
        .loan-detail-item {
            display: flex;
            flex-direction: column;
        }
        
        .loan-detail-label {
            font-size: 12px;
            color: #6c757d;
            margin-bottom: 4px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .loan-detail-value {
            font-size: 14px;
            color: #343a40;
            font-weight: 500;
        }
        
        .loan-card-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
            padding-top: 15px;
            border-top: 1px solid #dee2e6;
        }
        
        .days-remaining {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            font-weight: 600;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
        }
        
        .days-remaining.positive {
            background: rgba(40, 167, 69, 0.1);
            color: #28a745;
        }
        
        .days-remaining.zero {
            background: rgba(255, 193, 7, 0.1);
            color: #ffc107;
        }
        
        .days-remaining.negative {
            background: rgba(220, 53, 69, 0.1);
            color: #dc3545;
        }
        
        .fine-amount {
            color: #dc3545;
            font-weight: 600;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Loans & Returns
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <div class="tab-container">
        <div class="tab-buttons">
            <button type="button" class="tab-button active" onclick="showTab('loan-tab')">
                <i class="fas fa-book-reader"></i> Add Loan
            </button>
            <button type="button" class="tab-button" onclick="showTab('return-tab')">
                <i class="fas fa-undo"></i> Return Books
            </button>
            <button type="button" class="tab-button" onclick="showTab('active-tab')">
                <i class="fas fa-book-open"></i> Active Loans
            </button>
            <button type="button" class="tab-button" onclick="showTab('history-tab')">
                <i class="fas fa-history"></i> Loan History
            </button>
        </div>
        
        <!-- Add Loan Tab -->
        <div id="loan-tab" class="tab-content active">
            <div class="form-section">
                <h3>Loan Information</h3>
                
                <!-- Member Selection -->
                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlAddMember">Select Member</label>
                        <asp:DropDownList ID="ddlAddMember" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlAddMember_SelectedIndexChanged">
                            <asp:ListItem Value="0">-- Select Member --</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="txtAddMemberSearch">Or Search by Name/Code</label>
                        <asp:TextBox ID="txtAddMemberSearch" runat="server" CssClass="form-control" placeholder="Type to search members..." AutoPostBack="true" OnTextChanged="txtAddMemberSearch_TextChanged"></asp:TextBox>
                        <div class="search-hint">Start typing to search by first name, last name, or member code</div>
                    </div>
                </div>
                
                <asp:Panel ID="pnlAddMemberInfo" runat="server" Visible="false" CssClass="member-preview">
                    <h4>Member Details</h4>
                    <div class="form-row">
                        <div class="form-group">
                            <p><span class="label">Name:</span> <asp:Label ID="lblAddMemberName" runat="server"></asp:Label></p>
                        </div>
                        <div class="form-group">
                            <p><span class="label">Email:</span> <asp:Label ID="lblAddMemberEmail" runat="server"></asp:Label></p>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <p><span class="label">Membership:</span> <asp:Label ID="lblAddMembershipType" runat="server"></asp:Label></p>
                        </div>
                        <div class="form-group">
                            <p><span class="label">Active Loans:</span> <asp:Label ID="lblAddActiveLoans" runat="server"></asp:Label></p>
                        </div>
                    </div>
                </asp:Panel>
                
                <!-- Book Selection -->
                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlAddBook">Select Book</label>
                        <asp:DropDownList ID="ddlAddBook" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlAddBook_SelectedIndexChanged">
                            <asp:ListItem Value="0">-- Select Book --</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="txtAddBookSearch">Or Search by Title/ISBN</label>
                        <asp:TextBox ID="txtAddBookSearch" runat="server" CssClass="form-control" placeholder="Type to search books..." AutoPostBack="true" OnTextChanged="txtAddBookSearch_TextChanged"></asp:TextBox>
                        <div class="search-hint">Start typing to search by title or ISBN</div>
                    </div>
                </div>
                
                <asp:Panel ID="pnlAddBookInfo" runat="server" Visible="false" CssClass="book-preview">
                    <h4>Book Details</h4>
                    <div class="form-row">
                        <div class="form-group">
                            <p><span class="label">Title:</span> <asp:Label ID="lblAddBookTitle" runat="server"></asp:Label></p>
                        </div>
                        <div class="form-group">
                            <p><span class="label">Author:</span> <asp:Label ID="lblAddBookAuthor" runat="server"></asp:Label></p>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <p><span class="label">ISBN:</span> <asp:Label ID="lblAddBookISBN" runat="server"></asp:Label></p>
                        </div>
                        <div class="form-group">
                            <p><span class="label">Available Copies:</span> <asp:Label ID="lblAddAvailableCopies" runat="server"></asp:Label></p>
                        </div>
                    </div>
                </asp:Panel>
                
                <!-- Book Copy Selection -->
                <div class="form-row" id="bookCopyRow" runat="server" visible="false">
                    <div class="form-group">
                        <label for="ddlAddBookCopy">Select Book Copy</label>
                        <asp:DropDownList ID="ddlAddBookCopy" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">-- Select Copy --</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="txtAddDueDate">Due Date</label>
                        <asp:TextBox ID="txtAddDueDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                </div>
                
                <!-- Loan Details -->
                <div class="form-row">
                    <div class="form-group">
                        <label for="txtAddNotes">Notes</label>
                        <asp:TextBox ID="txtAddNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Optional notes about this loan"></asp:TextBox>
                    </div>
                </div>
                
                <!-- Loan Summary -->
                <asp:Panel ID="pnlAddLoanSummary" runat="server" Visible="false" CssClass="loan-summary">
                    <h4>Loan Summary</h4>
                    <div class="summary-row">
                        <span class="summary-label">Member:</span>
                        <span class="summary-value"><asp:Label ID="lblSummaryMember" runat="server"></asp:Label></span>
                    </div>
                    <div class="summary-row">
                        <span class="summary-label">Book:</span>
                        <span class="summary-value"><asp:Label ID="lblSummaryBook" runat="server"></asp:Label></span>
                    </div>
                    <div class="summary-row">
                        <span class="summary-label">Copy ID:</span>
                        <span class="summary-value"><asp:Label ID="lblSummaryCopyID" runat="server"></asp:Label></span>
                    </div>
                    <div class="summary-row">
                        <span class="summary-label">Due Date:</span>
                        <span class="summary-value"><asp:Label ID="lblSummaryDueDate" runat="server"></asp:Label></span>
                    </div>
                    <div class="summary-row">
                        <span class="summary-label">Loan Period:</span>
                        <span class="summary-value"><asp:Label ID="lblSummaryLoanPeriod" runat="server"></asp:Label> days</span>
                    </div>
                </asp:Panel>
                
                <div class="btn-group">
                    <asp:Button ID="btnPreviewAddLoan" runat="server" Text="Preview Loan" CssClass="btn btn-primary" OnClick="btnPreviewAddLoan_Click" />
                    <asp:Button ID="btnProcessAddLoan" runat="server" Text="Process Loan" CssClass="btn btn-success" OnClick="btnProcessAddLoan_Click" Visible="false" />
                    <asp:Button ID="btnClearAddLoan" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClearAddLoan_Click" />
                </div>
            </div>
        </div>
        
        <!-- Return Books Tab -->
        <div id="return-tab" class="tab-content">
            <div class="form-section">
                <h3>Book Return</h3>
                <div class="form-row">
                    <div class="form-group">
                        <label for="txtReturnBarcode">Book Barcode</label>
                        <asp:TextBox ID="txtReturnBarcode" runat="server" CssClass="form-control" placeholder="Scan or enter barcode"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnSearchReturn" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearchReturn_Click" />
                    </div>
                </div>
                
                <asp:Panel ID="pnlReturnInfo" runat="server" Visible="false">
                    <div class="book-info">
                        <h4>Loan Details</h4>
                        <p><span class="label">Book Title:</span> <asp:Label ID="lblReturnTitle" runat="server"></asp:Label></p>
                        <p><span class="label">Member:</span> <asp:Label ID="lblReturnMember" runat="server"></asp:Label></p>
                        <p><span class="label">Loan Date:</span> <asp:Label ID="lblLoanDate" runat="server"></asp:Label></p>
                        <p><span class="label">Due Date:</span> <asp:Label ID="lblDueDate" runat="server"></asp:Label></p>
                        <p><span class="label">Days Overdue:</span> <asp:Label ID="lblDaysOverdue" runat="server"></asp:Label></p>
                    </div>
                    
                    <asp:Panel ID="pnlFineInfo" runat="server" Visible="false" CssClass="fine-info">
                        <h4>Fine Information</h4>
                        <p><span class="label">Fine Amount:</span> <asp:Label ID="lblFineAmount" runat="server"></asp:Label></p>
                        <p><span class="label">Reason:</span> <asp:Label ID="lblFineReason" runat="server"></asp:Label></p>
                    </asp:Panel>
                    
                    <div class="btn-group">
                        <asp:Button ID="btnProcessReturn" runat="server" Text="Process Return" CssClass="btn btn-success" OnClick="btnProcessReturn_Click" />
                        <asp:Button ID="btnRenewLoan" runat="server" Text="Renew Loan" CssClass="btn btn-warning" OnClick="btnRenewLoan_Click" />
                        <asp:Button ID="btnClearReturn" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClearReturn_Click" />
                    </div>
                </asp:Panel>
            </div>
        </div>
        
        <!-- Active Loans Tab -->
        <div id="active-tab" class="tab-content">
            <div class="form-section">
                <h3>Active Loans</h3>
                
                <!-- Statistics Cards -->
                <div class="stats-container">
                    <div class="stat-card primary">
                        <div class="stat-value"><asp:Label ID="lblTotalActiveLoans" runat="server" Text="0"></asp:Label></div>
                        <div class="stat-label">Total Active Loans</div>
                    </div>
                    <div class="stat-card warning">
                        <div class="stat-value"><asp:Label ID="lblOverdueLoans" runat="server" Text="0"></asp:Label></div>
                        <div class="stat-label">Overdue Loans</div>
                    </div>
                    <div class="stat-card success">
                        <div class="stat-value"><asp:Label ID="lblDueToday" runat="server" Text="0"></asp:Label></div>
                        <div class="stat-label">Due Today</div>
                    </div>
                    <div class="stat-card error">
                        <div class="stat-value"><asp:Label ID="lblTotalFines" runat="server" Text="$0.00"></asp:Label></div>
                        <div class="stat-label">Total Fines</div>
                    </div>
                </div>
                
                <!-- Search and Filter -->
                <div class="search-container">
                    <i class="fas fa-search search-icon"></i>
                    <asp:TextBox ID="txtSearchActive" runat="server" CssClass="search-input" placeholder="Search by member name, book title, or barcode..." AutoPostBack="true" OnTextChanged="txtSearchActive_TextChanged"></asp:TextBox>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlMemberFilter">Member Filter</label>
                        <asp:DropDownList ID="ddlMemberFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMemberFilter_SelectedIndexChanged">
                            <asp:ListItem Value="0">All Members</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="ddlActiveStatusFilter">Status Filter</label>
                        <asp:DropDownList ID="ddlActiveStatusFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlActiveStatusFilter_SelectedIndexChanged">
                            <asp:ListItem Value="All">All Active Loans</asp:ListItem>
                            <asp:ListItem Value="Active">Active</asp:ListItem>
                            <asp:ListItem Value="Overdue">Overdue</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="txtDueDateFrom">Due Date From</label>
                        <asp:TextBox ID="txtDueDateFrom" runat="server" CssClass="form-control" TextMode="Date" AutoPostBack="true" OnTextChanged="txtDueDateFrom_TextChanged"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtDueDateTo">Due Date To</label>
                        <asp:TextBox ID="txtDueDateTo" runat="server" CssClass="form-control" TextMode="Date" AutoPostBack="true" OnTextChanged="txtDueDateTo_TextChanged"></asp:TextBox>
                    </div>
                </div>
                
                <!-- View Toggle Buttons -->
                <div class="view-toggle">
                    <button type="button" id="btnGridView" class="active" onclick="toggleView('grid')">
                        <i class="fas fa-table"></i> Grid View
                    </button>
                    <button type="button" id="btnListView" onclick="toggleView('list')">
                        <i class="fas fa-list"></i> List View
                    </button>
                </div>
                
                <!-- Active Loans Grid View -->
                <div id="gridView" class="loans-list-container active">
                    <asp:GridView ID="gvActiveLoans" runat="server" AutoGenerateColumns="False" CssClass="table table-striped" AllowPaging="true" PageSize="15" OnPageIndexChanging="gvActiveLoans_PageIndexChanging" OnRowDataBound="gvActiveLoans_RowDataBound" OnRowCommand="gvActiveLoans_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="LoanID" HeaderText="Loan ID" />
                            <asp:BoundField DataField="MemberName" HeaderText="Member" />
                            <asp:BoundField DataField="BookTitle" HeaderText="Book Title" />
                            <asp:BoundField DataField="Barcode" HeaderText="Barcode" />
                            <asp:BoundField DataField="LoanDate" HeaderText="Loan Date" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="DueDate" HeaderText="Due Date" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:TemplateField HeaderText="Days Remaining">
                                <ItemTemplate>
                                    <asp:Label ID="lblDaysRemaining" runat="server"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <asp:Label ID="lblLoanStatus" runat="server" Text='<%# Eval("LoanStatus") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="TotalFine" HeaderText="Fine" DataFormatString="{0:C}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:Button ID="btnReturnBook" runat="server" Text="Return" CommandName="ReturnBook" CommandArgument='<%# Eval("LoanID") %>' CssClass="gridview-button gridview-button-success" />
                                    <asp:Button ID="btnRenewLoan" runat="server" Text="Renew" CommandName="RenewLoan" CommandArgument='<%# Eval("LoanID") %>' CssClass="gridview-button gridview-button-warning" />
                                    <asp:Button ID="btnViewDetails" runat="server" Text="Details" CommandName="ViewDetails" CommandArgument='<%# Eval("LoanID") %>' CssClass="gridview-button gridview-button-primary" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                
                <!-- Active Loans List View -->
                <div id="listView" class="loans-list-container">
                    <asp:Repeater ID="rptActiveLoansList" runat="server" OnItemCommand="rptActiveLoansList_ItemCommand">
                        <ItemTemplate>
                            <div class="loan-card <%# GetLoanCardClass(Eval("DueDate"), Eval("LoanStatus")) %>">
                                <div class="loan-card-header">
                                    <div class="loan-card-title">
                                        <h4><%# Eval("BookTitle") %></h4>
                                        <p>Loan ID: <%# Eval("LoanID") %> | Barcode: <%# Eval("Barcode") %></p>
                                    </div>
                                    <div class="loan-card-status">
                                        <span class="status-badge <%# GetStatusBadgeClass(Eval("LoanStatus")) %>">
                                            <%# Eval("LoanStatus") %>
                                        </span>
                                        <div class="days-remaining <%# GetDaysRemainingClass(Eval("DueDate")) %>">
                                            <i class="fas fa-clock"></i>
                                            <%# GetDaysRemainingText(Eval("DueDate")) %>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="loan-card-details">
                                    <div class="loan-detail-item">
                                        <span class="loan-detail-label">Member</span>
                                        <span class="loan-detail-value"><%# Eval("MemberName") %></span>
                                    </div>
                                    <div class="loan-detail-item">
                                        <span class="loan-detail-label">Loan Date</span>
                                        <span class="loan-detail-value"><%# Convert.ToDateTime(Eval("LoanDate")).ToString("dd MMM yyyy") %></span>
                                    </div>
                                    <div class="loan-detail-item">
                                        <span class="loan-detail-label">Due Date</span>
                                        <span class="loan-detail-value"><%# Convert.ToDateTime(Eval("DueDate")).ToString("dd MMM yyyy") %></span>
                                    </div>
                                    <div class="loan-detail-item">
                                        <span class="loan-detail-label">Fine Amount</span>
                                        <span class="loan-detail-value <%# Convert.ToDecimal(Eval("TotalFine")) > 0 ? "fine-amount" : "" %>">
                                            <%# Convert.ToDecimal(Eval("TotalFine")).ToString("C") %>
                                        </span>
                                    </div>
                                </div>
                                
                                <div class="loan-card-actions">
                                    <asp:Button ID="btnReturnBook" runat="server" Text="Return" CommandName="ReturnBook" CommandArgument='<%# Eval("LoanID") %>' CssClass="btn btn-success btn-sm" />
                                    <asp:Button ID="btnRenewLoan" runat="server" Text="Renew" CommandName="RenewLoan" CommandArgument='<%# Eval("LoanID") %>' CssClass="btn btn-warning btn-sm" />
                                    <asp:Button ID="btnViewDetails" runat="server" Text="Details" CommandName="ViewDetails" CommandArgument='<%# Eval("LoanID") %>' CssClass="btn btn-primary btn-sm" />
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                
                <asp:Panel ID="pnlEmptyActive" runat="server" Visible="false" CssClass="empty-state">
                    <i class="fas fa-book-open"></i>
                    <h4>No active loans found</h4>
                    <p>There are currently no active loans in the system.</p>
                </asp:Panel>
            </div>
        </div>
        
        <!-- Loan History Tab -->
        <div id="history-tab" class="tab-content">
            <div class="form-section">
                <h3>Loan History</h3>
                <div class="search-container">
                    <i class="fas fa-search search-icon"></i>
                    <asp:TextBox ID="txtSearchHistory" runat="server" CssClass="search-input" placeholder="Search by member name, book title, or barcode..." AutoPostBack="true" OnTextChanged="txtSearchHistory_TextChanged"></asp:TextBox>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlStatusFilter">Status Filter</label>
                        <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged">
                            <asp:ListItem Value="All">All Loans</asp:ListItem>
                            <asp:ListItem Value="Active">Active</asp:ListItem>
                            <asp:ListItem Value="Overdue">Overdue</asp:ListItem>
                            <asp:ListItem Value="Returned">Returned</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="txtDateFrom">From Date</label>
                        <asp:TextBox ID="txtDateFrom" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtDateTo">To Date</label>
                        <asp:TextBox ID="txtDateTo" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnFilterHistory" runat="server" Text="Apply Filter" CssClass="btn btn-primary" OnClick="btnFilterHistory_Click" />
                    </div>
                </div>
                
                <asp:GridView ID="gvLoanHistory" runat="server" AutoGenerateColumns="False" CssClass="table table-striped" AllowPaging="true" PageSize="10" OnPageIndexChanging="gvLoanHistory_PageIndexChanging" OnRowDataBound="gvLoanHistory_RowDataBound" OnRowCommand="gvLoanHistory_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="LoanID" HeaderText="Loan ID" />
                        <asp:BoundField DataField="MemberName" HeaderText="Member" />
                        <asp:BoundField DataField="BookTitle" HeaderText="Book Title" />
                        <asp:BoundField DataField="Barcode" HeaderText="Barcode" />
                        <asp:BoundField DataField="LoanDate" HeaderText="Loan Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="DueDate" HeaderText="Due Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="ReturnDate" HeaderText="Return Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="LoanStatus" HeaderText="Status" />
                        <asp:BoundField DataField="TotalFine" HeaderText="Fine" DataFormatString="{0:C}" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button ID="btnViewDetails" runat="server" Text="Details" CommandName="ViewDetails" CommandArgument='<%# Eval("LoanID") %>' CssClass="gridview-button gridview-button-primary" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
                
                <asp:Panel ID="pnlEmptyHistory" runat="server" Visible="false" CssClass="empty-state">
                    <i class="fas fa-history"></i>
                    <h4>No loan history found</h4>
                    <p>Try adjusting your search criteria or filters.</p>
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
            event.currentTarget.classList.add('active');

            // Focus on appropriate input based on tab
            if (tabId === 'loan-tab') {
                setTimeout(() => {
                    const addMemberInput = document.getElementById('<%= ddlAddMember.ClientID %>');
                    if (addMemberInput) {
                        addMemberInput.focus();
                    }
                }, 100);
            } else if (tabId === 'return-tab') {
                setTimeout(() => {
                    const returnBarcodeInput = document.getElementById('<%= txtReturnBarcode.ClientID %>');
                    if (returnBarcodeInput) {
                        returnBarcodeInput.focus();
                    }
                }, 100);
            } else if (tabId === 'active-tab') {
                setTimeout(() => {
                    const searchActiveInput = document.getElementById('<%= txtSearchActive.ClientID %>');
                    if (searchActiveInput) {
                        searchActiveInput.focus();
                    }
                }, 100);
            }
        }

        // Toggle between grid and list view
        function toggleView(viewType) {
            const gridView = document.getElementById('gridView');
            const listView = document.getElementById('listView');
            const btnGrid = document.getElementById('btnGridView');
            const btnList = document.getElementById('btnListView');

            if (viewType === 'grid') {
                gridView.classList.add('active');
                listView.classList.remove('active');
                btnGrid.classList.add('active');
                btnList.classList.remove('active');
            } else {
                gridView.classList.remove('active');
                listView.classList.add('active');
                btnGrid.classList.remove('active');
                btnList.classList.add('active');
            }
        }

        // Focus on member dropdown after page load
        document.addEventListener('DOMContentLoaded', function () {
            const addMemberInput = document.getElementById('<%= ddlAddMember.ClientID %>');
            if (addMemberInput) {
                addMemberInput.focus();
            }
        });
    </script>
</asp:Content>