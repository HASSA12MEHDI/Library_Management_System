<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Reservations.aspx.cs" Inherits="Library_Management_System512.Reservations" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .reservation-card {
            background: var(--surface);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 20px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        
        .reservation-card:hover {
            box-shadow: var(--shadow-lg);
            transform: translateY(-2px);
        }
        
        .reservation-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 5px;
            height: 100%;
            background: var(--primary);
        }
        
        .reservation-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }
        
        .reservation-title {
            font-size: 20px;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 5px;
            line-height: 1.3;
        }
        
        .reservation-id {
            font-size: 14px;
            color: var(--text-secondary);
            font-family: monospace;
        }
        
        .reservation-details {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 15px;
        }
        
        .reservation-detail {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 14px;
            color: var(--text-secondary);
        }
        
        .reservation-detail i {
            color: var(--primary);
            width: 16px;
        }
        
        .reservation-description {
            color: var(--text-secondary);
            font-size: 14px;
            line-height: 1.5;
            margin-bottom: 15px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        
        .reservation-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid var(--border);
        }
        
        .reservation-status {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
        }
        
        .status-active { background-color: #d1fae5; color: #065f46; }
        .status-expired { background-color: #fee2e2; color: #b91c1c; }
        .status-cancelled { background-color: #f3f4f6; color: #374151; }
        .status-fulfilled { background-color: #dbeafe; color: #1e40af; }
        
        .reservation-actions {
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
        
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
        }
        
        .modal-content {
            background-color: var(--surface);
            margin: 5% auto;
            padding: 20px;
            border-radius: 12px;
            width: 80%;
            max-width: 800px;
            max-height: 80vh;
            overflow-y: auto;
        }
        
        .close {
            color: var(--text-secondary);
            float: right;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
        }
        
        .close:hover {
            color: var(--text-primary);
        }
        
        .reservation-details-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .reservation-detail-item {
            margin-bottom: 10px;
        }
        
        .reservation-detail-label {
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 5px;
        }
        
        .reservation-detail-value {
            color: var(--text-secondary);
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
        
        .priority-badge {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .priority-high {
            background-color: #fee2e2;
            color: #b91c1c;
        }
        
        .priority-medium {
            background-color: #fef3c7;
            color: #92400e;
        }
        
        .priority-low {
            background-color: #dbeafe;
            color: #1e40af;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Reservations Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <asp:HiddenField ID="hfEditMode" runat="server" Value="false" />
    <asp:HiddenField ID="hfReservationId" runat="server" Value="0" />
    
    <div class="tabs">
        <div class="tab active" data-tab="list">Reservations List</div>
        <div class="tab" data-tab="add">Add New Reservation</div>
        <div class="tab" data-tab="stats">Statistics</div>
    </div>
    
    <!-- Reservations List Tab -->
    <div id="list-tab" class="tab-content active">
        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by member, book, or reservation ID..."></asp:TextBox>
            <i class="fas fa-search"></i>
        </div>
        
        <div class="filter-section">
            <h3 style="margin-bottom: 15px;">Filter Reservations</h3>
            <div class="filter-row">
                <div class="filter-group">
                    <label for="ddlMemberFilter">Member</label>
                    <asp:DropDownList ID="ddlMemberFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="0">All Members</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlBookFilter">Book</label>
                    <asp:DropDownList ID="ddlBookFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="0">All Books</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlStatusFilter">Status</label>
                    <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Statuses</asp:ListItem>
                        <asp:ListItem Value="Active">Active</asp:ListItem>
                        <asp:ListItem Value="Expired">Expired</asp:ListItem>
                        <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                        <asp:ListItem Value="Fulfilled">Fulfilled</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="filter-row">
                <div class="filter-group">
                    <label for="txtDateFrom">Reservation Date (From)</label>
                    <asp:TextBox ID="txtDateFrom" runat="server" CssClass="filter-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="filter-group">
                    <label for="txtDateTo">Reservation Date (To)</label>
                    <asp:TextBox ID="txtDateTo" runat="server" CssClass="filter-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="filter-group">
                    <label for="ddlPriorityFilter">Priority</label>
                    <asp:DropDownList ID="ddlPriorityFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Priorities</asp:ListItem>
                        <asp:ListItem Value="1">Low</asp:ListItem>
                        <asp:ListItem Value="2">Medium</asp:ListItem>
                        <asp:ListItem Value="3">High</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group" style="display: flex; align-items: flex-end;">
                    <asp:Button ID="btnFilter" runat="server" Text="Apply Filters" CssClass="btn-primary" OnClick="btnFilter_Click" />
                </div>
                <div class="filter-group" style="display: flex; align-items: flex-end;">
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-secondary" OnClick="btnReset_Click" />
                </div>
            </div>
        </div>
        
        <div class="reservations-section">
            <asp:Panel ID="pnlAlert" runat="server" CssClass="alert" Visible="false">
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </asp:Panel>
            
            <asp:Repeater ID="rptReservations" runat="server" OnItemCommand="rptReservations_ItemCommand">
                <ItemTemplate>
                    <div class="reservation-card">
                        <div class="reservation-header">
                            <div>
                                <div class="reservation-title">
                                    <asp:LinkButton ID="btnViewReservation" runat="server" CommandName="View" CommandArgument='<%# Eval("ReservationID") %>' CssClass="btn-link">
                                        Reservation #<%# Eval("ReservationID") %>
                                    </asp:LinkButton>
                                </div>
                                <div class="reservation-id">Member: <%# GetMemberName(Eval("MemberID")) %> | Book: <%# GetBookTitle(Eval("BookID")) %></div>
                            </div>
                            <div class="reservation-status status-<%# Eval("ReservationStatus").ToString().ToLower() %>">
                                <%# Eval("ReservationStatus") %>
                            </div>
                        </div>
                        
                        <div class="reservation-details">
                            <div class="reservation-detail">
                                <i class="fas fa-calendar"></i>
                                <span>Reserved: <%# Convert.ToDateTime(Eval("ReservationDate")).ToString("MMM dd, yyyy") %></span>
                            </div>
                            <div class="reservation-detail">
                                <i class="fas fa-clock"></i>
                                <span>Expires: <%# Convert.ToDateTime(Eval("ExpiryDate")).ToString("MMM dd, yyyy") %></span>
                            </div>
                            <div class="reservation-detail">
                                <i class="fas fa-exclamation-triangle"></i>
                                <span>Priority: <%# GetPriorityText(Eval("Priority")) %></span>
                            </div>
                            <%# !string.IsNullOrEmpty(Eval("NotifiedDate").ToString()) ? 
                                $"<div class='reservation-detail'><i class='fas fa-bell'></i><span>Notified: " + 
                                Convert.ToDateTime(Eval("NotifiedDate")).ToString("MMM dd, yyyy") + "</span></div>" : "" %>
                        </div>
                        
                        <div class="reservation-description">
                            <%# Eval("Notes") %>
                        </div>
                        
                        <div class="reservation-footer">
                            <div>
                                <div class="reservation-detail">
                                    <i class="fas fa-hourglass-half"></i>
                                    <span>Days until expiry: <%# GetDaysUntilExpiry(Eval("ExpiryDate")) %></span>
                                </div>
                            </div>
                            <div class="reservation-actions">
                                <asp:LinkButton ID="btnView" runat="server" CommandName="View" CausesValidation="false" CommandArgument='<%# Eval("ReservationID") %>' CssClass="btn-small btn-view">
                                    <i class="fas fa-eye"></i> View
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CausesValidation="false" CommandArgument='<%# Eval("ReservationID") %>' CssClass="btn-small btn-edit">
                                    <i class="fas fa-edit"></i> Edit
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CausesValidation="false" CommandName="Delete" CommandArgument='<%# Eval("ReservationID") %>' CssClass="btn-small btn-delete" OnClientClick="return confirm('Are you sure you want to delete this reservation?');">
                                    <i class="fas fa-trash"></i> Delete
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
            <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty-state" Visible="false">
                <i class="fas fa-bookmark"></i>
                <h3>No reservations found</h3>
                <p>Try adjusting your filters or add a new reservation.</p>
            </asp:Panel>
        </div>
    </div>
    
    <!-- Add New Reservation Tab -->
    <div id="add-tab" class="tab-content">
        <div class="form-section">
            <h3 style="margin-bottom: 15px;">Reservation Information</h3>
            <div class="form-row">
                <div class="form-group">
                    <label for="ddlMember">Member</label>
                    <asp:DropDownList ID="ddlMember" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvMember" runat="server" ControlToValidate="ddlMember" 
                        InitialValue="0" ErrorMessage="Member is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="ddlBook">Book</label>
                    <asp:DropDownList ID="ddlBook" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvBook" runat="server" ControlToValidate="ddlBook" 
                        InitialValue="0" ErrorMessage="Book is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtReservationDate">Reservation Date</label>
                    <asp:TextBox ID="txtReservationDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvReservationDate" runat="server" ControlToValidate="txtReservationDate" 
                        ErrorMessage="Reservation date is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="txtExpiryDate">Expiry Date</label>
                    <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvExpiryDate" runat="server" ControlToValidate="txtExpiryDate" 
                        ErrorMessage="Expiry date is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="ddlStatus">Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                        <asp:ListItem Value="Active">Active</asp:ListItem>
                        <asp:ListItem Value="Expired">Expired</asp:ListItem>
                        <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                        <asp:ListItem Value="Fulfilled">Fulfilled</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label for="ddlPriority">Priority</label>
                    <asp:DropDownList ID="ddlPriority" runat="server" CssClass="form-control">
                        <asp:ListItem Value="1">Low</asp:ListItem>
                        <asp:ListItem Value="2">Medium</asp:ListItem>
                        <asp:ListItem Value="3">High</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtNotifiedDate">Notified Date</label>
                    <asp:TextBox ID="txtNotifiedDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group" style="flex: 2;">
                    <label for="txtNotes">Notes</label>
                    <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5"></asp:TextBox>
                </div>
            </div>
            
            <div class="form-row">
                <asp:Button ID="btnSave" runat="server" Text="Save Reservation" CssClass="btn-primary" OnClick="btnSave_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-secondary" CausesValidation="false" OnClick="btnCancel_Click" />
            </div>
        </div>
    </div>
    
    <!-- Statistics Tab -->
    <div id="stats-tab" class="tab-content">
        <div class="filter-row">
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblTotalReservations" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Total Reservations</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblActiveReservations" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Active Reservations</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblExpiredReservations" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Expired Reservations</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblFulfilledReservations" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Fulfilled Reservations</div>
            </div>
        </div>
        
        <div class="form-section">
            <h3 style="margin-bottom: 15px;">Reservations by Status</h3>
            <asp:Repeater ID="rptStatusStats" runat="server">
                <ItemTemplate>
                    <div class="reservation-card">
                        <div class="reservation-header">
                            <div class="reservation-title"><%# Eval("ReservationStatus") %></div>
                            <div class="reservation-status status-<%# Eval("ReservationStatus").ToString().ToLower() %>"><%# Eval("Count") %> Reservations</div>
                        </div>
                        <div class="reservation-details">
                            <div class="reservation-detail">
                                <i class="fas fa-percentage"></i>
                                <span><%# Math.Round(Convert.ToDouble(Eval("Percentage")) * 100, 1) %>% of Total</span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        
        <div class="form-section">
            <h3 style="margin-bottom: 15px;">Top Reserved Books</h3>
            <asp:Repeater ID="rptTopBooks" runat="server">
                <ItemTemplate>
                    <div class="reservation-card">
                        <div class="reservation-header">
                            <div class="reservation-title"><%# Eval("BookTitle") %></div>
                            <div class="reservation-status status-active"><%# Eval("ReservationCount") %> Reservations</div>
                        </div>
                        <div class="reservation-details">
                            <div class="reservation-detail">
                                <i class="fas fa-book"></i>
                                <span>ISBN: <%# Eval("ISBN") %></span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
    
    <!-- Reservation Details Modal -->
    <div id="reservationModal" class="modal">
        <div class="modal-content">
            <span class="close">&times;</span>
            <h3 id="modalTitle">Reservation Details</h3>
            <div id="modalBody">
                <!-- Content will be populated dynamically -->
            </div>
        </div>
    </div>
    
    <!-- Hidden button for search postback -->
    <asp:Button ID="btnSearch" runat="server" CssClass="hidden" OnClick="btnFilter_Click" />
    
    <script>
        // Tab switching functionality
        document.addEventListener('DOMContentLoaded', function() {
            const tabs = document.querySelectorAll('.tab');
            const tabContents = document.querySelectorAll('.tab-content');
            
            tabs.forEach(tab => {
                tab.addEventListener('click', function() {
                    const tabId = this.getAttribute('data-tab');
                    
                    // Remove active class from all tabs and contents
                    tabs.forEach(t => t.classList.remove('active'));
                    tabContents.forEach(tc => tc.classList.remove('active'));
                    
                    // Add active class to clicked tab and corresponding content
                    this.classList.add('active');
                    document.getElementById(tabId + '-tab').classList.add('active');
                });
            });
            
            // Modal functionality
            const modal = document.getElementById('reservationModal');
            const closeBtn = document.querySelector('.close');
            
            closeBtn.addEventListener('click', function() {
                modal.style.display = 'none';
            });
            
            window.addEventListener('click', function(event) {
                if (event.target === modal) {
                    modal.style.display = 'none';
                }
            });
            
            // Search functionality - fixed version
            const searchBox = document.getElementById('<%= txtSearch.ClientID %>');
            if (searchBox) {
                searchBox.addEventListener('keyup', function (event) {
                    if (event.key === 'Enter') {
                        __doPostBack('<%= btnSearch.UniqueID %>', '');
                    }
                });
            }
            
            // Check if we're in edit mode and switch to add tab
            const editMode = document.getElementById('<%= hfEditMode.ClientID %>');
            if (editMode && editMode.value === 'true') {
                document.querySelector('.tab[data-tab="add"]').click();
                document.querySelector('.form-section h3').textContent = 'Edit Reservation';
                document.getElementById('<%= btnSave.ClientID %>').textContent = 'Update Reservation';
            }
        });

        // Function to open modal with reservation details
        function openReservationModal(title, content) {
            document.getElementById('modalTitle').textContent = title;
            document.getElementById('modalBody').innerHTML = content;
            document.getElementById('reservationModal').style.display = 'block';
        }
    </script>
</asp:Content>