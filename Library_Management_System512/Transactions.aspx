<%@ Page Title="Transactions Management" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Transactions.aspx.cs" Inherits="Library_Management_System512.Transactions" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        :root {
            --primary: #007bff;
            --primary-dark: #0056b3;
            --success: #28a745;
            --danger: #dc3545;
            --warning: #ffc107;
            --secondary: #6c757d;
            --light: #f8f9fa;
            --dark: #343a40;
            --border: #dee2e6;
            --shadow: 0 4px 8px rgba(0, 0, 0, 0.05);
            --shadow-lg: 0 8px 16px rgba(0, 0, 0, 0.1);
            --surface: #fff;
            --text-primary: #343a40;
            --text-secondary: #6c757d;
            --font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            font-family: var(--font-family);
            background-color: #f4f7f6;
            color: var(--text-primary);
        }

        .transaction-card {
            background: var(--surface);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 20px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        
        .transaction-card:hover {
            box-shadow: var(--shadow-lg);
            transform: translateY(-2px);
        }
        
        .transaction-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 5px;
            height: 100%;
            background: var(--primary);
        }
        
        .transaction-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }
        
        .transaction-title {
            font-size: 20px;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 5px;
            line-height: 1.3;
        }
        
        .transaction-ref {
            font-size: 14px;
            color: var(--text-secondary);
            font-family: monospace;
        }
        
        .transaction-details {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 15px;
        }
        
        .transaction-detail {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 14px;
            color: var(--text-secondary);
        }
        
        .transaction-detail i {
            color: var(--primary);
            width: 16px;
        }
        
        .transaction-description {
            color: var(--text-secondary);
            font-size: 14px;
            line-height: 1.5;
            margin-bottom: 15px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        
        .transaction-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid var(--border);
        }
        
        .transaction-status {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
        }
        
        .status-completed { background-color: #d1fae5; color: #065f46; }
        .status-pending { background-color: #fff3cd; color: #856404; }
        .status-failed { background-color: #fee2e2; color: #b91c1c; }
        .status-refunded { background-color: #e2e3e5; color: #383d41; }
        
        .transaction-actions {
            display: flex;
            gap: 10px;
        }
        
        .btn-small {
            padding: 6px 12px;
            font-size: 12px;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 5px;
            text-decoration: none;
        }
        
        .btn-view {
            background-color: var(--primary);
            color: white;
        }
        
        .btn-view:hover {
            background-color: var(--primary-dark);
            color: white;
            text-decoration: none;
        }
        
        .btn-edit {
            background-color: #f3f4f6;
            color: #374151;
        }
        
        .btn-edit:hover {
            background-color: #e5e7eb;
            color: #374151;
            text-decoration: none;
        }
        
        .btn-delete {
            background-color: #fee2e2;
            color: #b91c1c;
        }
        
        .btn-delete:hover {
            background-color: #fecaca;
            color: #b91c1c;
            text-decoration: none;
        }
        
        .filter-section {
            background: var(--surface);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 20px;
            margin-bottom: 24px;
        }
        
        .filter-row {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
            flex-wrap: wrap;
        }
        
        .filter-group {
            flex: 1;
            min-width: 200px;
        }
        
        .filter-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: 500;
            font-size: 14px;
            color: var(--text-primary);
        }
        
        .filter-control {
            width: 100%;
            padding: 10px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 14px;
        }
        
        .form-section {
            background: var(--surface);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 20px;
            margin-bottom: 24px;
        }
        
        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
            flex-wrap: wrap;
        }
        
        .form-group {
            flex: 1;
            min-width: 200px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: 500;
            font-size: 14px;
            color: var(--text-primary);
        }
        
        .form-control {
            width: 100%;
            padding: 10px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 14px;
        }
        
        .btn-primary {
            background-color: var(--primary);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-primary:hover {
            background-color: var(--primary-dark);
        }
        
        .btn-secondary {
            background-color: #f3f4f6;
            color: #374151;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-secondary:hover {
            background-color: #e5e7eb;
        }
        
        .tabs {
            display: flex;
            margin-bottom: 20px;
            border-bottom: 1px solid var(--border);
        }
        
        .tab {
            padding: 10px 20px;
            cursor: pointer;
            border-bottom: 2px solid transparent;
            font-weight: 500;
            color: var(--text-secondary);
            transition: all 0.2s ease;
        }
        
        .tab.active {
            color: var(--primary);
            border-bottom-color: var(--primary);
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        .empty-state {
            text-align: center;
            padding: 40px;
            color: var(--text-secondary);
        }
        
        .empty-state i {
            font-size: 48px;
            margin-bottom: 16px;
            color: var(--border);
        }
        
        .empty-state h3 {
            margin-bottom: 8px;
            color: var(--text-primary);
        }
        
        .amount-badge {
            background-color: #f3f4f6;
            color: #374151;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .amount-badge.positive {
            background-color: #d1fae5;
            color: #065f46;
        }
        
        .amount-badge.negative {
            background-color: #fee2e2;
            color: #b91c1c;
        }
        
        .search-box {
            position: relative;
            margin-bottom: 20px;
        }
        
        .search-box input {
            width: 100%;
            padding: 10px 40px 10px 15px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 14px;
        }
        
        .search-box i {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-secondary);
        }
        
        .hidden {
            display: none;
        }
        
        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 6px;
            display: none;
        }
        
        .alert-success {
            background-color: #d1fae5;
            color: #065f46;
            border: 1px solid #a7f3d0;
        }
        
        .alert-danger {
            background-color: #fee2e2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }
        
        .stats-card {
            background: var(--surface);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 20px;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .stats-number {
            font-size: 32px;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 5px;
        }
        
        .stats-label {
            font-size: 14px;
            color: var(--text-secondary);
        }
        
        .text-danger {
            color: var(--danger);
            font-size: 12px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Transactions Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <asp:HiddenField ID="hfEditMode" runat="server" Value="false" />
    <asp:HiddenField ID="hfTransactionId" runat="server" Value="0" />
    
    <div class="tabs">
        <div class="tab active" data-tab="list">Transactions List</div>
        <div class="tab" data-tab="add">Add New Transaction</div>
        <div class="tab" data-tab="stats">Statistics</div>
    </div>
    
    <!-- Transactions List Tab -->
    <div id="list-tab" class="tab-content active">
        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by reference number, description..."></asp:TextBox>
            <i class="fas fa-search"></i>
        </div>
        
        <div class="filter-section">
            <h3 style="margin-bottom: 15px;">Filter Transactions</h3>
            <div class="filter-row">
                <div class="filter-group">
                    <label for="ddlTransactionTypeFilter">Transaction Type</label>
                    <asp:DropDownList ID="ddlTransactionTypeFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Types</asp:ListItem>
                        <asp:ListItem Value="Fine Payment">Fine Payment</asp:ListItem>
                        <asp:ListItem Value="Membership Fee">Membership Fee</asp:ListItem>
                        <asp:ListItem Value="Book Purchase">Book Purchase</asp:ListItem>
                        <asp:ListItem Value="Other">Other</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlPaymentStatusFilter">Payment Status</label>
                    <asp:DropDownList ID="ddlPaymentStatusFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Statuses</asp:ListItem>
                        <asp:ListItem Value="Completed">Completed</asp:ListItem>
                        <asp:ListItem Value="Pending">Pending</asp:ListItem>
                        <asp:ListItem Value="Failed">Failed</asp:ListItem>
                        <asp:ListItem Value="Refunded">Refunded</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlPaymentMethodFilter">Payment Method</label>
                    <asp:DropDownList ID="ddlPaymentMethodFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Methods</asp:ListItem>
                        <asp:ListItem Value="Cash">Cash</asp:ListItem>
                        <asp:ListItem Value="Credit Card">Credit Card</asp:ListItem>
                        <asp:ListItem Value="Debit Card">Debit Card</asp:ListItem>
                        <asp:ListItem Value="Online">Online</asp:ListItem>
                        <asp:ListItem Value="Check">Check</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="filter-row">
                <div class="filter-group">
                    <label for="txtDateFromFilter">From Date</label>
                    <asp:TextBox ID="txtDateFromFilter" runat="server" CssClass="filter-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="filter-group">
                    <label for="txtDateToFilter">To Date</label>
                    <asp:TextBox ID="txtDateToFilter" runat="server" CssClass="filter-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="filter-group" style="display: flex; align-items: flex-end;">
                    <asp:Button ID="btnFilter" runat="server" CausesValidation="false" Text="Apply Filters" CssClass="btn-primary" OnClick="btnFilter_Click" />
                </div>
                <div class="filter-group" style="display: flex; align-items: flex-end;">
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-secondary" OnClick="btnReset_Click" />
                </div>
            </div>
        </div>
        
        <div class="transactions-section">
            <asp:Panel ID="pnlAlert" runat="server" CssClass="alert" Visible="false">
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </asp:Panel>
            
            <asp:Repeater ID="rptTransactions" runat="server" OnItemCommand="rptTransactions_ItemCommand">
                <ItemTemplate>
                    <div class="transaction-card">
                        <div class="transaction-header">
                            <div>
                                <div class="transaction-title">
                                    <asp:LinkButton ID="btnViewTransaction" runat="server" CommandName="View" CommandArgument='<%# Eval("TransactionID") %>' CssClass="btn-link">
                                        <%# Eval("TransactionType") %>
                                    </asp:LinkButton>
                                </div>
                                <div class="transaction-ref">Ref: <%# Eval("ReferenceNumber") %></div>
                            </div>
                            <div class="transaction-status status-<%# Eval("PaymentStatus").ToString().ToLower() %>">
                                <%# Eval("PaymentStatus") %>
                            </div>
                        </div>
                        
                        <div class="transaction-details">
                            <div class="transaction-detail">
                                <i class="fas fa-user"></i>
                                <span><%# Eval("MemberName") %></span>
                            </div>
                            <div class="transaction-detail">
                                <i class="fas fa-calendar"></i>
                                <span><%# Convert.ToDateTime(Eval("TransactionDate")).ToString("yyyy-MM-dd") %></span>
                            </div>
                            <div class="transaction-detail">
                                <i class="fas fa-money-bill-wave"></i>
                                <span><%# Eval("PaymentMethod") %></span>
                            </div>
                            <div class="transaction-detail">
                                <i class="fas fa-user-tie"></i>
                                <span><%# Eval("ProcessedByName") %></span>
                            </div>
                        </div>
                        
                        <div class="transaction-description">
                            <%# Eval("Description") %>
                        </div>
                        
                        <div class="transaction-footer">
                            <div>
                                <div class="amount-badge positive">
                                    Amount: <%# string.Format("{0:C}", Eval("Amount")) %>
                                </div>
                            </div>
                            <div class="transaction-actions">
                                <asp:LinkButton ID="btnView" runat="server" CommandName="View" CausesValidation="false" CommandArgument='<%# Eval("TransactionID") %>' CssClass="btn-small btn-view">
                                    <i class="fas fa-eye"></i> View
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CausesValidation="false" CommandArgument='<%# Eval("TransactionID") %>' CssClass="btn-small btn-edit">
                                    <i class="fas fa-edit"></i> Edit
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CausesValidation="false" CommandName="Delete" CommandArgument='<%# Eval("TransactionID") %>' CssClass="btn-small btn-delete" OnClientClick="return confirm('Are you sure you want to delete this transaction?');">
                                    <i class="fas fa-trash"></i> Delete
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
            <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty-state" Visible="false">
                <i class="fas fa-receipt"></i>
                <h3>No transactions found</h3>
                <p>Try adjusting your filters or add a new transaction.</p>
            </asp:Panel>
        </div>
    </div>
    
    <!-- Add New Transaction Tab -->
    <div id="add-tab" class="tab-content">
        <div class="form-section">
            <h3 style="margin-bottom: 15px;" id="formTitle" runat="server">Transaction Information</h3>
            <div class="form-row">
                <div class="form-group">
                    <label for="ddlMember">Member</label>
                    <asp:DropDownList ID="ddlMember" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">-- Select Member --</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvMember" runat="server" ControlToValidate="ddlMember" 
                        InitialValue="" ErrorMessage="Member is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="ddlProcessedBy">Processed By</label>
                    <asp:DropDownList ID="ddlProcessedBy" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">-- Select User --</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvProcessedBy" runat="server" ControlToValidate="ddlProcessedBy" 
                        InitialValue="" ErrorMessage="Processed by is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="ddlTransactionType">Transaction Type</label>
                    <asp:DropDownList ID="ddlTransactionType" runat="server" CssClass="form-control">
                        <asp:ListItem Value="Fine Payment">Fine Payment</asp:ListItem>
                        <asp:ListItem Value="Membership Fee">Membership Fee</asp:ListItem>
                        <asp:ListItem Value="Book Purchase">Book Purchase</asp:ListItem>
                        <asp:ListItem Value="Other">Other</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label for="txtAmount">Amount</label>
                    <asp:TextBox ID="txtAmount" runat="server" CssClass="form-control" TextMode="Number" step="0.01"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvAmount" runat="server" ControlToValidate="txtAmount" 
                        ErrorMessage="Amount is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="rvAmount" runat="server" ControlToValidate="txtAmount" 
                        MinimumValue="0.01" MaximumValue="999999.99" Type="Double" 
                        ErrorMessage="Amount must be greater than 0" CssClass="text-danger" Display="Dynamic"></asp:RangeValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="ddlPaymentMethod">Payment Method</label>
                    <asp:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="form-control">
                        <asp:ListItem Value="Cash">Cash</asp:ListItem>
                        <asp:ListItem Value="Credit Card">Credit Card</asp:ListItem>
                        <asp:ListItem Value="Debit Card">Debit Card</asp:ListItem>
                        <asp:ListItem Value="Online">Online</asp:ListItem>
                        <asp:ListItem Value="Check">Check</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label for="ddlPaymentStatus">Payment Status</label>
                    <asp:DropDownList ID="ddlPaymentStatus" runat="server" CssClass="form-control">
                        <asp:ListItem Value="Completed">Completed</asp:ListItem>
                        <asp:ListItem Value="Pending">Pending</asp:ListItem>
                        <asp:ListItem Value="Failed">Failed</asp:ListItem>
                        <asp:ListItem Value="Refunded">Refunded</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtReferenceNumber">Reference Number</label>
                    <asp:TextBox ID="txtReferenceNumber" runat="server" CssClass="form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvReferenceNumber" runat="server" ControlToValidate="txtReferenceNumber" 
                        ErrorMessage="Reference number is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="txtTransactionDate">Transaction Date</label>
                    <asp:TextBox ID="txtTransactionDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvTransactionDate" runat="server" ControlToValidate="txtTransactionDate" 
                        ErrorMessage="Transaction date is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group" style="flex: 2;">
                    <label for="txtDescription">Description</label>
                    <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                </div>
            </div>
            
            <div class="form-row">
                <asp:Button ID="btnSave" runat="server" Text="Save Transaction" CssClass="btn-primary" OnClick="btnSave_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-secondary" CausesValidation="false" OnClick="btnCancel_Click" />
            </div>
        </div>
    </div>
    
    <!-- Statistics Tab -->
    <div id="stats-tab" class="tab-content">
        <div class="filter-row">
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblTotalTransactions" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Total Transactions</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblTotalAmount" runat="server">$0</asp:Label>
                </div>
                <div class="stats-label">Total Amount</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblCompletedTransactions" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Completed</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblPendingTransactions" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Pending</div>
            </div>
        </div>
        
        <div class="form-section">
            <h3 style="margin-bottom: 15px;">Transactions by Type</h3>
            <asp:Repeater ID="rptTransactionStats" runat="server">
                <ItemTemplate>
                    <div class="transaction-card">
                        <div class="transaction-header">
                            <div class="transaction-title"><%# Eval("TransactionType") %></div>
                            <div class="transaction-status status-completed"><%# Eval("TransactionCount") %> Transactions</div>
                        </div>
                        <div class="transaction-details">
                            <div class="transaction-detail">
                                <i class="fas fa-money-bill-wave"></i>
                                <span>Total Amount: <%# string.Format("{0:C}", Eval("TotalAmount")) %></span>
                            </div>
                            <div class="transaction-detail">
                                <i class="fas fa-percentage"></i>
                                <span><%# Eval("Percentage") %>% of Total</span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
    
    <!-- Hidden button for search postback -->
    <asp:Button ID="btnSearch" runat="server" CssClass="hidden" OnClick="btnFilter_Click" />
    
    <script>
        // Global function for tab switching
        function switchToTab(tabName) {
            // Hide all tabs
            const tabContents = document.querySelectorAll('.tab-content');
            tabContents.forEach(function(content) {
                content.style.display = 'none';
                content.classList.remove('active');
            });
            
            // Remove active class from all tab buttons
            const tabs = document.querySelectorAll('.tab');
            tabs.forEach(function(tab) {
                tab.classList.remove('active');
            });

            // Show selected tab
            const selectedContent = document.getElementById(tabName + '-tab');
            const selectedTab = document.querySelector('[data-tab="' + tabName + '"]');
            
            if (selectedContent && selectedTab) {
                selectedContent.style.display = 'block';
                selectedContent.classList.add('active');
                selectedTab.classList.add('active');
            }
        }

        // Function to show success message and switch tab
        function showSuccessMessageAndSwitchToTab(tabName) {
            // First show the success message
            var alertPanel = document.querySelector('.alert.alert-success');
            if (alertPanel) {
                alertPanel.style.display = 'block';
                alertPanel.style.opacity = '1';
            }
            
            // Then switch to the specified tab
            setTimeout(function() {
                switchToTab(tabName);
            }, 100);
        }

        // Function to apply filters and refresh list
        function applyFilters() {
            __doPostBack('<%= btnFilter.UniqueID %>', '');
        }

        document.addEventListener('DOMContentLoaded', function() {
            // Tab switching functionality
            const tabs = document.querySelectorAll('.tab');
            tabs.forEach(tab => {
                tab.addEventListener('click', function() {
                    const tabId = this.getAttribute('data-tab');
                    switchToTab(tabId);
                });
            });
            
            // Search functionality
            const searchBox = document.getElementById('<%= txtSearch.ClientID %>');
            if (searchBox) {
                searchBox.addEventListener('keyup', function (event) {
                    if (event.key === 'Enter') {
                        applyFilters();
                    }
                });
            }
            
            // Check if we're in edit mode and switch to add tab
            const editMode = document.getElementById('<%= hfEditMode.ClientID %>');
            if (editMode && editMode.value === 'true') {
                switchToTab('add');
                document.getElementById('formTitle').textContent = 'Edit Transaction';
                document.getElementById('<%= btnSave.ClientID %>').textContent = 'Update Transaction';
            }

            // Set today's date as default for transaction date
            const transactionDate = document.getElementById('<%= txtTransactionDate.ClientID %>');
            if (transactionDate && !transactionDate.value) {
                const today = new Date().toISOString().split('T')[0];
                transactionDate.value = today;
            }

            // Auto-hide alerts after 5 seconds
            const alertPanel = document.querySelector('.alert');
            if (alertPanel) {
                setTimeout(function () {
                    alertPanel.style.display = 'none';
                }, 5000);
            }
        });
    </script>
</asp:Content>