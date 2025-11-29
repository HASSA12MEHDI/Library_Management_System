<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Authors.aspx.cs" Inherits="Library_Management_System512.Authors" %>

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

        .author-card {
            background: var(--surface);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: var(--shadow);
            display: flex;
            align-items: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

            .author-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            }

        .author-avatar {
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

        .author-info {
            flex: 1;
        }

        .author-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 5px;
            color: var(--text-primary);
        }

        .author-meta {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 10px;
        }

        .author-meta-item {
            display: flex;
            align-items: center;
            font-size: 14px;
            color: var(--text-secondary);
        }

            .author-meta-item i {
                margin-right: 5px;
                color: var(--primary);
            }

        .author-bio {
            color: var(--text-secondary);
            line-height: 1.5;
            max-height: 60px;
            overflow: hidden;
            position: relative;
        }

            .author-bio.expanded {
                max-height: none;
            }

        .bio-toggle {
            position: absolute;
            bottom: 0;
            right: 0;
            background: var(--primary);
            color: white;
            border: none;
            padding: 4px 8px;
            font-size: 12px;
            cursor: pointer;
            border-radius: 4px 0 0 4px 4px;
        }

        .author-stats {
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
    Authors Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <div class="tab-container">
        <div class="tab-buttons">
            <button type="button" class="tab-button active" onclick="showTab('list-tab')">
                <i class="fas fa-users"></i>Authors List
            </button>
            <button type="button" class="tab-button" onclick="showTab('add-tab')">
                <i class="fas fa-plus"></i>Add Author
            </button>
        </div>

        <!-- Authors List Tab -->
        <div id="list-tab" class="tab-content active">
            <div class="form-section">
                <h3><i class="fas fa-search"></i>Search Authors</h3>
                <div class="search-container">
                    <i class="fas fa-search search-icon"></i>
                    <asp:TextBox ID="txtSearchAuthors" runat="server" CssClass="search-input" placeholder="Search by name, email, or nationality..."></asp:TextBox>
                </div>

                <div class="btn-group">
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnClearSearch" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClearSearch_Click" />
                </div>
            </div>

            <div class="form-section">
                <h3><i class="fas fa-users"></i>Authors</h3>
                <asp:Panel ID="pnlAuthorsList" runat="server">
                    <asp:Repeater ID="rptAuthors" runat="server" OnItemCommand="rptAuthors_ItemCommand">
                        <itemtemplate>
                            <div class="author-card">
                                <div class="author-avatar">
                                    <%# Eval("FirstName").ToString().Substring(0, 1).ToUpper() %><%# Eval("LastName").ToString().Substring(0, 1).ToUpper() %>
                                </div>
                                <div class="author-info">
                                    <div class="author-name">
                                        <%# Eval("FirstName") %> <%# Eval("LastName") %>
                                    </div>
                                    <div class="author-meta">
                                        <div class="author-meta-item">
                                            <i class="fas fa-envelope"></i>
                                            <%# Eval("Email") %>
                                        </div>
                                        <div class="author-meta-item">
                                            <i class="fas fa-globe"></i>
                                            <%# Eval("Nationality") %>
                                        </div>
                                        <div class="author-meta-item">
                                            <i class="fas fa-calendar"></i>
                                            Born: <%# Convert.ToDateTime(Eval("DateOfBirth")).ToString("dd MMM yyyy") %>
                                        </div>
                                    </div>
                                    <div class="author-bio" id="bio-<%# Eval("AuthorID") %>">
                                        <%# Eval("Biography") %>
                                    </div>
                                    <button class="bio-toggle" onclick="toggleBio('bio-<%# Eval("AuthorID") %>')">
                                        Read More
                                    </button>
                                    <div class="author-stats">
                                        <div class="stat-item">
                                            <i class="fas fa-book"></i>
                                            <span id="bookCount-<%# Eval("AuthorID") %>">Loading...</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </itemtemplate>
                    </asp:Repeater>
                </asp:Panel>

                <asp:Panel ID="pnlEmptyAuthors" runat="server" Visible="false" CssClass="empty-state">
                    <i class="fas fa-users"></i>
                    <h4>No authors found</h4>
                    <p>Try adjusting your search criteria or add a new author.</p>
                </asp:Panel>
            </div>
        </div>

        <!-- Add Author Tab -->
        <div id="add-tab" class="tab-content">
            <div class="form-section">
                <h3><i class="fas fa-user-plus"></i>Add New Author</h3>
                <div class="form-row">
                    <div class="form-group">
                        <label for="txtFirstName">First Name</label>
                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" placeholder="Enter first name"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtLastName">Last Name</label>
                        <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" placeholder="Enter last name"></asp:TextBox>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="txtEmail">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter email address"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtNationality">Nationality</label>
                        <asp:TextBox ID="txtNationality" runat="server" CssClass="form-control" placeholder="Enter nationality"></asp:TextBox>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="txtDateOfBirth">Date of Birth</label>
                        <asp:TextBox ID="txtDateOfBirth" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtDateOfDeath">Date of Death (Optional)</label>
                        <asp:TextBox ID="txtDateOfDeath" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                </div>

                <div class="form-group">
                    <label for="txtBiography">Biography</label>
                    <asp:TextBox ID="txtBiography" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" placeholder="Enter biography"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label for="txtWebsite">Website</label>
                    <asp:TextBox ID="txtWebsite" runat="server" CssClass="form-control" placeholder="Enter website URL"></asp:TextBox>
                </div>

                <div class="btn-group">
                    <asp:Button ID="btnSaveAuthor" runat="server" Text="Save Author" CssClass="btn btn-success" OnClick="btnSaveAuthor_Click" />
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

    <!-- Modal for author details -->
    <div id="authorModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3 class="modal-title">Author Details</h3>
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

        function toggleBio(bioId) {
            const bio = document.getElementById(bioId);
            const button = bio.nextElementSibling;

            if (bio.classList.contains('expanded')) {
                bio.classList.remove('expanded');
                button.textContent = 'Read More';
            } else {
                bio.classList.add('expanded');
                button.textContent = 'Read Less';
            }
        }

        function closeModal() {
            document.getElementById('authorModal').style.display = 'none';
        }

        function showAuthorDetails(authorId) {
            // This would typically make an AJAX call to get author details
            // For simplicity, we'll just show a message
            document.getElementById('modalTitle').textContent = 'Author Details';
            document.getElementById('modalBody').innerHTML = '<p>Loading author details...</p>';
            document.getElementById('authorModal').style.display = 'block';

            // Make an AJAX call to get author details
            fetch('Authors.aspx/GetAuthorDetails?authorId=' + authorId)
                .then(response => response.json())
                .then(data => {
                    // Populate modal with author details
                    let html = '<div class="author-card" style="margin-bottom: 20px;">';
                    html += '<div class="author-avatar">' + data.firstName.charAt(0) + data.lastName.charAt(0) + '</div>';
                    html += '<div class="author-info">';
                    html += '<div class="author-name">' + data.firstName + ' ' + data.lastName + '</div>';
                    html += '<div class="author-meta">';
                    html += '<div class="author-meta-item"><i class="fas fa-envelope"></i> ' + data.email + '</div>';
                    html += '<div class="author-meta-item"><i class="fas fa-globe"></i> ' + data.nationality + '</div>';
                    html += '<div class="author-meta-item"><i class="fas fa-calendar"></i> Born: ' + new Date(data.dateOfBirth).toLocaleDateString() + '</div>';
                    if (data.dateOfDeath) {
                        html += '<div class="author-meta-item"><i class="fas fa-cross"></i> Died: ' + new Date(data.dateOfDeath).toLocaleDateString() + '</div>';
                    }
                    html += '</div>';
                    html += '<div class="author-bio">' + data.biography + '</div>';
                    html += '<div class="author-stats">';
                    html += '<div class="stat-item"><i class="fas fa-book"></i> ' + data.bookCount + ' Books</div>';
                    html += '<div class="stat-item"><i class="fas fa-globe"></i> <a href="' + data.website + '" target="_blank">Website</a></div>';
                    html += '</div>';
                    html += '</div>';
                    html += '</div>';

                    document.getElementById('modalBody').innerHTML = html;
                })
                .catch(error => {
                    document.getElementById('modalBody').innerHTML = '<p>Error loading author details: ' + error.message + '</p>';
                });
        }

        // Function to load book counts for all authors
        function loadBookCounts() {
            const authorIds = [];

            // Collect all author IDs from the page
            const authorElements = document.querySelectorAll('[id^="bookCount-"]');
            authorElements.forEach(element => {
                const id = element.id.replace('bookCount-', '');
                authorIds.push(id);
            });

            // Make an AJAX call to get book counts for all authors
            fetch('Authors.aspx/GetBookCounts', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify({ authorIds: authorIds })
            })
                .then(response => response.json())
                .then(data => {
                    // Update book count for each author
                    data.forEach(item => {
                        const element = document.getElementById('bookCount-' + item.authorId);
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
