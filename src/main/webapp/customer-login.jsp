<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Login</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        html, body {
            height: 100%;
        }

        /* full page flight background */
        body {
            background: url(https://t4.ftcdn.net/jpg/02/43/54/91/360_F_243549193_1jAgIBe6vliz11uoz9mWu6GsAlKIVtCM.jpg)
                        no-repeat center center fixed;
            background-size: cover;
        }

        /* center the login card */
        .overlay {
            height: 100vh;
            width: 100vw;
            display: flex;
            justify-content: center;
            align-items: center;
            background: rgba(0, 0, 0, 0.35);
        }

        .login-card {
            width: 450px;
            padding: 35px 45px 30px 45px;
            background: rgba(0, 0, 0, 0.9);
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.7);
            color: #fff;
        }

        .login-card h2 {
            text-align: center;
            margin-bottom: 25px;
            font-size: 32px;
            color: #ffcc00;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-size: 14px;
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border-radius: 4px;
            border: none;
            font-size: 14px;
        }

        .btn-primary,
        .btn-secondary {
            width: 100%;
            padding: 12px 0;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 10px;
        }

        .btn-primary {
            background-color: #007bff;
            color: #fff;
        }

        .btn-primary:hover {
            background-color: #0069d9;
        }

        .btn-secondary {
            background-color: #ffffff;
            color: #333;
        }

        .btn-secondary:hover {
            background-color: #f0f0f0;
        }

        .error {
            color: #ff8080;
            text-align: center;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

<div class="overlay">
    <!-- action must match @WebServlet("/customer-login") -->
    <form class="login-card" action="customer-login" method="post">
        <h2>Customer Login</h2>

        <!-- show message set by servlet, if any -->
        <%
            String msg = (String) request.getAttribute("message");
            if (msg != null) {
        %>
            <div class="error"><%= msg %></div>
        <%
            }
        %>

        <div class="form-group">
            <label for="email">Email</label>
            <input type="text" id="email" name="email" placeholder="Email" required>
        </div>

        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" placeholder="Password" required>
        </div>

        <!-- Login button -->
        <button type="submit" class="btn-primary">Login</button>


        <!-- Back to home -->
        <button type="button" class="btn-secondary"
                onclick="window.location.href='index.jsp'">
            Back
        </button>
    </form>
</div>

</body>
</html>
