<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.skybook.model.Booking" %>
<%
    List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Flight Details</title>
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            justify-content: center;     /* horizontal center */
            align-items: center;         /* vertical center */
            font-family: 'Segoe UI', sans-serif;
            background: url('https://images.pexels.com/photos/358220/pexels-photo-358220.jpeg')
                       no-repeat center center fixed;
            background-size: cover;
        }
        .card-wrapper {
    width: 95%;        /* occupy more of the screen */
    max-width: 1200px; /* allow a bigger card on large screens */
}


        .card {
            border-radius: 12px;
            box-shadow: 0 0 25px rgba(0,0,0,0.4);
        }
        .card-header {
            font-size: 1.6rem;
            font-weight: bold;
        }
        .table thead th {
            background-color: #343a40;
            color: #ffffff;
            border-color: #454d55;
        }
    </style>
</head>

<body>
<% if (bookings == null || bookings.isEmpty()) { %>
    <div class="card-wrapper">
        <div class="card bg-dark text-white">
            <div class="card-body text-center">
                <h3 class="mb-4">No bookings found</h3>
                <p class="mb-4">Book a Flight now!!!!</p>
                <!-- green back button -->
                <a href="customer-dashboard.jsp" class="btn btn-success">
                    Back to Dashboard
                </a>
            </div>
        </div>
    </div>
<% } else { %>
    <div class="card-wrapper">
        <div class="card">
            <div class="card-header text-center">
                My Flight Bookings
            </div>
            <div class="card-body">
                <table class="table table-bordered table-hover mb-3">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Flight ID</th>
                        <th>Passenger</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Seats</th>
                        <th>Booking Time</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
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
                    </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>

                <!-- green back button -->
                <a href="customer-dashboard.jsp" class="btn btn-success">
                    Back
                </a>
            </div>
        </div>
    </div>
<% } %>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
