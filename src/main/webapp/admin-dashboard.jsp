<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        * {
            box-sizing: border-box;
        }

        html, body {
            height: 100%;
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        /* background image */
        body {
            background: url("https://t4.ftcdn.net/jpg/02/43/54/91/360_F_243549193_1jAgIBe6vliz11uoz9mWu6GsAlKIVtCM.jpg")
                        no-repeat center center fixed;
            background-size: cover;
        }

        /* center white card */
        .overlay {
            height: 100vh;
            width: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
            background: rgba(0, 0, 0, 0.35);
            padding: 20px;
        }

        .admin-card {
            width: 100%;
            max-width: 420px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.6);
            padding: 25px 30px 20px 30px;
            text-align: center;
        }

        .admin-card h3 {
            margin-bottom: 8px;
        }

        .admin-card p {
            margin-bottom: 18px;
            color: #555;
        }

        .btn-dashboard {
            width: 100%;
            margin-bottom: 10px;
            font-weight: 600;
        }
    </style>
</head>
<body>

<div class="overlay">
    <div class="admin-card">
        <h3>Welcome Admin</h3>
        

        <a href="admin" class="btn btn-primary btn-dashboard">View All Bookings</a>
        <a href="admin-flights" class="btn btn-success btn-dashboard">Manage Flights</a>
        <a href="index.jsp" class="btn btn-info btn-dashboard">Back to Home</a>
        <a href="admin-logout" class="btn btn-danger btn-dashboard">Logout</a>
    </div>
</div>

</body>
</html>
