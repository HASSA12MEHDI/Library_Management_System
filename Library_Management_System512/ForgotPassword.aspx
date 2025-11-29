<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="Library_Management_System512.ForgotPassword" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Forgot Password - Library Management System</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .password-container { width: 100%; max-width: 500px; background: white; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); overflow: hidden; }
        .password-header { background: linear-gradient(135deg, #2563eb, #1d4ed8); color: white; padding: 30px; text-align: center; }
        .password-header h1 { font-size: 24px; font-weight: 600; margin-bottom: 8px; }
        .password-header p { opacity: 0.9; font-size: 14px; }
        .password-body { padding: 30px; }
        .form-group { margin-bottom: 20px; }
        .form-label { display: block; margin-bottom: 8px; font-weight: 500; color: #374151; font-size: 14px; }
        .form-control { width: 100%; padding: 12px 16px; border: 2px solid #e5e7eb; border-radius: 8px; font-size: 14px; transition: border-color 0.3s ease; background: white; }
        .form-control:focus { outline: none; border-color: #2563eb; }
        .btn-primary { background: linear-gradient(135deg, #2563eb, #1d4ed8); color: white; border: none; padding: 12px 24px; border-radius: 8px; font-size: 16px; font-weight: 600; cursor: pointer; transition: all 0.3s ease; width: 100%; }
        .btn-primary:hover { background: linear-gradient(135deg, #1d4ed8, #1e40af); transform: translateY(-1px); }
        .btn-secondary { background: #6b7280; color: white; border: none; padding: 12px 24px; border-radius: 8px; font-size: 14px; font-weight: 500; cursor: pointer; transition: all 0.3s ease; text-decoration: none; display: inline-block; text-align: center; }
        .btn-secondary:hover { background: #4b5563; }
        .alert { padding: 12px 16px; border-radius: 8px; margin-bottom: 20px; font-size: 14px; }
        .alert-success { background: #f0fdf4; color: #16a34a; border: 1px solid #bbf7d0; }
        .alert-error { background: #fef2f2; color: #dc2626; border: 1px solid #fecaca; }
        .alert-info { background: #f0f9ff; color: #0369a1; border: 1px solid #bae6fd; }
        .step-indicator { display: flex; justify-content: space-between; margin-bottom: 30px; position: relative; }
        .step-indicator::before { content: ''; position: absolute; top: 15px; left: 0; right: 0; height: 2px; background: #e5e7eb; z-index: 1; }
        .step { display: flex; flex-direction: column; align-items: center; position: relative; z-index: 2; }
        .step-number { width: 30px; height: 30px; border-radius: 50%; background: #e5e7eb; color: #6b7280; display: flex; align-items: center; justify-content: center; font-weight: 600; font-size: 14px; margin-bottom: 8px; }
        .step.active .step-number { background: #2563eb; color: white; }
        .step.completed .step-number { background: #10b981; color: white; }
        .step-label { font-size: 12px; color: #6b7280; font-weight: 500; }
        .step.active .step-label { color: #2563eb; }
        .step-content { display: none; }
        .step-content.active { display: block; }
        .user-info { background: #f8fafc; padding: 15px; border-radius: 8px; margin-bottom: 20px; }
        .user-info-item { display: flex; margin-bottom: 8px; }
        .user-info-label { font-weight: 500; color: #374151; min-width: 100px; }
        .user-info-value { color: #6b7280; }
        .hidden { display: none !important; }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        
        <div class="password-container">
            <div class="password-header">
                <h1>Reset Your Password</h1>
                <p>Follow the steps to reset your account password</p>
            </div>
            
            <div class="password-body">
                <!-- Debug Label -->
                <asp:Label ID="lblDebug" runat="server" Text="" ForeColor="Red" Font-Bold="true" CssClass="hidden"></asp:Label>

                <!-- Alert Panel -->
                <asp:Panel ID="pnlAlert" runat="server" CssClass="alert" Visible="false">
                    <asp:Label ID="lblAlertMessage" runat="server" Text=""></asp:Label>
                </asp:Panel>

                <!-- Step Indicator -->
                <div class="step-indicator">
                    <div class="step active" id="step1Indicator">
                        <div class="step-number">1</div>
                        <div class="step-label">Verify Identity</div>
                    </div>
                    <div class="step" id="step2Indicator">
                        <div class="step-number">2</div>
                        <div class="step-label">Reset Password</div>
                    </div>
                    <div class="step" id="step3Indicator">
                        <div class="step-number">3</div>
                        <div class="step-label">Complete</div>
                    </div>
                </div>

                <!-- Step 1: Verify Identity -->
                <div class="step-content active" id="stepContent1">
                    <div class="alert alert-info">
                        <i class="fas fa-info-circle"></i> Enter your username or email address to find your account.
                    </div>
                    <div class="form-group">
                        <label class="form-label">Username or Email</label>
                        <asp:TextBox ID="txtUsernameEmail" runat="server" CssClass="form-control" placeholder="Enter your username or email address" />
                    </div>
                    <asp:Button ID="btnVerify" runat="server" Text="Find My Account" CssClass="btn-primary" OnClick="btnVerify_Click" />
                    <div style="text-align: center; margin-top: 15px;">
                        <asp:Button ID="btnBackToLogin" runat="server" Text="Back to Login" CssClass="btn-secondary" OnClick="btnBackToLogin_Click" CausesValidation="false" />
                    </div>
                </div>

                <!-- Step 2: Reset Password -->
                <div class="step-content" id="stepContent2">
                    <div class="user-info" id="userInfoBox" runat="server">
                        <div class="user-info-item">
                            <span class="user-info-label">Name:</span>
                            <span class="user-info-value" id="lblUserName" runat="server"></span>
                        </div>
                        <div class="user-info-item">
                            <span class="user-info-label">Position:</span>
                            <span class="user-info-value" id="lblUserPosition" runat="server"></span>
                        </div>
                        <div class="user-info-item">
                            <span class="user-info-label">Email:</span>
                            <span class="user-info-value" id="lblUserEmail" runat="server"></span>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label">New Password</label>
                        <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter new password" />
                    </div>
                    <div class="form-group">
                        <label class="form-label">Confirm New Password</label>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Confirm new password" />
                    </div>
                    <asp:Button ID="btnResetPassword" runat="server" Text="Reset Password" CssClass="btn-primary" OnClick="btnResetPassword_Click" />
                </div>

                <!-- Step 3: Complete -->
                <div class="step-content" id="stepContent3">
                    <div style="text-align: center; padding: 20px 0;">
                        <div style="font-size: 48px; color: #10b981; margin-bottom: 20px;">
                            <i class="fas fa-check-circle"></i>
                        </div>
                        <h3 style="color: #059669; margin-bottom: 10px;">Password Reset Successful!</h3>
                        <p style="color: #6b7280; margin-bottom: 30px;">
                            Your password has been successfully reset. You can now login with your new password.
                        </p>
                        <div class="user-info">
                            <div class="user-info-item">
                                <span class="user-info-label">Username:</span>
                                <span class="user-info-value" id="lblFinalUsername" runat="server"></span>
                            </div>
                            <div class="user-info-item">
                                <span class="user-info-label">New Password:</span>
                                <span class="user-info-value">••••••••</span>
                            </div>
                        </div>
                        <div style="margin-top: 30px;">
                            <asp:Button ID="btnGoToLogin" runat="server" Text="Go to Login" CssClass="btn-primary" OnClick="btnGoToLogin_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        function goToStep(stepNumber) {
            console.log('Going to step: ' + stepNumber);

            // Hide all steps
            document.getElementById('stepContent1').classList.remove('active');
            document.getElementById('stepContent2').classList.remove('active');
            document.getElementById('stepContent3').classList.remove('active');

            // Reset all indicators
            document.getElementById('step1Indicator').className = 'step';
            document.getElementById('step2Indicator').className = 'step';
            document.getElementById('step3Indicator').className = 'step';

            // Show current step
            document.getElementById('stepContent' + stepNumber).classList.add('active');
            document.getElementById('step' + stepNumber + 'Indicator').className = 'step active';

            // Mark previous steps as completed
            for (var i = 1; i < stepNumber; i++) {
                document.getElementById('step' + i + 'Indicator').className = 'step completed';
            }
        }

        // Page load pe step 1 show karo
        window.onload = function () {
            goToStep(1);
        };
    </script>
</body>
</html>