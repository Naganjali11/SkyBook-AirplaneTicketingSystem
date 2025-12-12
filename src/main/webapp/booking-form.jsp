<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.skybook.model.Flight" %>
<%
    Flight f = (Flight) request.getAttribute("flight");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Flight</title>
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
            /* NEW background image */
            background:
                url('https://images.pexels.com/photos/912050/pexels-photo-912050.jpeg')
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

        .booking-card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 14px 28px rgba(0, 0, 0, 0.5);
            padding: 14px 22px 12px 22px;
            max-width: 420px;
            width: 90%;
        }

        .booking-title {
            margin-bottom: 6px;
            font-size: 20px;
        }

        .section-title {
            margin-bottom: 2px;
            font-size: 14px;
        }

        .flight-line {
            font-size: 12px;
            margin: 0;
        }

        .divider {
            margin: 6px 0;
        }

        .form-group {
            margin-bottom: 8px;
        }

        .form-control {
            padding: 6px 10px;
            height: 32px;
            font-size: 13px;
        }

        .btn-confirm,
        .btn-back {
            padding: 6px 14px;
            font-size: 13px;
        }

        .btn-back {
            margin-left: 10px;
        }
    </style>
</head>
<body>

<div class="overlay">
    <div class="booking-card">
        <h2 class="booking-title">Book Flight</h2>

        <!-- Flight details -->
        <div>
            <p class="section-title">Flight Details</p>
            <p class="flight-line">
                <strong>Flight:</strong>
                <%= f.getFlightNumber() %> (<%= f.getSourceCity() %> → <%= f.getDestCity() %>)
            </p>
            <p class="flight-line">
                <strong>Departure:</strong> <%= f.getDepartureTime() %>
            </p>
            <p class="flight-line">
                <strong>Arrival:</strong> <%= f.getArrivalTime() %>
            </p>
            <p class="flight-line">
                <strong>Available seats:</strong> <%= f.getAvailableSeats() %>
            </p>
            <p class="flight-line">
                <strong>Price:</strong> Rs. <%= f.getPrice() %>
            </p>
        </div>

        <div class="divider"></div>

        <!-- Passenger form -->
        <h5 class="mb-3">Passenger Details</h5>

        <!-- posts to ConfirmBookingServlet mapped as /confirm-booking -->
        <form action="confirm-booking" method="post">
            <input type="hidden" name="flightId" value="<%= f.getId() %>"/>

            <div class="form-group">
                <label>Name</label>
                <input type="text" name="name" class="form-control" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" class="form-control">
            </div>

            <div class="form-group">
                <label>Phone</label>
                <input type="text" name="phone" class="form-control">
            </div>

            <div class="form-group">
                <label>Seats</label>
                <input type="number" name="seats" min="1"
                       max="<%= f.getAvailableSeats() %>"
                       value="1" class="form-control" required>
            </div>

            <!-- green Confirm, red Back -->
            <button type="submit" class="btn btn-success btn-confirm">
                Confirm Booking
            </button>
            <button type="button"
                    class="btn btn-danger btn-back"
                    onclick="window.location.href='customer-search.jsp'">
                Back to Search
            </button>
        </form>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script
        src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
