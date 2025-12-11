<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.skybook.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Dashboard</title>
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
            background: url(https://t3.ftcdn.net/jpg/10/06/69/60/360_F_1006696025_o65SOG9igbf7Vj9xKvp3PQHWGc5zlz2G.jpg)
                        no-repeat center center fixed;
            background-size: cover;
        }

        /* dim + center */
        .overlay {
            width: 100%;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: rgba(0, 0, 0, 0.35);
        }

        /* the dark box */
        .dashboard-card {
            background: rgba(0, 0, 0, 0.5);
            padding: 35px 50px 30px 50px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.7);
            text-align: center;
            color: #fff;
            min-width: 360px;
        }

        .dashboard-card h2 {
            margin-bottom: 20px;
            font-size: 32px;
        }

        .btn-block-custom {
            width: 220px;
            margin: 10px auto;
        }
    </style>
</head>
<body>

<%
    User u = (User) session.getAttribute("loggedUser");
    String name = (u != null) ? u.getFullName() : "Customer";
%>

<div class="overlay">
    <div class="dashboard-card">
        <h2>Welcome, <%= name %>!</h2>

        <a href="customer-search.jsp"
           class="btn btn-primary btn-block btn-block-custom">Book Your Flight</a>

        <a href="my-bookings"
           class="btn btn-success btn-block btn-block-custom">View Your Booked Flights</a>

        <a href="customer-logout"
           class="btn btn-danger btn-block btn-block-custom">Logout</a>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script
        src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
