<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.skybook.model.Booking,com.skybook.model.Flight" %>
<%
    Boolean success = (Boolean) request.getAttribute("success");
    Booking b = (Booking) request.getAttribute("booking");
    Flight  f = (Flight)  request.getAttribute("flight");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Invoice</title>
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
                url('https://images.pexels.com/photos/358220/pexels-photo-358220.jpeg')
                no-repeat center center fixed;
            background-size: cover;
        }

        .overlay {
            width: 100%;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: rgba(0, 0, 0, 0.35);
        }

        .invoice-card {
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 16px 32px rgba(0,0,0,0.5);
            padding: 20px 30px;
            max-width: 650px;
            width: 95%;
        }

        .invoice-title {
            text-align: center;
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 18px;
        }

        .invoice-table th,
        .invoice-table td {
            padding: 10px 14px;
            font-size: 14px;
        }

        .invoice-table th {
            width: 40%;
            background-color: #f8f9fa;
        }

        .btn-back {
            margin-top: 15px;
        }
    </style>
</head>
<body>

<div class="overlay">
    <div class="invoice-card">
        <% if (success != null && success && b != null && f != null) { %>

        <h2 class="invoice-title">Booking Invoice</h2>

        <table class="table table-bordered invoice-table mb-3">
            <tbody>
            <tr>
                <th>Customer Name</th>
                <td><%= b.getPassengerName() %></td>
            </tr>
            <tr>
                <th>Email</th>
                <td><%= b.getPassengerEmail() %></td>
            </tr>
            <tr>
                <th>Phone</th>
                <td><%= b.getPassengerPhone() %></td>
            </tr>
            <tr>
                <th>Flight</th>
                <td><%= f.getFlightNumber() %> (<%= f.getSourceCity() %> → <%= f.getDestCity() %>)</td>
            </tr>
            <tr>
                <th>Departure</th>
                <td><%= f.getDepartureTime() %></td>
            </tr>
            <tr>
                <th>Arrival</th>
                <td><%= f.getArrivalTime() %></td>
            </tr>
            <tr>
                <th>Seats Booked</th>
                <td><%= b.getSeatsBooked() %></td>
            </tr>
            <tr>
                <th>Price per Seat (₹)</th>
                <td><%= f.getPrice() %></td>
            </tr>
            <tr>
                <th>Total Amount (₹)</th>
                <td><%= b.getSeatsBooked() * f.getPrice() %></td>
            </tr>
            </tbody>
        </table>

        <a href="customer-dashboard.jsp" class="btn btn-success btn-back">
            Back to Dashboard
        </a>

        <% } else { %>

        <h2 class="invoice-title">Booking Failed</h2>
        <p class="text-center">Something went wrong. Please try again.</p>
        <a href="customer-search.jsp" class="btn btn-danger btn-back d-block mx-auto" style="max-width: 200px;">
            Back to Search
        </a>

        <% } %>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script
        src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
