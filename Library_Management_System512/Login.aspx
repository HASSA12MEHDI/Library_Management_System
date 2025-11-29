<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Library_Management_System512.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Library Management System - Login</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    
    <!-- Google Fonts for a modern look -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        /* --- Basic Reset & Global Styles --- */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            /* Modern, vibrant background with animation */
            background: linear-gradient(-45deg, #ee7752, #e73c7e, #23a6d5, #23d5ab);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            font-family: 'Poppins', sans-serif; /* Modern font */
            /* YE SCROLLING KARNE KE LIYE ZAROORI HAI */
            display: flex;
            justify-content: center; /* HORIZONTALLY CENTER KARTA HAI */
            align-items: flex-start; /* VERTICALLY TOP SE START KARTA HAI */
            min-height: 100vh;
            overflow-y: auto; /* VERTICAL SCROLLING ENABLE KARTA HAI */
            padding: 20px 0; /* THORA TOP SPACE DETA HAI */
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* --- Animated Background Circles --- */
        .bg-circle {
            position: absolute;
            border-radius: 50%;
            filter: blur(40px);
            opacity: 0.7;
            animation: float 20s infinite ease-in-out;
        }
        .circle1 {
            width: 300px;
            height: 300px;
            background-color: rgba(243, 63, 128, 0.6);
            top: -150px;
            right: -150px;
        }
        .circle2 {
            width: 200px;
            height: 200px;
            background-color: rgba(0, 123, 255, 0.6);
            bottom: -100px;
            left: -100px;
            animation-duration: 25s;
        }
        .circle3 {
            width: 250px;
            height: 250px;
            background-color: rgba(255, 184, 0, 0.6);
            top: 50%;
            left: 50%;
            animation-duration: 30s;
        }

        @keyframes float {
            0%, 100% { transform: translate(0, 0) scale(1); }
            33% { transform: translate(30px, -30px) scale(1.1); }
            66% { transform: translate(-20px, 20px) scale(0.9); }
        }

        /* --- Main Container --- */
        .login-container {
            width: 100%;
            max-width: 800px;
            padding: 20px;
            z-index: 1;
            /* YE FORM KO VERTICALLY CENTER KAREGA */
            margin: 20px auto;
        }

        /* --- Login Card (Glassmorphism Effect) --- */
        .login-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border-radius: 20px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
            overflow: hidden;
            transition: transform 0.3s ease;
            padding: 60px 0;
        }
        .login-card:hover {
            transform: translateY(-5px);
        }

        .login-header {
            text-align: center;
            padding: 40px 100px 20px 100px;
        }

        .login-header h1 {
            font-size: 36px;
            font-weight: 700;
            color: #ffffff;
            margin-bottom: 5px;
        }

        .login-header p {
            color: rgba(255, 255, 255, 0.8);
            font-size: 16px;
        }

        .login-body {
            padding: 30px 100px 40px 100px;
        }

        /* --- Form Elements --- */
        .form-group {
            margin-bottom: 30px;
        }

        .form-label {
            display: block;
            margin-bottom: 12px;
            font-weight: 500;
            color: #ffffff;
            font-size: 16px;
            text-align: left;
        }

        .form-control {
            width: 100%;
            padding: 18px 20px 18px 55px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.1);
            color: #ffffff;
            height: 55px;
            text-align: left;
        }
        .form-control::placeholder {
            color: rgba(255, 255, 255, 0.6);
        }
        .form-control:focus {
            outline: none;
            border-color: #f093fb;
            background: rgba(255, 255, 255, 0.2);
            box-shadow: 0 0 0 3px rgba(240, 147, 251, 0.4);
        }

        .input-with-icon {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(255, 255, 255, 0.7);
            font-size: 18px;
        }

        .remember-forgot {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 16px;
            color: #ffffff;
        }
        .remember-me input[type="checkbox"] {
            width: 18px;
            height: 18px;
            accent-color: #f093fb;
        }

        .forgot-link {
            color: #ffffff;
            text-decoration: none;
            font-size: 16px;
            font-weight: 500;
            background: none;
            border: none;
            cursor: pointer;
            padding: 0;
            transition: color 0.3s ease;
        }
        .forgot-link:hover {
            color: #f093fb;
        }

        /* --- Button --- */
        .btn-login {
            width: 100%;
            background: linear-gradient(45deg, #f093fb 0%, #f5576c 100%);
            color: white;
            border: none;
            padding: 18px;
            border-radius: 10px;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 25px;
            box-shadow: 0 4px 15px 0 rgba(245, 87, 108, 0.4);
        }
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px 0 rgba(245, 87, 108, 0.6);
        }

        .login-footer {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.2);
        }

        .footer-text {
            color: rgba(255, 255, 255, 0.7);
            font-size: 14px;
        }
        .footer-text a {
            color: #f093fb;
            text-decoration: none;
            font-weight: 500;
        }
        .footer-text a:hover {
            text-decoration: underline;
        }

        /* --- Alert Styling --- */
        .alert {
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 15px;
            display: none;
            border: 1px solid transparent;
            text-align: left;
        }
        .alert-error {
            background: rgba(239, 68, 68, 0.2);
            color: #fca5a5;
            border-color: rgba(239, 68, 68, 0.5);
        }
        .alert-success {
            background: rgba(34, 197, 94, 0.2);
            color: #86efac;
            border-color: rgba(34, 197, 94, 0.5);
        }

        /* --- Password Toggle --- */
        .password-toggle {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: rgba(255, 255, 255, 0.7);
            cursor: pointer;
            font-size: 16px;
        }

        /* --- Logo --- */
        .system-logo {
            text-align: center;
            margin-bottom: 30px;
        }
        .logo-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(45deg, #f093fb 0%, #f5576c 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            color: white;
            font-size: 32px;
            box-shadow: 0 5px 15px rgba(240, 147, 251, 0.4);
        }
        .logo-text {
            font-size: 24px;
            font-weight: 700;
            color: #ffffff;
            text-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
</head>
<body>
    <!-- Animated background elements -->
    <div class="bg-circle circle1"></div>
    <div class="bg-circle circle2"></div>
    <div class="bg-circle circle3"></div>

    <form id="form1" runat="server">
        <div class="login-container">
            <div class="system-logo">
                <div class="logo-icon">
                    <i class="fas fa-book-open"></i>
                </div>
                <div class="logo-text">Library System</div>
            </div>

            <div class="login-card">
                <div class="login-header">
                    <h1>Welcome Back</h1>
                    <p>Sign in to your account</p>
                </div>
                
                <div class="login-body">
                    <div id="alertMessage" runat="server" class="alert" style="display: none;"></div>
                    
                    <div class="form-group">
                        <label class="form-label">Username</label>
                        <div class="input-with-icon">
                            <i class="fas fa-user input-icon"></i>
                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" 
                                placeholder="Enter your username" />
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Password</label>
                        <div class="input-with-icon">
                            <i class="fas fa-lock input-icon"></i>
                            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" 
                                CssClass="form-control" placeholder="Enter your password" />
                            <button type="button" class="password-toggle" onclick="togglePassword()">
                                <i class="fas fa-eye"></i>
                            </button>
                        </div>
                    </div>
                    
                    <div class="remember-forgot">
                        <div class="remember-me">
                            <asp:CheckBox ID="chkRememberMe" runat="server" />
                            <label>Remember me</label>
                        </div>
                        
                        <asp:LinkButton ID="lnkForgotPassword" runat="server" CssClass="forgot-link" 
                            OnClick="lnkForgotPassword_Click">Forgot Password?</asp:LinkButton>
                    </div>
                    
                    <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn-login" 
                        OnClick="btnLogin_Click" />
                    
                    <div class="login-footer">
                        <p class="footer-text">
                            Need help? Contact 
                            <a href="mailto:support@librarysystem.com">System Administrator</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        function togglePassword() {
            const passwordInput = document.getElementById('<%= txtPassword.ClientID %>');
            const icon = document.querySelector('.password-toggle i');

            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                icon.className = 'fas fa-eye-slash';
            } else {
                passwordInput.type = 'password';
                icon.className = 'fas fa-eye';
            }
        }

        document.addEventListener('DOMContentLoaded', function () {
            const inputs = document.querySelectorAll('.form-control');
            inputs.forEach(input => {
                input.addEventListener('keypress', function (e) {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        document.getElementById('<%= btnLogin.ClientID %>').click();
                    }
                });
            });

            document.getElementById('<%= txtUsername.ClientID %>').focus();
        });

        window.onload = function () {
            const alert = document.getElementById('<%= alertMessage.ClientID %>');
            if (alert && alert.innerText.trim() !== '') {
                alert.style.display = 'block';
            }
        };
    </script>
</body>
</html>