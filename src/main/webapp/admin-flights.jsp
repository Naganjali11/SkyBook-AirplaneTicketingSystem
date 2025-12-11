<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.skybook.model.Flight" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Flights</title>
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

        body {
            background: url("https://t4.ftcdn.net/jpg/02/43/54/91/360_F_243549193_1jAgIBe6vliz11uoz9mWu6GsAlKIVtCM.jpg")
                        no-repeat center center fixed;
            background-size: cover;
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

        .admin-card {
            width: 95%;
            max-width: 1150px;
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.6);
            padding: 20px 25px 18px 25px;
        }

        .admin-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 8px;
        }

        .admin-header h4 {
            margin: 0;
        }

        .top-buttons .btn {
            margin-left: 6px;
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
    </style>
</head>
<body>

<div class="overlay">
    <div class="admin-card">

        <div class="admin-header">
            <h4>All Flights</h4>
            <div class="top-buttons">
                <a href="admin" class="btn btn-primary btn-sm">&larr; Back to Bookings</a>
                <a href="add-flight.jsp" class="btn btn-success btn-sm">Add Flight</a>
                <a href="admin-logout" class="btn btn-danger btn-sm">Logout</a>
            </div>
        </div>

        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Airline ID</th>
                <th>Flight No</th>
                <th>Source</th>
                <th>Destination</th>
                <th>Departure</th>
                <th>Arrival</th>
                <th>Total Seats</th>
                <th>Available Seats</th>
                <th>Price</th>
                <th>Status</th>
            </tr>
            </thead>
            <tbody>
            <%
                List<Flight> flights = (List<Flight>) request.getAttribute("flights");
                if (flights != null && !flights.isEmpty()) {
                    for (Flight f : flights) {
            %>
            <tr>
                <td><%= f.getId() %></td>
                <td><%= f.getAirlineId() %></td>
                <td><%= f.getFlightNumber() %></td>
                <td><%= f.getSourceCity() %></td>
                <td><%= f.getDestCity() %></td>
                <td><%= f.getDepartureTime() %></td>
                <td><%= f.getArrivalTime() %></td>
                <td><%= f.getTotalSeats() %></td>
                <td><%= f.getAvailableSeats() %></td>
                <td><%= f.getPrice() %></td>
                <td><%= f.getStatus() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="11">No flights found.</td>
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
