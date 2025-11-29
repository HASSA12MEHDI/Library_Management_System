<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Library_Management_System512.Profile" MasterPageFile="~/Site1.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-container {
            max-width: 900px;
            margin: 0 auto;
        }

        .profile-header {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
            padding: 30px;
            border-radius: 15px 15px 0 0;
            text-align: center;
        }

        .profile-header h1 {
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .profile-header p {
            opacity: 0.9;
            font-size: 16px;
        }

        .profile-body {
            background: white;
            padding: 30px;
            border-radius: 0 0 15px 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .profile-sidebar {
            background: #f8fafc;
            padding: 25px;
            border-radius: 10px;
            text-align: center;
        }

        .profile-avatar-large {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            margin: 0 auto 20px;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 36px;
            font-weight: 600;
            border: 5px solid white;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            background-size: cover;
            background-position: center;
        }

        .profile-avatar-large.has-image {
            background: transparent !important;
        }

        .profile-avatar-large img {
            width: 100%;
            height: 100%;
            border-radius: 50%;
            object-fit: cover;
        }

        .profile-stats {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin: 20px 0;
        }

        .stat-item {
            background: white;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }

        .stat-value {
            font-size: 20px;
            font-weight: 700;
            color: #2563eb;
            display: block;
        }

        .stat-label {
            font-size: 12px;
            color: #6b7280;
            margin-top: 5px;
        }

        .profile-content {
            padding: 0 25px;
        }

        .section-title {
            font-size: 18px;
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #e2e8f0;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #374151;
            font-size: 14px;
        }

        .form-control {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e5e7eb;
            border-radius: 8px;
            font-size: 14px;
            transition: border-color 0.3s ease;
            background: white;
        }

        .form-control:focus {
            outline: none;
            border-color: #2563eb;
        }

        .form-control[readonly] {
            background: #f8fafc;
            color: #6b7280;
        }

        .btn-primary {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, #1d4ed8, #1e40af);
            transform: translateY(-1px);
        }

        .btn-secondary {
            background: #6b7280;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-secondary:hover {
            background: #4b5563;
        }

        .alert {
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .alert-success {
            background: #f0fdf4;
            color: #16a34a;
            border: 1px solid #bbf7d0;
        }

        .alert-error {
            background: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
        }

        .tab-container {
            margin-top: 30px;
        }

        .tab-nav {
            display: flex;
            border-bottom: 2px solid #e2e8f0;
            margin-bottom: 20px;
        }

        .tab-link {
            padding: 12px 24px;
            background: none;
            border: none;
            font-size: 14px;
            font-weight: 500;
            color: #6b7280;
            cursor: pointer;
            transition: all 0.3s ease;
            border-bottom: 2px solid transparent;
            margin-bottom: -2px;
        }

        .tab-link.active {
            color: #2563eb;
            border-bottom-color: #2563eb;
        }

        .tab-content {
            display: none;
        }

        .tab-content.active {
            display: block;
        }

        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        @media (max-width: 768px) {
            .info-grid {
                grid-template-columns: 1fr;
            }
            
            .profile-stats {
                grid-template-columns: 1fr;
            }
            
            .profile-content {
                padding: 0;
                margin-top: 20px;
            }
        }

        .upload-container {
            text-align: center;
            margin-top: 15px;
        }

        .file-upload {
            display: none;
        }

        .upload-label {
            display: inline-block;
            padding: 8px 16px;
            background: #e5e7eb;
            color: #374151;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            transition: background 0.3s ease;
        }

        .upload-label:hover {
            background: #d1d5db;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="mainContent" runat="server">
    <div class="profile-container">
        <div class="profile-header">
            <h1>My Profile</h1>
            <p>Manage your account information and settings</p>
        </div>

        <div class="profile-body">
            <!-- Alert Messages -->
            <asp:Panel ID="pnlAlert" runat="server" CssClass="alert" Visible="false">
                <asp:Label ID="lblAlertMessage" runat="server" Text=""></asp:Label>
            </asp:Panel>

            <div class="row">
                <div class="col-md-4">
                    <div class="profile-sidebar">
                        <div class="profile-avatar-large" id="profileAvatarLarge" runat="server">
                            <!-- Profile picture will be injected here -->
                        </div>
                        
                        <h3 id="lblProfileName" runat="server" style="font-weight: 600; margin-bottom: 5px;">John Doe</h3>
                        <p id="lblProfilePosition" runat="server" style="color: #6b7280; margin-bottom: 20px;">Administrator</p>
                        
                        <div class="profile-stats">
                            <div class="stat-item">
                                <span class="stat-value" id="lblMemberSince" runat="server">2024</span>
                                <span class="stat-label">Member Since</span>
                            </div>
                            <div class="stat-item">
                                <span class="stat-value" id="lblStaffCode" runat="server">STF001</span>
                                <span class="stat-label">Staff Code</span>
                            </div>
                        </div>

                        <div class="upload-container">
                            <asp:FileUpload ID="fileProfilePicture" runat="server" CssClass="file-upload" 
                                accept=".jpg,.jpeg,.png,.gif" onchange="previewImage(this)" />
                            <label for="<%= fileProfilePicture.ClientID %>" class="upload-label">
                                <i class="fas fa-camera"></i> Change Photo
                            </label>
                            <asp:Button ID="btnUploadPhoto" runat="server" Text="Upload" CssClass="btn-secondary" 
                                style="margin-top: 10px; width: 100%;" OnClick="btnUploadPhoto_Click" />
                        </div>
                    </div>
                </div>

                <div class="col-md-8">
                    <div class="profile-content">
                        <!-- Tab Navigation -->
                        <div class="tab-nav">
                            <button type="button" class="tab-link active" onclick="showTab('personal')">Personal Info</button>
                            <button type="button" class="tab-link" onclick="showTab('account')">Account Settings</button>
                            <button type="button" class="tab-link" onclick="showTab('security')">Security</button>
                        </div>

                        <!-- Personal Information Tab -->
                        <div id="personalTab" class="tab-content active">
                            <h3 class="section-title">Personal Information</h3>
                            
                            <div class="info-grid">
                                <div class="form-group">
                                    <label class="form-label">First Name</label>
                                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Last Name</label>
                                    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" />
                                </div>
                            </div>

                            <div class="info-grid">
                                <div class="form-group">
                                    <label class="form-label">Email Address</label>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Phone Number</label>
                                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" />
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label">Address</label>
                                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                            </div>

                            <div class="info-grid">
                                <div class="form-group">
                                    <label class="form-label">Date of Birth</label>
                                    <asp:TextBox ID="txtDateOfBirth" runat="server" CssClass="form-control" TextMode="Date" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Gender</label>
                                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                                        <asp:ListItem Value="">Select Gender</asp:ListItem>
                                        <asp:ListItem Value="Male">Male</asp:ListItem>
                                        <asp:ListItem Value="Female">Female</asp:ListItem>
                                        <asp:ListItem Value="Other">Other</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <asp:Button ID="btnUpdatePersonal" runat="server" Text="Update Personal Information" 
                                CssClass="btn-primary" OnClick="btnUpdatePersonal_Click" />
                        </div>

                        <!-- Account Settings Tab -->
                        <div id="accountTab" class="tab-content">
                            <h3 class="section-title">Account Settings</h3>
                            
                            <div class="info-grid">
                                <div class="form-group">
                                    <label class="form-label">Username</label>
                                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Staff Code</label>
                                    <asp:TextBox ID="txtStaffCode" runat="server" CssClass="form-control" ReadOnly="true" />
                                </div>
                            </div>

                            <div class="info-grid">
                                <div class="form-group">
                                    <label class="form-label">Position</label>
                                    <asp:TextBox ID="txtPosition" runat="server" CssClass="form-control" ReadOnly="true" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Department</label>
                                    <asp:TextBox ID="txtDepartment" runat="server" CssClass="form-control" ReadOnly="true" />
                                </div>
                            </div>

                            <div class="info-grid">
                                <div class="form-group">
                                    <label class="form-label">Hire Date</label>
                                    <asp:TextBox ID="txtHireDate" runat="server" CssClass="form-control" ReadOnly="true" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Status</label>
                                    <asp:TextBox ID="txtStatus" runat="server" CssClass="form-control" ReadOnly="true" />
                                </div>
                            </div>

                            <asp:Button ID="btnUpdateAccount" runat="server" Text="Update Account Information" 
                                CssClass="btn-primary" OnClick="btnUpdateAccount_Click" />
                        </div>

                        <!-- Security Tab -->
                        <div id="securityTab" class="tab-content">
                            <h3 class="section-title">Security Settings</h3>
                            
                            <div class="form-group">
                                <label class="form-label">Current Password</label>
                                <asp:TextBox ID="txtCurrentPassword" runat="server" CssClass="form-control" TextMode="Password" />
                            </div>

                            <div class="form-group">
                                <label class="form-label">New Password</label>
                                <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password" />
                            </div>

                            <div class="form-group">
                                <label class="form-label">Confirm New Password</label>
                                <asp:TextBox ID="txtConfirmNewPassword" runat="server" CssClass="form-control" TextMode="Password" />
                                <asp:CompareValidator ID="cvPasswords" runat="server" 
                                    ControlToValidate="txtConfirmNewPassword" 
                                    ControlToCompare="txtNewPassword"
                                    Operator="Equal"
                                    ErrorMessage="Passwords do not match" 
                                    ForeColor="#dc2626"
                                    Display="Dynamic" />
                            </div>

                            <div class="form-group">
                                <asp:CheckBox ID="chkLogoutOtherDevices" runat="server" />
                                <label>Log out from all other devices after password change</label>
                            </div>

                            <asp:Button ID="btnChangePassword" runat="server" Text="Change Password" 
                                CssClass="btn-primary" OnClick="btnChangePassword_Click" />

                            <div style="margin-top: 30px; padding-top: 20px; border-top: 1px solid #e5e7eb;">
                                <h4 style="color: #dc2626; margin-bottom: 15px;">Danger Zone</h4>
                                <p style="color: #6b7280; margin-bottom: 15px;">
                                    Once you delete your account, there is no going back. Please be certain.
                                </p>
                                <asp:Button ID="btnDeactivate" runat="server" Text="Deactivate Account" 
                                    CssClass="btn-secondary" OnClick="btnDeactivate_Click" 
                                    OnClientClick="return confirm('Are you sure you want to deactivate your account?');" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function showTab(tabName) {
            // Hide all tabs
            document.querySelectorAll('.tab-content').forEach(function(tab) {
                tab.classList.remove('active');
            });
            document.querySelectorAll('.tab-link').forEach(function(link) {
                link.classList.remove('active');
            });

            // Show selected tab
            document.getElementById(tabName + 'Tab').classList.add('active');
            event.currentTarget.classList.add('active');
        }

        function previewImage(input) {
            if (input.files && input.files[0]) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    const avatar = document.getElementById('<%= profileAvatarLarge.ClientID %>');
                    avatar.innerHTML = '<img src="' + e.target.result + '" alt="Profile Picture" />';
                    avatar.classList.add('has-image');
                }
                reader.readAsDataURL(input.files[0]);
            }
        }

        function showAlert(message, type) {
            const alert = document.getElementById('<%= pnlAlert.ClientID %>');
            const alertMessage = document.getElementById('<%= lblAlertMessage.ClientID %>');
            
            alert.className = 'alert alert-' + type;
            alertMessage.innerHTML = message;
            alert.style.display = 'block';
            
            // Scroll to top
            window.scrollTo(0, 0);
        }
    </script>
</asp:Content>