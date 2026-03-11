<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tech.blog.entities.Message" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - TechInfo Blog</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            position: relative;
            overflow: hidden;
        }
        body::before {
            content: '';
            position: absolute;
            width: 500px;
            height: 500px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            top: -250px;
            right: -250px;
            animation: float 6s ease-in-out infinite;
        }
        body::after {
            content: '';
            position: absolute;
            width: 400px;
            height: 400px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            bottom: -200px;
            left: -200px;
            animation: float 8s ease-in-out infinite;
        }
        @keyframes float { 0%, 100% { transform: translateY(0); } 50% { transform: translateY(20px); } }
        .login-container {
            position: relative;
            z-index: 1;
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 50px 40px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: slideUp 0.5s ease-out;
        }
        @keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
        .login-header { text-align: center; margin-bottom: 20px; }
        .login-header h1 { color: white; font-size: 32px; margin-bottom: 10px; font-weight: 600; }
        .login-header p { color: rgba(255, 255, 255, 0.8); font-size: 14px; margin-bottom: 15px; }
        .message-box {
            background: rgba(255, 0, 0, 0.2);
            color: white;
            padding: 10px 15px;
            border-radius: 10px;
            text-align: center;
            margin-bottom: 20px;
        }
        .form-group { margin-bottom: 25px; }
        .form-group label { display: block; color: white; font-size: 14px; margin-bottom: 8px; font-weight: 500; }
        .input-wrapper { position: relative; }
        .input-wrapper i { position: absolute; left: 15px; top: 50%; transform: translateY(-50%); color: rgba(255, 255, 255, 0.7); font-size: 16px; }
        .form-control {
            width: 100%;
            padding: 14px 15px 14px 45px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            font-size: 15px;
            transition: all 0.3s ease;
            outline: none;
        }
        .form-control::placeholder { color: rgba(255, 255, 255, 0.5); }
        .form-control:focus { background: rgba(255, 255, 255, 0.2); border-color: rgba(255, 255, 255, 0.5); box-shadow: 0 0 15px rgba(255, 255, 255, 0.1); }
        .remember-forgot { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
        .remember-me { display: flex; align-items: center; color: rgba(255, 255, 255, 0.9); font-size: 14px; }
        .remember-me input { margin-right: 8px; cursor: pointer; }
        .forgot-password { color: white; text-decoration: none; font-size: 14px; transition: opacity 0.3s; }
        .forgot-password:hover { opacity: 0.8; }
        .btn-login {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #ffffff 0%, #f0f0f0 100%);
            color: #667eea;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }
        .btn-login:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3); }
        .btn-login:active { transform: translateY(0); }
        .signup-link { text-align: center; margin-top: 25px; color: rgba(255, 255, 255, 0.9); font-size: 14px; }
        .signup-link a { color: white; text-decoration: none; font-weight: 600; border-bottom: 2px solid white; padding-bottom: 2px; transition: opacity 0.3s; }
        .signup-link a:hover { opacity: 0.8; }
        .social-login { margin-top: 30px; text-align: center; }
        .social-login p { color: rgba(255, 255, 255, 0.8); font-size: 14px; margin-bottom: 15px; }
        .social-buttons { display: flex; gap: 15px; justify-content: center; }
        .social-btn { width: 50px; height: 50px; border-radius: 50%; border: 1px solid rgba(255, 255, 255, 0.3); background: rgba(255, 255, 255, 0.1); color: white; font-size: 20px; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: all 0.3s ease; text-decoration: none; }
        .social-btn:hover { background: rgba(255, 255, 255, 0.2); transform: translateY(-3px); color: white; }
        @media (max-width: 480px) { .login-container { width: 90%; padding: 40px 30px; } }
    </style>
</head>
<body>

    <div class="login-container">
        <div class="login-header">
            <h1><i class="fas fa-lock"></i> Welcome Back</h1>
            <p>Login to access your account</p>

            <% 
                Message m = (Message) session.getAttribute("msg");
                if(m != null){ 
            %>
                <div class="message-box <%= m.getCssClass() %>">
                    <%= m.getContent() %>
                </div>
            <%
                session.removeAttribute("msg");//beacuse remove the session aftering remove
                }
            %>
        </div>

        <form action="LoginServlet" method="post">
            <div class="form-group">
                <label for="email">Email Address</label>
                <div class="input-wrapper">
                    <i class="fas fa-envelope"></i>
                    <input type="email" id="email" name="email" class="form-control" placeholder="Enter your email" required>
                </div>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <div class="input-wrapper">
                    <i class="fas fa-lock"></i>
                    <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password" required>
                </div>
            </div>

            <div class="remember-forgot">
                <label class="remember-me">
                    <input type="checkbox" name="remember"> Remember me
                </label>
                <a href="#" class="forgot-password">Forgot Password?</a>
            </div>

            <button type="submit" class="btn-login">
                <i class="fas fa-sign-in-alt"></i> Login
            </button>
        </form>

        <div class="signup-link">
            Don't have an account? <a href="SignUp.jsp">Sign Up</a>
        </div>

        <div class="social-login">
            <p>Or continue with</p>
            <div class="social-buttons">
                <a href="#" class="social-btn" title="Login with Google"><i class="fab fa-google"></i></a>
                <a href="#" class="social-btn" title="Login with Facebook"><i class="fab fa-facebook-f"></i></a>
                <a href="#" class="social-btn" title="Login with GitHub"><i class="fab fa-github"></i></a>
            </div>
        </div>
    </div>

</body>
</html>
