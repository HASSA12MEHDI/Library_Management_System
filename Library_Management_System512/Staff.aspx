<%@ Page Title="Staff Management" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Staff.aspx.cs" Inherits="Library_Management_System512.Staff" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .book-card {
            background: var(--surface);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 20px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        
        .book-card:hover {
            box-shadow: var(--shadow-lg);
            transform: translateY(-2px);
        }
        
        .book-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 5px;
            height: 100%;
            background: var(--primary);
        }
        
        .book-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }
        
        .book-title {
            font-size: 20px;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 5px;
            line-height: 1.3;
        }
        
        .book-isbn {
            font-size: 14px;
            color: var(--text-secondary);
            font-family: monospace;
        }
        
        .book-details {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 15px;
        }
        
        .book-detail {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 14px;
            color: var(--text-secondary);
        }
        
        .book-detail i {
            color: var(--primary);
            width: 16px;
        }
        
        .book-description {
            color: var(--text-secondary);
            font-size: 14px;
            line-height: 1.5;
            margin-bottom: 15px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        
        .book-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid var(--border);
        }
        
        .book-status {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
        }
        
        .status-available { background-color: #d1fae5; color: #065f46; }
        .status-checkedout { background-color: #dbeafe; color: #1e40af; }
        .status-damaged { background-color: #fee2e2; color: #b91c1c; }
        .status-lost { background-color: #f3e8ff; color: #6b21a8; }
        .status-maintenance { background-color: #fef3c7; color: #92400e; }
        .status-active { background-color: #d1fae5; color: #065f46; }
        .status-inactive { background-color: #fee2e2; color: #b91c1c; }
        .status-suspended { background-color: #fef3c7; color: #92400e; }
        
        .book-actions {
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
        
        .book-copies {
            display: flex;
            gap: 10px;
            margin-top: 10px;
        }
        
        .copy-badge {
            background-color: #f3f4f6;
            color: #374151;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .copy-badge.available {
            background-color: #d1fae5;
            color: #065f46;
        }
        
        .copy-badge.checkedout {
            background-color: #dbeafe;
            color: #1e40af;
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
        
        .book-details-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .book-detail-item {
            margin-bottom: 10px;
        }
        
        .book-detail-label {
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 5px;
        }
        
        .book-detail-value {
            color: var(--text-secondary);
        }
        
        .book-authors {
            margin-top: 20px;
        }
        
        .author-tag {
            display: inline-block;
            background-color: #f3f4f6;
            color: #374151;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            margin-right: 8px;
            margin-bottom: 8px;
        }
        
        .author-tag.primary {
            background-color: var(--primary);
            color: white;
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
        
        .profile-section {
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-bottom: 24px;
        }
        
        .profile-upload {
            position: relative;
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background-color: #f1f5f9;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            border: 3px solid var(--border);
            cursor: pointer;
        }
        
        .profile-upload img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .upload-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: rgba(0, 0, 0, 0.6);
            color: white;
            padding: 5px;
            text-align: center;
            font-size: 12px;
            opacity: 0;
            transition: opacity 0.2s ease;
        }
        
        .profile-upload:hover .upload-overlay {
            opacity: 1;
        }
        
        .staff-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .staff-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid var(--border);
        }
        
        .staff-details .name {
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 2px;
        }
        
        .staff-details .position {
            color: var(--text-secondary);
            font-size: 12px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Staff Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <asp:HiddenField ID="hfEditMode" runat="server" Value="false" />
    <asp:HiddenField ID="hfStaffId" runat="server" Value="0" />
    
    <div class="tabs">
        <div class="tab active" data-tab="list">Staff List</div>
        <div class="tab" data-tab="add">Add New Staff</div>
        <div class="tab" data-tab="stats">Statistics</div>
    </div>
    
    <!-- Staff List Tab -->
    <div id="list-tab" class="tab-content active">
        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by name, email, staff code..."></asp:TextBox>
            <i class="fas fa-search"></i>
        </div>
        
        <div class="filter-section">
            <h3 style="margin-bottom: 15px;">Filter Staff</h3>
            <div class="filter-row">
                <div class="filter-group">
                    <label for="ddlDepartmentFilter">Department</label>
                    <asp:DropDownList ID="ddlDepartmentFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Departments</asp:ListItem>
                        <asp:ListItem Text="Circulation" Value="Circulation"></asp:ListItem>
                        <asp:ListItem Text="Reference" Value="Reference"></asp:ListItem>
                        <asp:ListItem Text="Technical Services" Value="Technical Services"></asp:ListItem>
                        <asp:ListItem Text="Administration" Value="Administration"></asp:ListItem>
                        <asp:ListItem Text="Acquisitions" Value="Acquisitions"></asp:ListItem>
                        <asp:ListItem Text="Special Collections" Value="Special Collections"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlPositionFilter">Position</label>
                    <asp:DropDownList ID="ddlPositionFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Positions</asp:ListItem>
                        <asp:ListItem Text="Librarian" Value="Librarian"></asp:ListItem>
                        <asp:ListItem Text="Assistant Librarian" Value="Assistant Librarian"></asp:ListItem>
                        <asp:ListItem Text="Library Assistant" Value="Library Assistant"></asp:ListItem>
                        <asp:ListItem Text="Clerk" Value="Clerk"></asp:ListItem>
                        <asp:ListItem Text="Manager" Value="Manager"></asp:ListItem>
                        <asp:ListItem Text="Administrator" Value="Administrator"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlStatusFilter">Status</label>
                    <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Statuses</asp:ListItem>
                        <asp:ListItem Value="Active">Active</asp:ListItem>
                        <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
                        <asp:ListItem Value="Suspended">Suspended</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="filter-row">
                <div class="filter-group" style="display: flex; align-items: flex-end;">
                    <asp:Button ID="btnFilter" runat="server" CausesValidation="false" Text="Apply Filters" CssClass="btn-primary" OnClick="btnFilter_Click" />
                </div>
                <div class="filter-group" style="display: flex; align-items: flex-end;">
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-secondary" OnClick="btnReset_Click" />
                </div>
            </div>
        </div>
        
        <div class="books-section">
            <asp:Panel ID="pnlAlert" runat="server" CssClass="alert" Visible="false">
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </asp:Panel>
            
            <asp:Repeater ID="rptStaff" runat="server" OnItemCommand="rptStaff_ItemCommand">
                <ItemTemplate>
                    <div class="book-card">
                        <div class="book-header">
                            <div class="staff-info">
                                <asp:Image ID="imgProfile" runat="server" CssClass="staff-avatar" 
                                    ImageUrl='<%# string.IsNullOrEmpty(Eval("ProfilePicture").ToString()) ? "https://ui-avatars.com/api/?name=" + Eval("FirstName") + "+" + Eval("LastName") + "&background=random" : ResolveUrl(Eval("ProfilePicture").ToString()) %>'
                                    AlternateText='<%# Eval("FirstName") + " " + Eval("LastName") %>' />
                                <div class="staff-details">
                                    <div class="name">
                                        <asp:LinkButton ID="btnViewStaff" runat="server" CommandName="View" CommandArgument='<%# Eval("StaffID") %>' CssClass="btn-link">
                                            <%# Eval("FirstName") %> <%# Eval("LastName") %>
                                        </asp:LinkButton>
                                    </div>
                                    <div class="position"><%# Eval("Position") %></div>
                                </div>
                            </div>
                            <div class="book-status status-<%# Eval("Status").ToString().ToLower() %>">
                                <%# Eval("Status") %>
                            </div>
                        </div>
                        
                        <div class="book-details">
                            <div class="book-detail">
                                <i class="fas fa-id-badge"></i>
                                <span><%# Eval("StaffCode") %></span>
                            </div>
                            <div class="book-detail">
                                <i class="fas fa-envelope"></i>
                                <span><%# Eval("Email") %></span>
                            </div>
                            <div class="book-detail">
                                <i class="fas fa-phone"></i>
                                <span><%# Eval("PhoneNumber") %></span>
                            </div>
                            <div class="book-detail">
                                <i class="fas fa-building"></i>
                                <span><%# Eval("Department") %></span>
                            </div>
                        </div>
                        
                        <div class="book-description">
                            <strong>Hire Date:</strong> <%# Convert.ToDateTime(Eval("HireDate")).ToString("MMMM dd, yyyy") %> | 
                            <strong>Salary:</strong> $<%# Eval("Salary", "{0:N2}") %>
                        </div>
                        
                        <div class="book-footer">
                            <div>
                                <div class="book-detail">
                                    <i class="fas fa-birthday-cake"></i>
                                    <span>DOB: <%# Convert.ToDateTime(Eval("DateOfBirth")).ToString("MMM dd, yyyy") %></span>
                                </div>
                                <div class="book-detail">
                                    <i class="fas fa-venus-mars"></i>
                                    <span><%# Eval("Gender") %></span>
                                </div>
                            </div>
                            <div class="book-actions">
                                <asp:LinkButton ID="btnView" runat="server" CommandName="View" CausesValidation="false" CommandArgument='<%# Eval("StaffID") %>' CssClass="btn-small btn-view">
                                    <i class="fas fa-eye"></i> View
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CausesValidation="false" CommandArgument='<%# Eval("StaffID") %>' CssClass="btn-small btn-edit">
                                    <i class="fas fa-edit"></i> Edit
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CausesValidation="false" CommandArgument='<%# Eval("StaffID") %>' CssClass="btn-small btn-delete" OnClientClick="return confirm('Are you sure you want to delete this staff member?');">
                                    <i class="fas fa-trash"></i> Delete
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
            <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty-state" Visible="false">
                <i class="fas fa-users"></i>
                <h3>No staff members found</h3>
                <p>Try adjusting your filters or add a new staff member to the library.</p>
            </asp:Panel>
        </div>
    </div>
    
    <!-- Add New Staff Tab -->
    <div id="add-tab" class="tab-content">
        <div class="form-section">
            <h3 style="margin-bottom: 15px;">Staff Information</h3>
            <div class="profile-section">
                <div class="profile-upload" onclick="document.getElementById('<%= fuProfilePicture.ClientID %>').click();">
                    <asp:Image ID="imgProfilePreview" runat="server" CssClass="profile-preview" 
                        ImageUrl="https://ui-avatars.com/api/?name=New+Staff&background=random" />
                    <div class="upload-overlay">
                        <i class="fas fa-camera"></i> Change Photo
                    </div>
                    <asp:FileUpload ID="fuProfilePicture" runat="server" CssClass="profile-upload-input" style="display: none;" onchange="previewProfileImage(this)" />
                </div>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label for="txtStaffCode">Staff Code</label>
                    <asp:TextBox ID="txtStaffCode" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvStaffCode" runat="server" ControlToValidate="txtStaffCode" 
                        ErrorMessage="Staff Code is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="txtUsername">Username</label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" 
                        ErrorMessage="Username is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtFirstName">First Name</label>
                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" MaxLength="100"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName" 
                        ErrorMessage="First Name is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="txtLastName">Last Name</label>
                    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" MaxLength="100"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName" 
                        ErrorMessage="Last Name is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtEmail">Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" MaxLength="255" TextMode="Email"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                        ErrorMessage="Email is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" 
                        ErrorMessage="Invalid email format" ForeColor="Red" Display="Dynamic"
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                </div>
                <div class="form-group">
                    <label for="txtPhoneNumber">Phone Number</label>
                    <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPhoneNumber" runat="server" ControlToValidate="txtPhoneNumber" 
                        ErrorMessage="Phone Number is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtDateOfBirth">Date of Birth</label>
                    <asp:TextBox ID="txtDateOfBirth" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDateOfBirth" runat="server" ControlToValidate="txtDateOfBirth" 
                        ErrorMessage="Date of Birth is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="ddlGender">Gender</label>
                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">Select Gender</asp:ListItem>
                        <asp:ListItem Value="Male">Male</asp:ListItem>
                        <asp:ListItem Value="Female">Female</asp:ListItem>
                        <asp:ListItem Value="Other">Other</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvGender" runat="server" ControlToValidate="ddlGender" 
                        ErrorMessage="Gender is required" ForeColor="Red" Display="Dynamic" InitialValue=""></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="ddlPosition">Position</label>
                    <asp:DropDownList ID="ddlPosition" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">Select Position</asp:ListItem>
                        <asp:ListItem Value="Librarian">Librarian</asp:ListItem>
                        <asp:ListItem Value="Assistant Librarian">Assistant Librarian</asp:ListItem>
                        <asp:ListItem Value="Library Assistant">Library Assistant</asp:ListItem>
                        <asp:ListItem Value="Clerk">Clerk</asp:ListItem>
                        <asp:ListItem Value="Manager">Manager</asp:ListItem>
                        <asp:ListItem Value="Administrator">Administrator</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvPosition" runat="server" ControlToValidate="ddlPosition" 
                        ErrorMessage="Position is required" ForeColor="Red" Display="Dynamic" InitialValue=""></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="ddlDepartment">Department</label>
                    <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">Select Department</asp:ListItem>
                        <asp:ListItem Value="Circulation">Circulation</asp:ListItem>
                        <asp:ListItem Value="Reference">Reference</asp:ListItem>
                        <asp:ListItem Value="Technical Services">Technical Services</asp:ListItem>
                        <asp:ListItem Value="Administration">Administration</asp:ListItem>
                        <asp:ListItem Value="Acquisitions">Acquisitions</asp:ListItem>
                        <asp:ListItem Value="Special Collections">Special Collections</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvDepartment" runat="server" ControlToValidate="ddlDepartment" 
                        ErrorMessage="Department is required" ForeColor="Red" Display="Dynamic" InitialValue=""></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtHireDate">Hire Date</label>
                    <asp:TextBox ID="txtHireDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvHireDate" runat="server" ControlToValidate="txtHireDate" 
                        ErrorMessage="Hire Date is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="txtSalary">Salary</label>
                    <asp:TextBox ID="txtSalary" runat="server" CssClass="form-control" TextMode="Number" step="0.01"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvSalary" runat="server" ControlToValidate="txtSalary" 
                        ErrorMessage="Salary is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="rvSalary" runat="server" ControlToValidate="txtSalary" 
                        MinimumValue="0" MaximumValue="999999" Type="Double" 
                        ErrorMessage="Please enter a valid salary" ForeColor="Red" Display="Dynamic"></asp:RangeValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="ddlStatus">Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                        <asp:ListItem Value="Active">Active</asp:ListItem>
                        <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
                        <asp:ListItem Value="Suspended">Suspended</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label for="txtPassword">Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
                        ErrorMessage="Password is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group" style="flex: 2;">
                    <label for="txtAddress">Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" 
                        ErrorMessage="Address is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            
            <div class="form-row">
                <asp:Button ID="btnSave" runat="server" Text="Save Staff" CssClass="btn-primary" OnClick="btnSave_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-secondary" CausesValidation="false" OnClick="btnCancel_Click" />
            </div>
        </div>
    </div>
    
    <!-- Statistics Tab -->
    <div id="stats-tab" class="tab-content">
        <div class="filter-row">
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblTotalStaff" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Total Staff</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblActiveStaff" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Active Staff</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblSuspendedStaff" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Suspended Staff</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblInactiveStaff" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Inactive Staff</div>
            </div>
        </div>
        
        <div class="form-section">
            <h3 style="margin-bottom: 15px;">Staff by Department</h3>
            <asp:Repeater ID="rptDepartmentStats" runat="server">
                <ItemTemplate>
                    <div class="book-card">
                        <div class="book-header">
                            <div class="book-title"><%# Eval("DepartmentName") %></div>
                            <div class="book-status status-active"><%# Eval("StaffCount") %> Staff</div>
                        </div>
                        <div class="book-details">
                            <div class="book-detail">
                                <i class="fas fa-user-check"></i>
                                <span><%# Eval("ActiveCount") %> Active</span>
                            </div>
                            <div class="book-detail">
                                <i class="fas fa-user-clock"></i>
                                <span><%# Eval("SuspendedCount") %> Suspended</span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
    
    <!-- Staff Details Modal -->
    <div id="staffModal" class="modal">
        <div class="modal-content">
            <span class="close">&times;</span>
            <h3 id="modalTitle">Staff Details</h3>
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
            const modal = document.getElementById('staffModal');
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
                document.querySelector('.form-section h3').textContent = 'Edit Staff';
                document.getElementById('<%= btnSave.ClientID %>').textContent = 'Update Staff';
            }
        });

        // Function to open modal with staff details
        function openStaffModal(title, content) {
            document.getElementById('modalTitle').textContent = title;
            document.getElementById('modalBody').innerHTML = content;
            document.getElementById('staffModal').style.display = 'block';
        }
        
        // Function to preview profile image
        function previewProfileImage(input) {
            if (input.files && input.files[0]) {
                const reader = new FileReader();

                reader.onload = function (e) {
                    document.getElementById('<%= imgProfilePreview.ClientID %>').src = e.target.result;
                };

                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</asp:Content>