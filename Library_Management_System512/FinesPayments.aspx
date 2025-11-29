<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="FinesPayments.aspx.cs" Inherits="Library_Management_System512.FinesPayments" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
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
        
        .info-card {
            background: #f1f5f9;
            padding: 16px;
            border-radius: 8px;
            margin-top: 16px;
        }
        
        .info-card h4 {
            margin-bottom: 12px;
            color: var(--primary);
        }
        
        .info-card p {
            margin-bottom: 8px;
        }
        
        .info-card .label {
            font-weight: 600;
            display: inline-block;
            width: 120px;
        }
        
        .fine-item {
            background: var(--surface);
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 16px;
            box-shadow: var(--shadow);
            border-left: 4px solid var(--error);
        }
        
        .fine-item.paid {
            border-left-color: var(--success);
            opacity: 0.8;
        }
        
        .fine-item.waived {
            border-left-color: var(--warning);
            opacity: 0.8;
        }
        
        .fine-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
        }
        
        .fine-title {
            font-weight: 600;
            font-size: 16px;
        }
        
        .fine-status {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .status-unpaid {
            background: rgba(239, 68, 68, 0.1);
            color: var(--error);
        }
        
        .status-partial {
            background: rgba(245, 158, 11, 0.1);
            color: var(--warning);
        }
        
        .status-paid {
            background: rgba(16, 185, 129, 0.1);
            color: var(--success);
        }
        
        .status-waived {
            background: rgba(100, 116, 139, 0.1);
            color: var(--secondary);
        }
        
        .fine-details {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 8px;
            margin-bottom: 12px;
        }
        
        .fine-detail {
            font-size: 14px;
        }
        
        .fine-detail .label {
            font-weight: 600;
            display: inline-block;
            width: 100px;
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
        
        .table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        
        .table th, .table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid var(--border);
        }
        
        .table th {
            background-color: #f8f9fa;
            font-weight: 600;
        }
        
        .table-striped tr:nth-child(even) {
            background-color: #f8f9fa;
        }
        
        /* Style for GridView buttons */
        .gridview-button {
            padding: 6px 12px;
            font-size: 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 5px;
        }
        
        .gridview-button-danger {
            background-color: var(--error);
            color: white;
        }
        
        .gridview-button-primary {
            background-color: var(--primary);
            color: white;
        }
        
        .gridview-button-success {
            background-color: var(--success);
            color: white;
        }
        
        .gridview-button-warning {
            background-color: var(--warning);
            color: white;
        }
        
        /* Payment form special styling */
        .payment-form {
            background: linear-gradient(135deg, #f8fafc, #e2e8f0);
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }
        
        .payment-header {
            display: flex;
            align-items: center;
            margin-bottom: 24px;
        }
        
        .payment-icon {
            width: 48px;
            height: 48px;
            background: var(--primary);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
            margin-right: 16px;
        }
        
        .payment-title {
            font-size: 24px;
            font-weight: 700;
            color: var(--text-primary);
        }
        
        .payment-summary {
            background: white;
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 24px;
            border: 1px solid var(--border);
        }
        
        .payment-summary h4 {
            margin-bottom: 12px;
            color: var(--text-primary);
        }
        
        .payment-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
        }
        
        .payment-row.total {
            font-weight: 700;
            font-size: 16px;
            padding-top: 8px;
            border-top: 1px solid var(--border);
        }
        
        .payment-methods {
            display: flex;
            gap: 12px;
            margin-bottom: 20px;
        }
        
        .payment-method {
            flex: 1;
            padding: 16px;
            background: white;
            border: 2px solid var(--border);
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
        }
        
        .payment-method:hover {
            border-color: var(--primary);
        }
        
        .payment-method.selected {
            border-color: var(--primary);
            background: rgba(37, 99, 235, 0.05);
        }
        
        .payment-method i {
            font-size: 24px;
            margin-bottom: 8px;
            color: var(--primary);
        }
        
        .payment-method p {
            margin: 0;
            font-weight: 500;
        }
        
        .fine-stats {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 24px;
        }
        
        .stat-card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: var(--shadow);
            border-left: 4px solid;
        }
        
        .stat-card.total {
            border-color: var(--primary);
        }
        
        .stat-card.unpaid {
            border-color: var(--error);
        }
        
        .stat-card.paid {
            border-color: var(--success);
        }
        
        .stat-card.waived {
            border-color: var(--warning);
        }
        
        .stat-value {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 8px;
        }
        
        .stat-label {
            font-size: 14px;
            color: var(--text-secondary);
        }
        
        .receipt-preview {
            background: white;
            border: 1px dashed var(--border);
            border-radius: 8px;
            padding: 20px;
            margin-top: 20px;
            font-family: 'Courier New', monospace;
        }
        
        .receipt-header {
            text-align: center;
            margin-bottom: 20px;
        }
        
        .receipt-header h3 {
            margin: 0;
            font-size: 18px;
        }
        
        .receipt-line {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
        }
        
        .receipt-divider {
            border-top: 1px dashed var(--border);
            margin: 16px 0;
        }
        
        .receipt-footer {
            text-align: center;
            margin-top: 20px;
            font-style: italic;
            color: var(--text-secondary);
        }
        
        /* Chart container styles */
        .chart-container {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: var(--shadow);
            margin-bottom: 20px;
        }
        
        .chart-container h4 {
            margin-bottom: 20px;
            color: var(--text-primary);
        }
        
        .chart-placeholder {
            height: 300px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f8f9fa;
            border-radius: 8px;
            color: var(--text-secondary);
            font-style: italic;
        }
        
        .chart-stats {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-top: 20px;
        }
        
        .chart-stat {
            flex: 1;
            min-width: 200px;
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
        }
        
        .chart-stat-value {
            font-size: 24px;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 5px;
        }
        
        .chart-stat-label {
            font-size: 14px;
            color: var(--text-secondary);
        }
        
        /* Add Fine Section Styles */
        .add-fine-section {
            background: linear-gradient(135deg, #f8fafc, #e2e8f0);
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }
        
        .add-fine-header {
            display: flex;
            align-items: center;
            margin-bottom: 24px;
        }
        
        .add-fine-icon {
            width: 48px;
            height: 48px;
            background: var(--primary);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
            margin-right: 16px;
        }
        
        .add-fine-title {
            font-size: 24px;
            font-weight: 700;
            color: var(--text-primary);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Fines & Payments
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <div class="tab-container">
        <div class="tab-buttons">
            <button type="button" class="tab-button active" onclick="showTab('manage-tab')">
                <i class="fas fa-dollar-sign"></i> Manage Fines
            </button>
            <button type="button" class="tab-button" onclick="showTab('payment-tab')">
                <i class="fas fa-credit-card"></i> Process Payment
            </button>
            <button type="button" class="tab-button" onclick="showTab('history-tab')">
                <i class="fas fa-history"></i> Payment History
            </button>
            <button type="button" class="tab-button" onclick="showTab('reports-tab')">
                <i class="fas fa-chart-bar"></i> Reports
            </button>
        </div>
        
        <!-- Manage Fines Tab -->
        <div id="manage-tab" class="tab-content active">
            <!-- Add Fine Section -->
            <div class="add-fine-section">
                <div class="add-fine-header">
                    <div class="add-fine-icon">
                        <i class="fas fa-plus"></i>
                    </div>
                    <div class="add-fine-title">Add New Fine</div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlAddFineMember">Member</label>
                        <asp:DropDownList ID="ddlAddFineMember" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlAddFineMember_SelectedIndexChanged">
                            <asp:ListItem Value="">Select Member</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="ddlAddFineLoan">Loan</label>
                        <asp:DropDownList ID="ddlAddFineLoan" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select Loan</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlAddFineType">Fine Type</label>
                        <asp:DropDownList ID="ddlAddFineType" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select Type</asp:ListItem>
                            <asp:ListItem Value="Late Return">Late Return</asp:ListItem>
                            <asp:ListItem Value="Book Lost">Book Lost</asp:ListItem>
                            <asp:ListItem Value="Book Damaged">Book Damaged</asp:ListItem>
                            <asp:ListItem Value="Other">Other</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="txtAddFineAmount">Fine Amount</label>
                        <asp:TextBox ID="txtAddFineAmount" runat="server" CssClass="form-control" TextMode="Number" step="0.01" placeholder="0.00"></asp:TextBox>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="txtAddFineDueDate">Due Date</label>
                        <asp:TextBox ID="txtAddFineDueDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtAddFineDate">Fine Date</label>
                        <asp:TextBox ID="txtAddFineDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                </div>
                <div class="form-group">
                    <label for="txtAddFineDescription">Description</label>
                    <asp:TextBox ID="txtAddFineDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter fine description..."></asp:TextBox>
                </div>
                <div class="btn-group">
                    <asp:Button ID="btnSaveFine" runat="server" Text="Save Fine" CssClass="btn btn-primary" OnClick="btnSaveFine_Click" />
                    <asp:Button ID="btnClearFineForm" runat="server" Text="Clear Form" CssClass="btn btn-secondary" OnClick="btnClearFineForm_Click" />
                </div>
            </div>
            
            <div class="fine-stats">
                <div class="stat-card total">
                    <div class="stat-value" id="totalFines" runat="server">$0.00</div>
                    <div class="stat-label">Total Fines</div>
                </div>
                <div class="stat-card unpaid">
                    <div class="stat-value" id="unpaidFines" runat="server">$0.00</div>
                    <div class="stat-label">Unpaid</div>
                </div>
                <div class="stat-card paid">
                    <div class="stat-value" id="paidFines" runat="server">$0.00</div>
                    <div class="stat-label">Paid</div>
                </div>
                <div class="stat-card waived">
                    <div class="stat-value" id="waivedFines" runat="server">$0.00</div>
                    <div class="stat-label">Waived</div>
                </div>
            </div>
            
            <div class="form-section">
                <h3><i class="fas fa-search"></i> Search Fines</h3>
                <div class="search-container">
                    <i class="fas fa-search search-icon"></i>
                    <asp:TextBox ID="txtSearchFines" runat="server" CssClass="search-input" placeholder="Search by member name, fine ID, or loan ID..."></asp:TextBox>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlFineStatusFilter">Status Filter</label>
                        <asp:DropDownList ID="ddlFineStatusFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlFineStatusFilter_SelectedIndexChanged">
                            <asp:ListItem Value="All">All Fines</asp:ListItem>
                            <asp:ListItem Value="Unpaid">Unpaid</asp:ListItem>
                            <asp:ListItem Value="Partial">Partially Paid</asp:ListItem>
                            <asp:ListItem Value="Paid">Paid</asp:ListItem>
                            <asp:ListItem Value="Waived">Waived</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="ddlFineTypeFilter">Fine Type</label>
                        <asp:DropDownList ID="ddlFineTypeFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlFineTypeFilter_SelectedIndexChanged">
                            <asp:ListItem Value="All">All Types</asp:ListItem>
                            <asp:ListItem Value="Late Return">Late Return</asp:ListItem>
                            <asp:ListItem Value="Book Lost">Book Lost</asp:ListItem>
                            <asp:ListItem Value="Book Damaged">Book Damaged</asp:ListItem>
                            <asp:ListItem Value="Other">Other</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="txtFineDateFrom">From Date</label>
                        <asp:TextBox ID="txtFineDateFrom" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtFineDateTo">To Date</label>
                        <asp:TextBox ID="txtFineDateTo" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnFilterFines" runat="server" Text="Apply Filter" CssClass="btn btn-primary" OnClick="btnFilterFines_Click" />
                    </div>
                </div>
            </div>
            
            <div class="form-section">
                <h3><i class="fas fa-list"></i> Fines List</h3>
                <asp:GridView ID="gvFines" runat="server" AutoGenerateColumns="False" CssClass="table table-striped" AllowPaging="true" PageSize="10" OnPageIndexChanging="gvFines_PageIndexChanging" OnRowCommand="gvFines_RowCommand" OnRowDataBound="gvFines_RowDataBound" DataKeyNames="FineID">
                    <Columns>
                        <asp:BoundField DataField="FineID" HeaderText="Fine ID" />
                        <asp:BoundField DataField="MemberName" HeaderText="Member" />
                        <asp:BoundField DataField="LoanID" HeaderText="Loan ID" />
                        <asp:BoundField DataField="FineType" HeaderText="Type" />
                        <asp:BoundField DataField="FineAmount" HeaderText="Amount" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="PaidAmount" HeaderText="Paid" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="FineDate" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="DueDate" HeaderText="Due Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="FineStatus" HeaderText="Status" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button ID="btnViewDetails" runat="server" Text="Details" CommandName="ViewDetails" CommandArgument='<%# Container.DataItemIndex %>' CssClass="gridview-button gridview-button-primary" />
                                <asp:Button ID="btnPayFine" runat="server" Text="Pay" CommandName="PayFine" CommandArgument='<%# Container.DataItemIndex %>' CssClass="gridview-button gridview-button-success" />
                                <asp:Button ID="btnWaiveFine" runat="server" Text="Waive" CommandName="WaiveFine" CommandArgument='<%# Container.DataItemIndex %>' CssClass="gridview-button gridview-button-warning" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
                
                <asp:Panel ID="pnlEmptyFines" runat="server" Visible="false" CssClass="empty-state">
                    <i class="fas fa-dollar-sign"></i>
                    <h4>No fines found</h4>
                    <p>Try adjusting your search criteria or filters.</p>
                </asp:Panel>
            </div>
        </div>
        
        <!-- Process Payment Tab -->
        <div id="payment-tab" class="tab-content">
            <div class="form-section">
                <h3><i class="fas fa-user"></i> Member Information</h3>
                <div class="form-row">
                    <div class="form-group">
                        <label for="txtPaymentMemberCode">Member Code</label>
                        <asp:TextBox ID="txtPaymentMemberCode" runat="server" CssClass="form-control" placeholder="Enter member code"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnSearchPaymentMember" runat="server" Text="Search Member" CssClass="btn btn-primary" OnClick="btnSearchPaymentMember_Click" />
                    </div>
                </div>
                
                <asp:Panel ID="pnlPaymentMemberInfo" runat="server" Visible="false">
                    <div class="info-card">
                        <h4>Member Details</h4>
                        <p><span class="label">Name:</span> <asp:Label ID="lblPaymentMemberName" runat="server"></asp:Label></p>
                        <p><span class="label">Email:</span> <asp:Label ID="lblPaymentMemberEmail" runat="server"></asp:Label></p>
                        <p><span class="label">Membership:</span> <asp:Label ID="lblPaymentMembershipType" runat="server"></asp:Label></p>
                    </div>
                </asp:Panel>
            </div>
            
            <asp:Panel ID="pnlPaymentForm" runat="server" Visible="false" CssClass="payment-form">
                <div class="payment-header">
                    <div class="payment-icon">
                        <i class="fas fa-credit-card"></i>
                    </div>
                    <div class="payment-title">Process Payment</div>
                </div>
                
                <div class="payment-summary">
                    <h4>Payment Summary</h4>
                    <asp:Repeater ID="rptPaymentSummary" runat="server">
                        <ItemTemplate>
                            <div class="payment-row">
                                <span><%# Eval("FineType") %> (ID: <%# Eval("FineID") %>)</span>
                                <span><%# Eval("FineAmount", "{0:C}") %></span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <div class="payment-row total">
                        <span>Total Amount Due:</span>
                        <span><asp:Label ID="lblTotalAmountDue" runat="server"></asp:Label></span>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="txtPaymentAmount">Payment Amount</label>
                        <asp:TextBox ID="txtPaymentAmount" runat="server" CssClass="form-control" placeholder="0.00"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="ddlPaymentMethod">Payment Method</label>
                        <asp:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Cash">Cash</asp:ListItem>
                            <asp:ListItem Value="Credit Card">Credit Card</asp:ListItem>
                            <asp:ListItem Value="Debit Card">Debit Card</asp:ListItem>
                            <asp:ListItem Value="Check">Check</asp:ListItem>
                            <asp:ListItem Value="Online">Online</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="txtPaymentNotes">Payment Notes</label>
                    <asp:TextBox ID="txtPaymentNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                </div>
                
                <div class="btn-group">
                    <asp:Button ID="btnProcessPayment" runat="server" Text="Process Payment" CssClass="btn btn-success" OnClick="btnProcessPayment_Click" />
                    <asp:Button ID="btnPrintReceipt" runat="server" Text="Print Receipt" CssClass="btn btn-secondary" OnClick="btnPrintReceipt_Click" />
                    <asp:Button ID="btnClearPayment" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClearPayment_Click" />
                </div>
                
                <asp:Panel ID="pnlReceiptPreview" runat="server" Visible="false" CssClass="receipt-preview">
                    <div class="receipt-header">
                        <h3>LIBRARY PAYMENT RECEIPT</h3>
                        <p>Thank you for your payment!</p>
                    </div>
                    
                    <div class="receipt-line">
                        <span>Receipt No:</span>
                        <span><asp:Label ID="lblReceiptNumber" runat="server"></asp:Label></span>
                    </div>
                    <div class="receipt-line">
                        <span>Date:</span>
                        <span><asp:Label ID="lblReceiptDate" runat="server"></asp:Label></span>
                    </div>
                    <div class="receipt-line">
                        <span>Member:</span>
                        <span><asp:Label ID="lblReceiptMember" runat="server"></asp:Label></span>
                    </div>
                    
                    <div class="receipt-divider"></div>
                    
                    <asp:Repeater ID="rptReceiptDetails" runat="server">
                        <ItemTemplate>
                            <div class="receipt-line">
                                <span><%# Eval("FineType") %> (ID: <%# Eval("FineID") %>)</span>
                                <span><%# Eval("PaidAmount", "{0:C}") %></span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    
                    <div class="receipt-divider"></div>
                    
                    <div class="receipt-line">
                        <span>Payment Method:</span>
                        <span><asp:Label ID="lblReceiptPaymentMethod" runat="server"></asp:Label></span>
                    </div>
                    <div class="receipt-line">
                        <span>Total Paid:</span>
                        <span><asp:Label ID="lblReceiptTotalPaid" runat="server"></asp:Label></span>
                    </div>
                    
                    <div class="receipt-footer">
                        <p>This is a computer-generated receipt and does not require a signature.</p>
                    </div>
                </asp:Panel>
            </asp:Panel>
        </div>
        
        <!-- Payment History Tab -->
        <div id="history-tab" class="tab-content">
            <div class="form-section">
                <h3><i class="fas fa-history"></i> Payment History</h3>
                <div class="search-container">
                    <i class="fas fa-search search-icon"></i>
                    <asp:TextBox ID="txtSearchPaymentHistory" runat="server" CssClass="search-input" placeholder="Search by member name, transaction ID, or receipt number..."></asp:TextBox>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlPaymentMethodFilter">Payment Method</label>
                        <asp:DropDownList ID="ddlPaymentMethodFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPaymentMethodFilter_SelectedIndexChanged">
                            <asp:ListItem Value="All">All Methods</asp:ListItem>
                            <asp:ListItem Value="Cash">Cash</asp:ListItem>
                            <asp:ListItem Value="Credit Card">Credit Card</asp:ListItem>
                            <asp:ListItem Value="Debit Card">Debit Card</asp:ListItem>
                            <asp:ListItem Value="Check">Check</asp:ListItem>
                            <asp:ListItem Value="Online">Online</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="txtPaymentDateFrom">From Date</label>
                        <asp:TextBox ID="txtPaymentDateFrom" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtPaymentDateTo">To Date</label>
                        <asp:TextBox ID="txtPaymentDateTo" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnFilterPaymentHistory" runat="server" Text="Apply Filter" CssClass="btn btn-primary" OnClick="btnFilterPaymentHistory_Click" />
                    </div>
                </div>
                
                <asp:GridView ID="gvPaymentHistory" runat="server" AutoGenerateColumns="False" CssClass="table table-striped" AllowPaging="true" PageSize="10" OnPageIndexChanging="gvPaymentHistory_PageIndexChanging" OnRowCommand="gvPaymentHistory_RowCommand" OnRowDataBound="gvPaymentHistory_RowDataBound" DataKeyNames="TransactionID">
                    <Columns>
                        <asp:BoundField DataField="TransactionID" HeaderText="Transaction ID" />
                        <asp:BoundField DataField="MemberName" HeaderText="Member" />
                        <asp:BoundField DataField="TransactionType" HeaderText="Type" />
                        <asp:BoundField DataField="Amount" HeaderText="Amount" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="PaymentMethod" HeaderText="Method" />
                        <asp:BoundField DataField="TransactionDate" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="PaymentStatus" HeaderText="Status" />
                        <asp:BoundField DataField="ReferenceNumber" HeaderText="Reference" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button ID="btnViewReceipt" runat="server" Text="Receipt" CommandName="ViewReceipt" CommandArgument='<%# Container.DataItemIndex %>' CssClass="gridview-button gridview-button-primary" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
                
                <asp:Panel ID="pnlEmptyPaymentHistory" runat="server" Visible="false" CssClass="empty-state">
                    <i class="fas fa-history"></i>
                    <h4>No payment history found</h4>
                    <p>Try adjusting your search criteria or filters.</p>
                </asp:Panel>
            </div>
        </div>
        
        <!-- Reports Tab -->
        <div id="reports-tab" class="tab-content">
            <div class="form-section">
                <h3><i class="fas fa-chart-bar"></i> Fine Reports</h3>
                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlReportType">Report Type</label>
                        <asp:DropDownList ID="ddlReportType" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Monthly">Monthly Fine Report</asp:ListItem>
                            <asp:ListItem Value="Quarterly">Quarterly Fine Report</asp:ListItem>
                            <asp:ListItem Value="Yearly">Yearly Fine Report</asp:ListItem>
                            <asp:ListItem Value="Custom">Custom Date Range</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="txtReportDateFrom">From Date</label>
                        <asp:TextBox ID="txtReportDateFrom" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtReportDateTo">To Date</label>
                        <asp:TextBox ID="txtReportDateTo" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnGenerateReport" runat="server" Text="Generate Report" CssClass="btn btn-primary" OnClick="btnGenerateReport_Click" />
                    </div>
                </div>
                
                <div class="btn-group">
                    <asp:Button ID="btnExportExcel" runat="server" Text="Export to Excel" CssClass="btn btn-success" OnClick="btnExportExcel_Click" />
                    <asp:Button ID="btnExportPDF" runat="server" Text="Export to PDF" CssClass="btn btn-danger" OnClick="btnExportPDF_Click" />
                    <asp:Button ID="btnPrintReport" runat="server" Text="Print Report" CssClass="btn btn-secondary" OnClick="btnPrintReport_Click" />
                </div>
            </div>
            
            <div class="form-section">
                <h3><i class="fas fa-chart-pie"></i> Fine Statistics</h3>
                <div style="display: flex; justify-content: space-between; margin-bottom: 20px;">
                    <div style="flex: 1; margin-right: 20px;">
                        <div class="chart-container">
                            <h4>Fines by Type</h4>
                            <div class="chart-placeholder">
                                <div>
                                    <p><strong>Late Return:</strong> <span id="lateReturnAmount" runat="server">$0.00</span></p>
                                    <p><strong>Book Lost:</strong> <span id="bookLostAmount" runat="server">$0.00</span></p>
                                    <p><strong>Book Damaged:</strong> <span id="bookDamagedAmount" runat="server">$0.00</span></p>
                                    <p><strong>Other:</strong> <span id="otherAmount" runat="server">$0.00</span></p>
                                </div>
                            </div>
                            <div class="chart-stats">
                                <div class="chart-stat">
                                    <div class="chart-stat-value" id="totalFineTypes" runat="server">0</div>
                                    <div class="chart-stat-label">Total Fine Types</div>
                                </div>
                                <div class="chart-stat">
                                    <div class="chart-stat-value" id="mostCommonType" runat="server">-</div>
                                    <div class="chart-stat-label">Most Common</div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div style="flex: 1;">
                        <div class="chart-container">
                            <h4>Fines by Month</h4>
                            <div class="chart-placeholder">
                                <div>
                                    <p><strong>This Month:</strong> <span id="thisMonthAmount" runat="server">$0.00</span></p>
                                    <p><strong>Last Month:</strong> <span id="lastMonthAmount" runat="server">$0.00</span></p>
                                    <p><strong>3 Months Ago:</strong> <span id="threeMonthsAmount" runat="server">$0.00</span></p>
                                    <p><strong>6 Months Ago:</strong> <span id="sixMonthsAmount" runat="server">$0.00</span></p>
                                </div>
                            </div>
                            <div class="chart-stats">
                                <div class="chart-stat">
                                    <div class="chart-stat-value" id="averageMonthly" runat="server">$0.00</div>
                                    <div class="chart-stat-label">Monthly Average</div>
                                </div>
                                <div class="chart-stat">
                                    <div class="chart-stat-value" id="trendIndicator" runat="server">-</div>
                                    <div class="chart-stat-label">6-Month Trend</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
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
            event.target.closest('.tab-button').classList.add('active');
        }

        // Payment method selection
        document.addEventListener('DOMContentLoaded', function () {
            const paymentMethods = document.querySelectorAll('.payment-method');
            paymentMethods.forEach(method => {
                method.addEventListener('click', function () {
                    paymentMethods.forEach(m => m.classList.remove('selected'));
                    this.classList.add('selected');
                });
            });
        });
    </script>
</asp:Content>