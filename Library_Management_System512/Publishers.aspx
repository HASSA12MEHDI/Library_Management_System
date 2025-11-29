<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Publishers.aspx.cs" Inherits="Library_Management_System512.Publishers" %>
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
        
        .publisher-card {
            background: var(--surface);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: var(--shadow);
            display: flex;
            align-items: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .publisher-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        
        .publisher-logo {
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
        
        .publisher-info {
            flex: 1;
        }
        
        .publisher-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 5px;
            color: var(--text-primary);
        }
        
        .publisher-meta {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 10px;
        }
        
        .publisher-meta-item {
            display: flex;
            align-items: center;
            font-size: 14px;
            color: var(--text-secondary);
        }
        
        .publisher-meta-item i {
            margin-right: 5px;
            color: var(--primary);
        }
        
        .publisher-stats {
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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Publishers Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <div class="tab-container">
        <div class="tab-buttons">
            <button type="button" class="tab-button active" onclick="showTab('list-tab')">
                <i class="fas fa-building"></i> Publishers List
            </button>
            <button type="button" class="tab-button" onclick="showTab('add-tab')">
                <i class="fas fa-plus"></i> Add Publisher
            </button>
        </div>
        
        <!-- Publishers List Tab -->
        <div id="list-tab" class="tab-content active">
            <div class="form-section">
                <h3><i class="fas fa-search"></i> Search Publishers</h3>
                <div class="search-container">
                    <i class="fas fa-search search-icon"></i>
                    <asp:TextBox ID="txtSearchPublishers" runat="server" CssClass="search-input" placeholder="Search by name, email, or contact person..."></asp:TextBox>
                </div>
                
                <div class="btn-group">
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnClearSearch" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClearSearch_Click" />
                </div>
            </div>
            
            <div class="form-section">
                <h3><i class="fas fa-building"></i> Publishers</h3>
                <asp:Panel ID="pnlPublishersList" runat="server">
                    <asp:Repeater ID="rptPublishers" runat="server" OnItemCommand="rptPublishers_ItemCommand">
                        <ItemTemplate>
                            <div class="publisher-card">
                                <div class="publisher-logo">
                                    <%# Eval("PublisherName").ToString().Substring(0, 1).ToUpper() %>
                                </div>
                                <div class="publisher-info">
                                    <div class="publisher-name">
                                        <%# Eval("PublisherName") %>
                                    </div>
                                    <div class="publisher-meta">
                                        <div class="publisher-meta-item">
                                            <i class="fas fa-user"></i>
                                            <%# Eval("ContactPerson") %>
                                        </div>
                                        <div class="publisher-meta-item">
                                            <i class="fas fa-envelope"></i>
                                            <%# Eval("Email") %>
                                        </div>
                                        <div class="publisher-meta-item">
                                            <i class="fas fa-phone"></i>
                                            <%# Eval("PhoneNumber") %>
                                        </div>
                                        <div class="publisher-meta-item">
                                            <i class="fas fa-calendar"></i>
                                            Est: <%# Eval("EstablishedYear") %>
                                        </div>
                                    </div>
                                    <div class="publisher-stats">
                                        <div class="stat-item">
                                            <i class="fas fa-book"></i>
                                            <span id="bookCount-<%# Eval("PublisherID") %>">Loading...</span>
                                        </div>
                                        <div class="stat-item">
                                            <i class="fas fa-globe"></i>
                                            <a href="<%# Eval("Website") %>" target="_blank">Website</a>
                                        </div>
                                    </div>
                                    <div class="btn-group" style="margin-top: 15px;">
                                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditPublisher" CommandArgument='<%# Eval("PublisherID") %>' CssClass="btn btn-primary btn-sm">
                                            <i class="fas fa-edit"></i> Edit
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeletePublisher" CommandArgument='<%# Eval("PublisherID") %>' CssClass="btn btn-danger btn-sm"
                                            OnClientClick="return confirm('Are you sure you want to delete this publisher?');">
                                            <i class="fas fa-trash"></i> Delete
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </asp:Panel>
                
                <asp:Panel ID="pnlEmptyPublishers" runat="server" Visible="false" CssClass="empty-state">
                    <i class="fas fa-building"></i>
                    <h4>No publishers found</h4>
                    <p>Try adjusting your search criteria or add a new publisher.</p>
                </asp:Panel>
            </div>
        </div>
        
      <!-- Add Publisher Tab -->
<div id="add-tab" class="tab-content">
    <asp:HiddenField ID="hfPublisherID" runat="server" />
    <div class="form-section">
        <h3><i class="fas fa-building"></i> Add New Publisher</h3>
        <div class="form-group">
            <label for="txtPublisherName">Publisher Name</label>
            <asp:TextBox ID="txtPublisherName" runat="server" CssClass="form-control" placeholder="Enter publisher name"></asp:TextBox>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label for="txtContactPerson">Contact Person</label>
                <asp:TextBox ID="txtContactPerson" runat="server" CssClass="form-control" placeholder="Enter contact person name"></asp:TextBox>
            </div>
            <div class="form-group">
                <label for="txtEmail">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter email address"></asp:TextBox>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label for="txtPhoneNumber">Phone Number</label>
                <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="form-control" placeholder="Enter phone number"></asp:TextBox>
            </div>
            <div class="form-group">
                <label for="txtEstablishedYear">Established Year</label>
                <asp:TextBox ID="txtEstablishedYear" runat="server" CssClass="form-control" placeholder="Enter established year" TextMode="Number"></asp:TextBox>
            </div>
        </div>
        
        <div class="form-group">
            <label for="txtAddress">Address</label>
            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter address"></asp:TextBox>
        </div>
        
        <div class="form-group">
            <label for="txtWebsite">Website</label>
            <asp:TextBox ID="txtWebsite" runat="server" CssClass="form-control" placeholder="Enter website URL"></asp:TextBox>
        </div>
        
        <div class="btn-group">
            <asp:Button ID="btnSavePublisher" runat="server" Text="Save Publisher" CssClass="btn btn-success" OnClick="btnSavePublisher_Click" />
            <asp:Button ID="btnClearForm" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClearForm_Click" />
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
    
    <!-- Modal for publisher details -->
    <div id="publisherModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3 class="modal-title">Publisher Details</h3>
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

        function closeModal() {
            document.getElementById('publisherModal').style.display = 'none';
        }

        function showPublisherDetails(publisherId) {
            // This would typically make an AJAX call to get publisher details
            // For simplicity, we'll just show a message
            document.getElementById('modalTitle').textContent = 'Publisher Details';
            document.getElementById('modalBody').innerHTML = '<p>Loading publisher details...</p>';
            document.getElementById('publisherModal').style.display = 'block';

            // Make an AJAX call to get publisher details
            fetch('Publishers.aspx/GetPublisherDetails?publisherId=' + publisherId)
                .then(response => response.json())
                .then(data => {
                    // Populate modal with publisher details
                    let html = '<div class="publisher-card" style="margin-bottom: 20px;">';
                    html += '<div class="publisher-logo">' + data.publisherName.charAt(0) + '</div>';
                    html += '<div class="publisher-info">';
                    html += '<div class="publisher-name">' + data.publisherName + '</div>';
                    html += '<div class="publisher-meta">';
                    html += '<div class="publisher-meta-item"><i class="fas fa-user"></i> ' + data.contactPerson + '</div>';
                    html += '<div class="publisher-meta-item"><i class="fas fa-envelope"></i> ' + data.email + '</div>';
                    html += '<div class="publisher-meta-item"><i class="fas fa-phone"></i> ' + data.phoneNumber + '</div>';
                    html += '<div class="publisher-meta-item"><i class="fas fa-calendar"></i> Est: ' + data.establishedYear + '</div>';
                    html += '</div>';
                    html += '<div class="publisher-meta-item"><i class="fas fa-map-marker-alt"></i> ' + data.address + '</div>';
                    html += '<div class="publisher-stats">';
                    html += '<div class="stat-item"><i class="fas fa-book"></i> ' + data.bookCount + ' Books</div>';
                    html += '<div class="stat-item"><i class="fas fa-globe"></i> <a href="' + data.website + '" target="_blank">Website</a></div>';
                    html += '</div>';
                    html += '</div>';
                    html += '</div>';

                    document.getElementById('modalBody').innerHTML = html;
                })
                .catch(error => {
                    document.getElementById('modalBody').innerHTML = '<p>Error loading publisher details: ' + error.message + '</p>';
                });
        }

        // Function to load book counts for all publishers
        function loadBookCounts() {
            const publisherIds = [];

            // Collect all publisher IDs from page
            const publisherElements = document.querySelectorAll('[id^="bookCount-"]');
            publisherElements.forEach(element => {
                const id = element.id.replace('bookCount-', '');
                publisherIds.push(id);
            });

            // Make an AJAX call to get book counts for all publishers
            fetch('Publishers.aspx/GetBookCounts', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify({ publisherIds: publisherIds })
            })
                .then(response => response.json())
                .then(data => {
                    // Update book count for each publisher
                    data.forEach(item => {
                        const element = document.getElementById('bookCount-' + item.publisherId);
                        if (element) {
                            element.textContent = item.bookCount + ' Books';
                        }
                    });
                })
                .catch(error => {
                    console.error('Error loading book counts:', error);
                });
        }

        // Load book counts when page loads
        document.addEventListener('DOMContentLoaded', loadBookCounts);
    </script>
</asp:Content>