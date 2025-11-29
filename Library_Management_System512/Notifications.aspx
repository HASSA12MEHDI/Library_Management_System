<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="Library_Management_System512.Notifications" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .notification-card {
            background: var(--surface);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 20px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }

            .notification-card:hover {
                box-shadow: var(--shadow-lg);
                transform: translateY(-2px);
            }

        .notification-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .notification-type {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
        }

        .type-reminder {
            background-color: #dbeafe;
            color: #1e40af;
        }

        .type-due {
            background-color: #fee2e2;
            color: #b91c1c;
        }

        .type-system {
            background-color: #f3f4f6;
            color: #374151;
        }

        .type-promotion {
            background-color: #d1fae5;
            color: #065f46;
        }

        .priority-high {
            color: #ef4444;
        }

        .priority-medium {
            color: #f59e0b;
        }

        .priority-normal {
            color: #64748b;
        }

        .priority-low {
            color: #10b981;
        }

        .notification-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 10px;
            color: var(--text-primary);
        }

        .notification-message {
            color: var(--text-secondary);
            margin-bottom: 15px;
            line-height: 1.5;
        }

        .notification-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 12px;
            color: var(--text-secondary);
        }

        .notification-actions {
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
        }

        .btn-view {
            background-color: var(--primary);
            color: white;
        }

            .btn-view:hover {
                background-color: var(--primary-dark);
            }

        .btn-edit {
            background-color: #f3f4f6;
            color: #374151;
        }

            .btn-edit:hover {
                background-color: #e5e7eb;
            }

        .btn-delete {
            background-color: #fee2e2;
            color: #b91c1c;
        }

            .btn-delete:hover {
                background-color: #fecaca;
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
        }

            .btn-secondary:hover {
                background-color: #e5e7eb;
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

        .detail-row {
            margin-bottom: 10px;
        }

        .detail-message {
            background-color: #f9fafb;
            padding: 15px;
            border-radius: 6px;
            margin-top: 10px;
        }

        .notification-preview {
            background-color: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 6px;
            padding: 15px;
            margin-top: 15px;
            margin-bottom: 20px;
        }

        .preview-header {
            font-weight: 600;
            margin-bottom: 10px;
            color: var(--text-primary);
        }

        .preview-title {
            font-size: 16px;
            margin-bottom: 5px;
            color: var(--text-primary);
        }

        .preview-message {
            color: var(--text-secondary);
            line-height: 1.5;
            margin-bottom: 10px;
        }

        /* Delete Confirmation Dialog Styles */
        .confirm-dialog {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            z-index: 1001;
            justify-content: center;
            align-items: center;
        }

        .confirm-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            padding: 24px;
            max-width: 400px;
            width: 90%;
            text-align: center;
            animation: slideIn 0.3s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .confirm-icon {
            width: 60px;
            height: 60px;
            background-color: #fee2e2;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
        }

            .confirm-icon i {
                color: #b91c1c;
                font-size: 24px;
            }

        .confirm-title {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #111827;
        }

        .confirm-message {
            color: #6b7280;
            margin-bottom: 24px;
            line-height: 1.5;
        }

        .confirm-buttons {
            display: flex;
            gap: 12px;
            justify-content: center;
        }

        .btn-confirm {
            background-color: #ef4444;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
        }

            .btn-confirm:hover {
                background-color: #dc2626;
            }

        .btn-cancel {
            background-color: #f3f4f6;
            color: #374151;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
        }

            .btn-cancel:hover {
                background-color: #e5e7eb;
            }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Notification
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
        <asp:HiddenField ID="hfActiveTab" runat="server" Value="list" />
    <asp:HiddenField ID="hfDeleteNotificationId" runat="server" />
    
    <div class="tabs">
        <div class="tab <%= hfActiveTab.Value == "list" ? "active" : "" %>" data-tab="list">Notifications List</div>
        <div class="tab <%= hfActiveTab.Value == "create" ? "active" : "" %>" data-tab="create">Create Notification</div>
        <div class="tab <%= hfActiveTab.Value == "templates" ? "active" : "" %>" data-tab="templates">Notification Templates</div>
    </div>
    
    <!-- Notifications List Tab -->
    <div id="list-tab" class="tab-content <%= hfActiveTab.Value == "list" ? "active" : "" %>">
        <div class="filter-section">
            <h3 style="margin-bottom: 15px;">Filter Notifications</h3>
            <div class="filter-row">
                <div class="filter-group">
                    <label for="ddlMemberFilter">Member</label>
                    <asp:DropDownList ID="ddlMemberFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Members</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlTypeFilter">Notification Type</label>
                    <asp:DropDownList ID="ddlTypeFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Types</asp:ListItem>
                        <asp:ListItem Value="Reminder">Reminder</asp:ListItem>
                        <asp:ListItem Value="Due Date">Due Date</asp:ListItem>
                        <asp:ListItem Value="System">System</asp:ListItem>
                        <asp:ListItem Value="Promotion">Promotion</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlPriorityFilter">Priority</label>
                    <asp:DropDownList ID="ddlPriorityFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Priorities</asp:ListItem>
                        <asp:ListItem Value="Urgent">Urgent</asp:ListItem>
                        <asp:ListItem Value="High">High</asp:ListItem>
                        <asp:ListItem Value="Normal">Normal</asp:ListItem>
                        <asp:ListItem Value="Low">Low</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlStatusFilter">Status</label>
                    <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Statuses</asp:ListItem>
                        <asp:ListItem Value="1">Read</asp:ListItem>
                        <asp:ListItem Value="0">Unread</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="filter-row">
                <div class="filter-group">
                    <label for="txtDateFrom">From Date</label>
                    <asp:TextBox ID="txtDateFrom" runat="server" CssClass="filter-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="filter-group">
                    <label for="txtDateTo">To Date</label>
                    <asp:TextBox ID="txtDateTo" runat="server" CssClass="filter-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="filter-group" style="display: flex; align-items: flex-end;">
                    <asp:Button ID="btnFilter" runat="server" Text="Apply Filters" CssClass="btn-primary" OnClick="btnFilter_Click" CausesValidation="false" />
                </div>
                <div class="filter-group" style="display: flex; align-items: flex-end;">
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-secondary" OnClick="btnReset_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
        
        <div class="notification-section">
            <asp:Repeater ID="rptNotifications" runat="server" OnItemCommand="rptNotifications_ItemCommand">
                <ItemTemplate>
                    <div class="notification-card">
                        <div class="notification-header">
                            <span class="notification-type type-<%# Eval("NotificationType").ToString().ToLower() %>">
                                <%# Eval("NotificationType") %>
                            </span>
                            <span class="priority-<%# Eval("Priority").ToString().ToLower() %>">
                                <i class="fas fa-flag"></i> <%# Eval("Priority") %>
                            </span>
                        </div>
                        <div class="notification-title">
                            <%# Eval("Title") %>
                        </div>
                        <div class="notification-message">
                            <%# Eval("Message") %>
                        </div>
                        <div class="notification-footer">
                            <div>
                                To: <%# GetMemberName(Eval("MemberID")) %> | 
                                Sent: <%# Eval("SentDate", "{0:yyyy-MM-dd HH:mm}") %> | 
                                <%# Convert.ToBoolean(Eval("IsRead")) ? "Read on " + Eval("ReadDate", "{0:yyyy-MM-dd HH:mm}") : "Unread" %>
                            </div>
                            <div class="notification-actions">
                                <asp:LinkButton ID="btnView" runat="server" CommandName="View" CommandArgument='<%# Eval("NotificationID") %>' CssClass="btn-small btn-view" CausesValidation="false">
                                    <i class="fas fa-eye"></i> View
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CommandArgument='<%# Eval("NotificationID") %>' CssClass="btn-small btn-edit" CausesValidation="false">
                                    <i class="fas fa-edit"></i> Edit
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CommandArgument='<%# Eval("NotificationID") %>' CssClass="btn-small btn-delete" CausesValidation="false">
                                    <i class="fas fa-trash"></i> Delete
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
            <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty-state" Visible="false">
                <i class="fas fa-bell-slash"></i>
                <h3>No notifications found</h3>
                <p>Try adjusting your filters or create a new notification.</p>
            </asp:Panel>
        </div>
    </div>
    
    <!-- Create Notification Tab -->
    <div id="create-tab" class="tab-content <%= hfActiveTab.Value == "create" ? "active" : "" %>">
        <div class="form-section">
            <h3 style="margin-bottom: 15px;">Create New Notification</h3>
            <div class="form-row">
                <div class="form-group">
                    <label for="ddlMember">Member</label>
                    <asp:DropDownList ID="ddlMember" runat="server" CssClass="form-control" AutoPostBack="true">
                        <asp:ListItem Value="">Select Member</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvMember" runat="server" ControlToValidate="ddlMember" 
                        InitialValue="" ErrorMessage="Member is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="ddlNotificationType">Notification Type</label>
                    <asp:DropDownList ID="ddlNotificationType" runat="server" CssClass="form-control" AutoPostBack="true">
                        <asp:ListItem Value="">Select Type</asp:ListItem>
                        <asp:ListItem Value="Reminder">Reminder</asp:ListItem>
                        <asp:ListItem Value="Due Date">Due Date</asp:ListItem>
                        <asp:ListItem Value="System">System</asp:ListItem>
                        <asp:ListItem Value="Promotion">Promotion</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvNotificationType" runat="server" ControlToValidate="ddlNotificationType" 
                        InitialValue="" ErrorMessage="Notification type is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtTitle">Title</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="255" AutoPostBack="true"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" 
                        ErrorMessage="Title is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="ddlPriority">Priority</label>
                    <asp:DropDownList ID="ddlPriority" runat="server" CssClass="form-control" AutoPostBack="true">
                        <asp:ListItem Value="Normal">Normal</asp:ListItem>
                        <asp:ListItem Value="Low">Low</asp:ListItem>
                        <asp:ListItem Value="High">High</asp:ListItem>
                        <asp:ListItem Value="Urgent">Urgent</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group" style="flex: 2;">
                    <label for="txtMessage">Message</label>
                    <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" AutoPostBack="true"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage" 
                        ErrorMessage="Message is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtExpiryDate">Expiry Date</label>
                    <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control" TextMode="Date" AutoPostBack="true"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvExpiryDate" runat="server" ControlToValidate="txtExpiryDate" 
                        ErrorMessage="Expiry date is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group" style="display: flex; align-items: flex-end;">
                    <asp:CheckBox ID="chkSendNow" runat="server" Checked="true" AutoPostBack="true" />
                    <label for="chkSendNow" style="margin-left: 8px;">Send Immediately</label>
                </div>
            </div>
            
            <!-- Notification Preview -->
            <div class="notification-preview" id="notificationPreview" style="display: none;">
                <div class="preview-header">Notification Preview</div>
                <div class="preview-title" id="previewTitle"></div>
                <div class="preview-message" id="previewMessage"></div>
            </div>
            
            <div class="form-row">
                <asp:Button ID="btnCreate" runat="server" Text="Create Notification" CssClass="btn-primary" OnClick="btnCreate_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-secondary" CausesValidation="false" OnClick="btnCancel_Click" />
            </div>
        </div>
    </div>
    
    <!-- Notification Templates Tab -->
    <div id="templates-tab" class="tab-content <%= hfActiveTab.Value == "templates" ? "active" : "" %>">
        <div class="form-section">
            <h3 style="margin-bottom: 15px;">Notification Templates</h3>
            <p style="margin-bottom: 20px; color: var(--text-secondary);">Use these templates to quickly create common notifications.</p>
            
            <div class="notification-card">
                <div class="notification-header">
                    <span class="notification-type type-due">Due Date</span>
                    <span class="priority-high"><i class="fas fa-flag"></i> High</span>
                </div>
                <div class="notification-title">Book Return Due Soon</div>
                <div class="notification-message">
                    This is a reminder that your borrowed book is due for return soon. Please return it by the due date to avoid any late fees.
                </div>
                <div class="notification-footer">
                    <div>Template: Due Date Reminder</div>
                    <div class="notification-actions">
                        <asp:Button ID="btnUseTemplate1" runat="server" Text="Use Template" CssClass="btn-small btn-view" OnClick="btnUseTemplate1_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
            
            <div class="notification-card">
                <div class="notification-header">
                    <span class="notification-type type-reminder">Reminder</span>
                    <span class="priority-normal"><i class="fas fa-flag"></i> Normal</span>
                </div>
                <div class="notification-title">Reserved Book Available</div>
                <div class="notification-message">
                    Good news! The book you reserved is now available for pickup. Please collect it within 3 days, otherwise the reservation will be cancelled.
                </div>
                <div class="notification-footer">
                    <div>Template: Book Available</div>
                    <div class="notification-actions">
                        <asp:Button ID="btnUseTemplate2" runat="server" Text="Use Template" CssClass="btn-small btn-view" OnClick="btnUseTemplate2_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
            
            <div class="notification-card">
                <div class="notification-header">
                    <span class="notification-type type-system">System</span>
                    <span class="priority-normal"><i class="fas fa-flag"></i> Normal</span>
                </div>
                <div class="notification-title">Membership Expiry</div>
                <div class="notification-message">
                    Your library membership will expire soon. Please renew your membership to continue enjoying our services.
                </div>
                <div class="notification-footer">
                    <div>Template: Membership Expiry</div>
                    <div class="notification-actions">
                        <asp:Button ID="btnUseTemplate3" runat="server" Text="Use Template" CssClass="btn-small btn-view" OnClick="btnUseTemplate3_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
            
            <div class="notification-card">
                <div class="notification-header">
                    <span class="notification-type type-promotion">Promotion</span>
                    <span class="priority-low"><i class="fas fa-flag"></i> Low</span>
                </div>
                <div class="notification-title">New Books Available</div>
                <div class="notification-message">
                    Check out our latest collection of books! We've added new titles in various categories that you might find interesting.
                </div>
                <div class="notification-footer">
                    <div>Template: New Books</div>
                    <div class="notification-actions">
                        <asp:Button ID="btnUseTemplate4" runat="server" Text="Use Template" CssClass="btn-small btn-view" OnClick="btnUseTemplate4_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Notification Details Modal -->
    <div id="notificationModal" class="modal">
        <div class="modal-content">
            <span class="close">&times;</span>
            <h3 id="modalTitle">Notification Details</h3>
            <div id="modalBody">
                <!-- Content will be populated dynamically -->
            </div>
        </div>
    </div>
    
    <!-- Delete Confirmation Dialog -->
    <div id="confirmDialog" class="confirm-dialog">
        <div class="confirm-card">
            <div class="confirm-icon">
                <i class="fas fa-exclamation-triangle"></i>
            </div>
            <h3 class="confirm-title">Delete Notification</h3>
            <p class="confirm-message">Are you sure you want to delete this notification? This action cannot be undone.</p>
            <div class="confirm-buttons">
                <button id="btnConfirmDelete" class="btn-confirm">OK</button>
                <button id="btnCancelDelete" class="btn-cancel">Cancel</button>
            </div>
        </div>
    </div>
    
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            // Tab switching functionality
            const tabs = document.querySelectorAll('.tab');
            const tabContents = document.querySelectorAll('.tab-content');

            tabs.forEach(tab => {
                tab.addEventListener('click', function () {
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
            const modal = document.getElementById('notificationModal');
            const closeBtn = document.querySelector('.close');

            closeBtn.addEventListener('click', function () {
                modal.style.display = 'none';
            });

            window.addEventListener('click', function (event) {
                if (event.target === modal) {
                    modal.style.display = 'none';
                }
            });
            
            // Delete confirmation dialog functionality
            const confirmDialog = document.getElementById('confirmDialog');
            const btnConfirmDelete = document.getElementById('btnConfirmDelete');
            const btnCancelDelete = document.getElementById('btnCancelDelete');
            let deleteNotificationId = null;
            
            // Show delete confirmation dialog
            window.showDeleteConfirmation = function(notificationId) {
                deleteNotificationId = notificationId;
                confirmDialog.style.display = 'flex';
            };
            
            // Confirm delete
            btnConfirmDelete.addEventListener('click', function() {
                if (deleteNotificationId) {
                    // Set hidden field value
                    document.getElementById('<%= hfDeleteNotificationId.ClientID %>').value = deleteNotificationId;
                    
                    // Trigger postback
                    __doPostBack('<%= rptNotifications.UniqueID %>', 'Delete:' + deleteNotificationId);
                    
                    // Hide dialog
                    confirmDialog.style.display = 'none';
                    deleteNotificationId = null;
                }
            });
            
            // Cancel delete
            btnCancelDelete.addEventListener('click', function() {
                confirmDialog.style.display = 'none';
                deleteNotificationId = null;
            });
            
            // Close dialog when clicking outside
            window.addEventListener('click', function(event) {
                if (event.target === confirmDialog) {
                    confirmDialog.style.display = 'none';
                    deleteNotificationId = null;
                }
            });
            
            // Notification preview functionality
            const ddlMember = document.getElementById('<%= ddlMember.ClientID %>');
            const ddlNotificationType = document.getElementById('<%= ddlNotificationType.ClientID %>');
            const txtTitle = document.getElementById('<%= txtTitle.ClientID %>');
            const txtMessage = document.getElementById('<%= txtMessage.ClientID %>');
            const ddlPriority = document.getElementById('<%= ddlPriority.ClientID %>');
            const txtExpiryDate = document.getElementById('<%= txtExpiryDate.ClientID %>');
            const notificationPreview = document.getElementById('notificationPreview');

            // Add event listeners to form fields for live preview
            ddlMember.addEventListener('change', updateNotificationPreview);
            ddlNotificationType.addEventListener('change', updateNotificationPreview);
            txtTitle.addEventListener('input', updateNotificationPreview);
            txtMessage.addEventListener('input', updateNotificationPreview);
            ddlPriority.addEventListener('change', updateNotificationPreview);
            txtExpiryDate.addEventListener('change', updateNotificationPreview);

            function updateNotificationPreview() {
                // Check if all required fields are filled
                if (ddlMember.value && ddlNotificationType.value && txtTitle.value && txtMessage.value && txtExpiryDate.value) {
                    // Show the preview
                    notificationPreview.style.display = 'block';

                    // Update preview content
                    document.getElementById('previewTitle').textContent = txtTitle.value;
                    document.getElementById('previewMessage').textContent = txtMessage.value;

                    // Update preview styling based on type and priority
                    notificationPreview.className = 'notification-preview';

                    // Add type-specific styling
                    const type = ddlNotificationType.value.toLowerCase();
                    if (type) {
                        notificationPreview.classList.add('type-' + type);
                    }

                    // Add priority-specific styling
                    const priority = ddlPriority.value.toLowerCase();
                    if (priority) {
                        notificationPreview.classList.add('priority-' + priority);
                    }
                } else {
                    // Hide the preview if required fields are not filled
                    notificationPreview.style.display = 'none';
                }
            }
        });

        // Function to open modal with notification details
        function openNotificationModal(title, content) {
            document.getElementById('modalTitle').textContent = title;
            document.getElementById('modalBody').innerHTML = content;
            document.getElementById('notificationModal').style.display = 'block';
        }
    </script>
</asp:Content>
