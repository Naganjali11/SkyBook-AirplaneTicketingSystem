<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login - SkyBook</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        html, body {
            margin: 0;
            padding: 0;
            width: 100%;
            height: 100%;
            font-family: 'Segoe UI', sans-serif;
            background:
                url('https://t3.ftcdn.net/jpg/02/10/71/64/360_F_210716488_9UH48GbWJad5wTbpfmhw2rQjGHn969n6.jpg')
                no-repeat center center fixed;
            background-size: cover;
        }

        .overlay {
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.4);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .login-card {
            background-color: rgba(255,255,255,0.95);
            border-radius: 20px;
            padding: 30px 40px;
            width: 380px;
            box-shadow: 0 0 25px rgba(0,0,0,0.5);
            text-align: center;
        }

        .login-card h2 {
            margin-bottom: 25px;
        }

        .btn-primary {
            background-color: #007bff;
            border-color: #007bff;
            font-weight: 600;
        }

        .btn-secondary {
            margin-top: 10px;
        }
    </style>
</head>
<body>
<div class="overlay">
    <div class="login-card">
        <h2>Admin Login</h2>

        <form action="admin-login" method="post">
            <div class="form-group text-left">
                <label>Username</label>
                <input type="text" name="username" class="form-control" required>
            </div>
            <div class="form-group text-left">
                <label>Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>

            <button type="submit" class="btn btn-primary btn-block">Login</button>
        </form>

        <a href="index.jsp" class="btn btn-secondary btn-block">Back</a>
    </div>
</div>
</body>
</html>
