<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Members.aspx.cs" Inherits="Library_Management_System512.Members" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Your existing CSS styles remain the same */
        .member-card { background: var(--surface); border-radius: 12px; box-shadow: var(--shadow); padding: 20px; margin-bottom: 20px; transition: all 0.3s ease; position: relative; overflow: hidden; }
        .member-card:hover { box-shadow: var(--shadow-lg); transform: translateY(-2px); }
        .member-card::before { content: ''; position: absolute; top: 0; left: 0; width: 5px; height: 100%; background: var(--primary); }
        .member-header { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 15px; }
        .member-info { display: flex; align-items: center; gap: 15px; }
        .member-avatar { width: 60px; height: 60px; border-radius: 50%; background: linear-gradient(135deg, var(--primary), var(--primary-dark)); display: flex; align-items: center; justify-content: center; color: white; font-weight: 600; font-size: 20px; flex-shrink: 0; }
        .member-details { flex: 1; }
        .member-name { font-size: 18px; font-weight: 700; color: var(--text-primary); margin-bottom: 5px; line-height: 1.3; }
        .member-code { font-size: 14px; color: var(--text-secondary); font-family: monospace; }
        .member-email { font-size: 14px; color: var(--text-secondary); margin-top: 3px; }
        .member-status { display: inline-block; padding: 4px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; text-transform: uppercase; }
        .status-active { background-color: #d1fae5; color: #065f46; }
        .status-inactive { background-color: #fee2e2; color: #b91c1c; }
        .status-suspended { background-color: #fef3c7; color: #92400e; }
        .status-blacklisted { background-color: #f3e8ff; color: #6b21a8; }
        .member-meta { display: flex; flex-wrap: wrap; gap: 15px; margin-bottom: 15px; }
        .meta-item { display: flex; align-items: center; gap: 5px; font-size: 14px; color: var(--text-secondary); }
        .meta-item i { color: var(--primary); width: 16px; }
        .member-stats { display: flex; gap: 15px; margin-bottom: 15px; }
        .stat-badge { background-color: #f3f4f6; color: #374151; padding: 4px 8px; border-radius: 4px; font-size: 12px; font-weight: 600; }
        .stat-badge.books { background-color: #dbeafe; color: #1e40af; }
        .stat-badge.fines { background-color: #fee2e2; color: #b91c1c; }
        .member-footer { display: flex; justify-content: space-between; align-items: center; padding-top: 15px; border-top: 1px solid var(--border); }
        .member-membership { font-size: 14px; color: var(--text-secondary); }
        .member-actions { display: flex; gap: 10px; }
        .btn-small { padding: 6px 12px; font-size: 12px; border-radius: 6px; border: none; cursor: pointer; transition: all 0.2s ease; display: flex; align-items: center; gap: 5px; }
        .btn-view { background-color: var(--primary); color: white; }
        .btn-view:hover { background-color: var(--primary-dark); }
        .btn-edit { background-color: #f3f4f6; color: #374151; }
        .btn-edit:hover { background-color: #e5e7eb; }
        .btn-delete { background-color: #fee2e2; color: #b91c1c; }
        .btn-delete:hover { background-color: #fecaca; }
        .filter-section { background: var(--surface); border-radius: 12px; box-shadow: var(--shadow); padding: 20px; margin-bottom: 24px; }
        .filter-row { display: flex; justify-content: space-between; margin-bottom: 15px; flex-wrap: wrap; }
        .filter-group { flex: 1; min-width: 200px; }
        .filter-group label { display: block; margin-bottom: 6px; font-weight: 500; font-size: 14px; color: var(--text-primary); }
        .filter-control { width: 100%; padding: 10px; border: 1px solid var(--border); border-radius: 6px; font-size: 14px; }
        .form-section { background: var(--surface); border-radius: 12px; box-shadow: var(--shadow); padding: 20px; margin-bottom: 24px; }
        .form-row { display: flex; justify-content: space-between; margin-bottom: 15px; flex-wrap: wrap; }
        .form-group { flex: 1; min-width: 200px; }
        .form-group label { display: block; margin-bottom: 6px; font-weight: 500; font-size: 14px; color: var(--text-primary); }
        .form-control { width: 100%; padding: 10px; border: 1px solid var(--border); border-radius: 6px; font-size: 14px; }
        .btn-primary { background-color: var(--primary); color: white; border: none; padding: 10px 20px; border-radius: 6px; font-weight: 500; cursor: pointer; transition: all 0.2s ease; display: flex; align-items: center; gap: 8px; }
        .btn-primary:hover { background-color: var(--primary-dark); }
        .btn-secondary { background-color: #f3f4f6; color: #374151; border: none; padding: 10px 20px; border-radius: 6px; font-weight: 500; cursor: pointer; transition: all 0.2s ease; display: flex; align-items: center; gap: 8px; }
        .btn-secondary:hover { background-color: #e5e7eb; }
        .tabs { display: flex; margin-bottom: 20px; border-bottom: 1px solid var(--border); }
        .tab { padding: 10px 20px; cursor: pointer; border-bottom: 2px solid transparent; font-weight: 500; color: var(--text-secondary); transition: all 0.2s ease; }
        .tab.active { color: var(--primary); border-bottom-color: var(--primary); }
        .tab-content { display: none; }
        .tab-content.active { display: block; }
        .empty-state { text-align: center; padding: 40px; color: var(--text-secondary); }
        .empty-state i { font-size: 48px; margin-bottom: 16px; color: var(--border); }
        .empty-state h3 { margin-bottom: 8px; color: var(--text-primary); }
        .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5); }
        .modal-content { background-color: var(--surface); margin: 5% auto; padding: 20px; border-radius: 12px; width: 80%; max-width: 800px; max-height: 80vh; overflow-y: auto; }
        .close { color: var(--text-secondary); float: right; font-size: 28px; font-weight: bold; cursor: pointer; }
        .close:hover { color: var(--text-primary); }
        .member-details-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }
        .member-detail-item { margin-bottom: 10px; }
        .member-detail-label { font-weight: 600; color: var(--text-primary); margin-bottom: 5px; }
        .member-detail-value { color: var(--text-secondary); }
        .stats-card { background: var(--surface); border-radius: 12px; box-shadow: var(--shadow); padding: 20px; margin-bottom: 20px; text-align: center; }
        .stats-number { font-size: 32px; font-weight: 700; color: var(--primary); margin-bottom: 5px; }
        .stats-label { font-size: 14px; color: var(--text-secondary); }
        .search-box { position: relative; margin-bottom: 20px; }
        .search-box input { width: 100%; padding: 10px 40px 10px 15px; border: 1px solid var(--border); border-radius: 6px; font-size: 14px; }
        .search-box i { position: absolute; right: 15px; top: 50%; transform: translateY(-50%); color: var(--text-secondary); }
        .hidden { display: none; }
        .membership-badge { display: inline-block; padding: 4px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; text-transform: uppercase; margin-right: 5px; }
        .membership-student { background-color: #dbeafe; color: #1e40af; }
        .membership-faculty { background-color: #d1fae5; color: #065f46; }
        .membership-staff { background-color: #fef3c7; color: #92400e; }
        .membership-external { background-color: #f3e8ff; color: #6b21a8; }
        .btn-link { background: none; border: none; color: inherit; text-decoration: none; cursor: pointer; font: inherit; }
        .btn-link:hover { text-decoration: underline; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Members Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <asp:HiddenField ID="hfEditMode" runat="server" Value="false" />
    <asp:HiddenField ID="hfMemberId" runat="server" Value="0" />
    
    <div class="tabs">
        <div class="tab active" data-tab="list">Members List</div>
        <div class="tab" data-tab="add">Add New Member</div>
        <div class="tab" data-tab="stats">Statistics</div>
    </div>
    
    <!-- Members List Tab -->
    <div id="list-tab" class="tab-content active">
        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by name, email, member code..."></asp:TextBox>
            <i class="fas fa-search"></i>
        </div>
        
        <div class="filter-section">
            <h3 style="margin-bottom: 15px;">Filter Members</h3>
            <div class="filter-row">
                <div class="filter-group">
                    <label for="ddlStatusFilter">Status</label>
                    <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Statuses</asp:ListItem>
                        <asp:ListItem Value="Active">Active</asp:ListItem>
                        <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
                        <asp:ListItem Value="Suspended">Suspended</asp:ListItem>
                        <asp:ListItem Value="Blacklisted">Blacklisted</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlMembershipTypeFilter">Membership Type</label>
                    <asp:DropDownList ID="ddlMembershipTypeFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Types</asp:ListItem>
                        <asp:ListItem Value="Student">Student</asp:ListItem>
                        <asp:ListItem Value="Faculty">Faculty</asp:ListItem>
                        <asp:ListItem Value="Staff">Staff</asp:ListItem>
                        <asp:ListItem Value="External">External</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label for="ddlGenderFilter">Gender</label>
                    <asp:DropDownList ID="ddlGenderFilter" runat="server" CssClass="filter-control">
                        <asp:ListItem Value="">All Genders</asp:ListItem>
                        <asp:ListItem Value="Male">Male</asp:ListItem>
                        <asp:ListItem Value="Female">Female</asp:ListItem>
                        <asp:ListItem Value="Other">Other</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="filter-row">
                <div class="filter-group">
                    <label for="txtMembershipFrom">Membership Start (From)</label>
                    <asp:TextBox ID="txtMembershipFrom" runat="server" CssClass="filter-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="filter-group">
                    <label for="txtMembershipTo">Membership Start (To)</label>
                    <asp:TextBox ID="txtMembershipTo" runat="server" CssClass="filter-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="filter-group" style="display: flex; align-items: flex-end;">
                    <asp:Button ID="btnFilter" runat="server" Text="Apply Filters" CssClass="btn-primary" OnClick="BtnFilter_Click" />
                </div>
                <div class="filter-group" style="display: flex; align-items: flex-end;">
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-secondary" OnClick="BtnReset_Click" />
                </div>
            </div>
        </div>
        
        <div class="members-section">
            <asp:Repeater ID="rptMembers" runat="server" OnItemCommand="RptMembers_ItemCommand">
                <ItemTemplate>
                    <div class="member-card">
                        <div class="member-header">
                            <div class="member-info">
                                <div class="member-avatar">
                                    <%# GetInitials(Eval("FirstName"), Eval("LastName")) %>
                                </div>
                                <div class="member-details">
                                    <div class="member-name">
                                        <asp:LinkButton ID="btnViewMember" runat="server" CommandName="View" CommandArgument='<%# Eval("MemberID") %>' CssClass="btn-link">
                                            <%# Eval("FirstName") %> <%# Eval("LastName") %>
                                        </asp:LinkButton>
                                    </div>
                                    <div class="member-code">Code: <%# Eval("MemberCode") %></div>
                                    <div class="member-email"><%# Eval("Email") %></div>
                                </div>
                            </div>
                            <div class="member-status status-<%# Eval("Status").ToString().ToLower() %>">
                                <%# Eval("Status") %>
                            </div>
                        </div>
                        
                        <div class="member-meta">
                            <div class="meta-item">
                                <i class="fas fa-phone"></i>
                                <span><%# Eval("PhoneNumber") %></span>
                            </div>
                            <div class="meta-item">
                                <i class="fas fa-calendar"></i>
                                <span>DOB: <%# Eval("DateOfBirth", "{0:dd MMM yyyy}") %></span>
                            </div>
                            <div class="meta-item">
                                <i class="fas fa-venus-mars"></i>
                                <span><%# Eval("Gender") %></span>
                            </div>
                        </div>
                        
                        <div class="member-stats">
                            <div class="stat-badge books">
                                <%# GetActiveLoansCount(Eval("MemberID")) %> Active Loans
                            </div>
                            <div class="stat-badge fines">
                                $<%# GetOutstandingFines(Eval("MemberID")) %>Fines
                            </div>
                            <div class="membership-badge membership-<%# Eval("MembershipType").ToString().ToLower() %>">
                                <%# Eval("MembershipType") %>
                            </div>
                        </div>
                        
                        <div class="member-footer">
                            <div class="member-membership">
                                Member since: <%# Eval("MembershipStartDate", "{0:dd MMM yyyy}") %> | 
                                Expires: <%# Eval("MembershipEndDate", "{0:dd MMM yyyy}") %>
                            </div>
                            <div class="member-actions">
                                <asp:LinkButton ID="btnView" runat="server" CommandName="View" CausesValidation="false" CommandArgument='<%# Eval("MemberID") %>' CssClass="btn-small btn-view">
                                    <i class="fas fa-eye"></i> View
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CausesValidation="false" CommandArgument='<%# Eval("MemberID") %>' CssClass="btn-small btn-edit">
                                    <i class="fas fa-edit"></i> Edit
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CausesValidation="false" CommandName="Delete" CommandArgument='<%# Eval("MemberID") %>' 
                                    CssClass="btn-small btn-delete" 
                                    OnClientClick='<%# "return confirm(\"Are you sure you want to delete member: " + Eval("FirstName") + " " + Eval("LastName") + "?\");" %>'>
                                    <i class="fas fa-trash"></i> Delete
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
            <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty-state" Visible="false">
                <i class="fas fa-users"></i>
                <h3>No members found</h3>
                <p>Try adjusting your filters or add a new member to library.</p>
            </asp:Panel>
        </div>
    </div>
    
    <!-- Add New Member Tab -->
    <div id="add-tab" class="tab-content">
        <div class="form-section">
            <h3 style="margin-bottom: 15px;">Personal Information</h3>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtFirstName">First Name</label>
                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName" 
                        ErrorMessage="First name is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="txtLastName">Last Name</label>
                    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName" 
                        ErrorMessage="Last name is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtEmail">Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" MaxLength="100" TextMode="Email"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                        ErrorMessage="Email is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" 
                        ErrorMessage="Invalid email format" ForeColor="Red" Display="Dynamic"
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                </div>
                <div class="form-group">
                    <label for="txtPhoneNumber">Phone Number</label>
                    <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="form-control" MaxLength="15"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPhoneNumber" runat="server" ControlToValidate="txtPhoneNumber" 
                        ErrorMessage="Phone number is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtDateOfBirth">Date of Birth</label>
                    <asp:TextBox ID="txtDateOfBirth" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDateOfBirth" runat="server" ControlToValidate="txtDateOfBirth" 
                        ErrorMessage="Date of birth is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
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
                        InitialValue="" ErrorMessage="Gender is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group" style="flex: 2;">
                    <label for="txtAddress">Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" MaxLength="255"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" 
                        ErrorMessage="Address is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            
            <h3 style="margin: 20px 0 15px;">Membership Information</h3>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtMemberCode">Member Code</label>
                    <asp:TextBox ID="txtMemberCode" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMemberCode" runat="server" ControlToValidate="txtMemberCode" 
                        ErrorMessage="Member code is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="ddlMembershipType">Membership Type</label>
                    <asp:DropDownList ID="ddlMembershipType" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">Select Type</asp:ListItem>
                        <asp:ListItem Value="Student">Student</asp:ListItem>
                        <asp:ListItem Value="Faculty">Faculty</asp:ListItem>
                        <asp:ListItem Value="Staff">Staff</asp:ListItem>
                        <asp:ListItem Value="External">External</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvMembershipType" runat="server" ControlToValidate="ddlMembershipType" 
                        InitialValue="" ErrorMessage="Membership type is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="txtMembershipStartDate">Membership Start Date</label>
                    <asp:TextBox ID="txtMembershipStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMembershipStartDate" runat="server" ControlToValidate="txtMembershipStartDate" 
                        ErrorMessage="Membership start date is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="txtMembershipEndDate">Membership End Date</label>
                    <asp:TextBox ID="txtMembershipEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMembershipEndDate" runat="server" ControlToValidate="txtMembershipEndDate" 
                        ErrorMessage="Membership end date is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="ddlStatus">Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                        <asp:ListItem Value="Active">Active</asp:ListItem>
                        <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
                        <asp:ListItem Value="Suspended">Suspended</asp:ListItem>
                        <asp:ListItem Value="Blacklisted">Blacklisted</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label for="txtMaxBooksAllowed">Max Books Allowed</label>
                    <asp:TextBox ID="txtMaxBooksAllowed" runat="server" CssClass="form-control" TextMode="Number">5</asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMaxBooksAllowed" runat="server" ControlToValidate="txtMaxBooksAllowed" 
                        ErrorMessage="Max books allowed is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group" style="flex: 2;">
                    <label for="txtNotes">Notes</label>
                    <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                </div>
            </div>
            
            <div class="form-row">
                <asp:Button ID="btnSave" runat="server" Text="Save Member" CssClass="btn-primary" OnClick="BtnSave_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-secondary" CausesValidation="false" OnClick="BtnCancel_Click" />
            </div>
        </div>
    </div>
    
    <!-- Statistics Tab -->
    <div id="stats-tab" class="tab-content">
        <div class="filter-row">
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblTotalMembers" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Total Members</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblActiveMembers" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Active Members</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblNewMembers" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">New Members (This Month)</div>
            </div>
            <div class="stats-card">
                <div class="stats-number">
                    <asp:Label ID="lblExpiringMembers" runat="server">0</asp:Label>
                </div>
                <div class="stats-label">Expiring Soon (Next 30 Days)</div>
            </div>
        </div>
        
        <div class="form-section">
            <h3 style="margin-bottom: 15px;">Members by Type</h3>
            <asp:Repeater ID="rptMembershipStats" runat="server">
                <ItemTemplate>
                    <div class="member-card">
                        <div class="member-header">
                            <div class="member-name"><%# Eval("MembershipType") %></div>
                            <div class="membership-badge membership-<%# Eval("MembershipType").ToString().ToLower() %>">
                                <%# Eval("MemberCount") %> Members
                            </div>
                        </div>
                        <div class="member-meta">
                            <div class="meta-item">
                                <i class="fas fa-percentage"></i>
                                <span><%# GetPercentage(Convert.ToInt32(Eval("MemberCount")), TotalMembers) %>% of Total</span>
                            </div>
                            <div class="meta-item">
                                <i class="fas fa-book"></i>
                                <span>Avg. <%# Eval("AvgBooksAllowed") %> Books Allowed</span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
    
    <!-- Member Details Modal -->
    <div id="memberModal" class="modal">
        <div class="modal-content">
            <span class="close">&times;</span>
            <h3 id="modalTitle">Member Details</h3>
            <div id="modalBody">
                <!-- Content will be populated dynamically -->
            </div>
        </div>
    </div>
    
    <!-- Hidden button for search postback -->
    <asp:Button ID="btnSearch" runat="server" CssClass="hidden" OnClick="BtnFilter_Click" />
    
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
            const modal = document.getElementById('memberModal');
            const closeBtn = document.querySelector('.close');
            
            closeBtn.addEventListener('click', function() {
                modal.style.display = 'none';
            });
            
            window.addEventListener('click', function(event) {
                if (event.target === modal) {
                    modal.style.display = 'none';
                }
            });
            
            // Search functionality
            const searchBox = document.getElementById('<%= txtSearch.ClientID %>');
            if (searchBox) {
                searchBox.addEventListener('keyup', function(event) {
                    if (event.key === 'Enter') {
                        __doPostBack('<%= btnSearch.UniqueID %>', '');
                    }
                });
            }
            
            // Check if we're in edit mode and switch to add tab
            const editMode = document.getElementById('<%= hfEditMode.ClientID %>');
            if (editMode && editMode.value === 'true') {
                document.querySelector('.tab[data-tab="add"]').click();
                document.querySelector('.form-section h3').textContent = 'Edit Member';
                document.getElementById('<%= btnSave.ClientID %>').textContent = 'Update Member';
            }
        });

        // Function to open modal with member details
        function openMemberModal(title, content) {
            document.getElementById('modalTitle').textContent = title;
            document.getElementById('modalBody').innerHTML = content;
            document.getElementById('memberModal').style.display = 'block';
        }
    </script>
</asp:Content>