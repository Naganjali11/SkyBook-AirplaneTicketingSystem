<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.skybook.model.Booking" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Flight Bookings</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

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
            width: 95%;
            max-width: 1100px;
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.6);
            padding: 20px 25px 18px 25px;
        }

        .admin-header {
            text-align: center;
            margin-bottom: 10px;
        }

        .admin-header h4 {
            margin: 0 0 5px 0;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 10px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
            font-size: 14px;
        }

        thead th {
            background-color: #343a40;
            color: #fff;
        }

        tbody tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .btn-back {
            margin-top: 12px;
            padding: 6px 12px;
            border-radius: 4px;
            border: none;
            background-color: #6c757d;
            color: #fff;
            cursor: pointer;
            font-size: 13px;
        }

        .btn-back:hover {
            background-color: #5a6268;
        }

        .btn-action {
            margin-right: 4px;
        }
    </style>
</head>
<body>

<div class="overlay">
    <div class="admin-card">

        <div class="admin-header">
            <h4>All Flight Bookings</h4>
        </div>

        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Flight ID</th>
                <th>Passenger</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Seats</th>
                <th>Booking Time</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <%
                List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
                if (bookings != null && !bookings.isEmpty()) {
                    for (Booking b : bookings) {
            %>
            <tr>
                <td><%= b.getId() %></td>
                <td><%= b.getFlightId() %></td>
                <td><%= b.getPassengerName() %></td>
                <td><%= b.getPassengerEmail() %></td>
                <td><%= b.getPassengerPhone() %></td>
                <td><%= b.getSeatsBooked() %></td>
                <td><%= b.getBookingTime() %></td>
                <td>
                    <a class="btn btn-primary btn-sm btn-action"
                       href="update-booking?id=<%= b.getId() %>">
                        Update
                    </a>
                    <a class="btn btn-danger btn-sm btn-action"
                       href="cancel-booking?id=<%= b.getId() %>"
                       onclick="return confirm('Cancel this booking?');">
                        Cancel
                    </a>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="8">No bookings found.</td>
            </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <button class="btn-back" onclick="window.location.href='admin-dashboard.jsp'">
            Back to Dashboard
        </button>

    </div>
</div>

</body>
</html>
