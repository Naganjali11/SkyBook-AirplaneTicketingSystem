<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Register</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        html, body {
            height: 100%;
            margin: 0;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background: url("https://images.unsplash.com/photo-1573068057232-fa17a193d54d?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZmxpZ2h0c3xlbnwwfHwwfHx8MA%3D%3D")
                        no-repeat center center fixed;
            background-size: cover;
            color: #fff;
        }

        .overlay {
            height: 100vh;
            width: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
            background: rgba(0, 0, 0, 0.35);
            padding: 20px;
        }

        .register-card {
            width: 100%;
            max-width: 420px;
            background: rgba(0, 0, 0, 0.92);
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.8);
            padding: 25px 30px 20px 30px;
        }

        .register-card h3 {
            text-align: center;
            margin-bottom: 18px;
            color: #fff;
        }

        .register-card label {
            color: #ddd;
            font-size: 14px;
        }

        .register-card .form-group {
            margin-bottom: 10px;
        }

        .register-card .form-control {
            border: none;
            border-radius: 4px;
            font-size: 14px;
        }

        .btn-register {
            width: 100%;
            margin-top: 10px;
            background-color: #28a745;
            border-color: #28a745;
            font-weight: 600;
        }

        .btn-back {
            width: 100%;
            margin-top: 8px;
            background-color: #f8f9fa;
            border-color: #f8f9fa;
            color: #000;
            font-weight: 600;
        }
    </style>
</head>
<body>

<%
    String error = (String) request.getAttribute("error");
%>

<div class="overlay">
    <div class="register-card">
        <h3>Register</h3>

        <% if (error != null) { %>
        <div class="alert alert-danger" role="alert">
            <%= error %>
        </div>
        <% } %>

        <form action="customer-register" method="post">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="fullName" class="form-control" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" class="form-control" required>
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>

            <button type="submit" class="btn btn-register">Register</button>
            <a href="index.jsp" class="btn btn-back">Back</a>
        </form>
    </div>
</div>

</body>
</html>
