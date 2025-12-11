<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.skybook.model.Flight" %>
<!DOCTYPE html>
<html>
<head>
    <title>Flight Results</title>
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

        .results-card {
            background: #ffffff;
            border-radius: 18px;
            box-shadow: 0 18px 35px rgba(0, 0, 0, 0.5);
            padding: 25px 35px 20px 35px;
            max-width: 900px;
            width: 90%;
        }

        .results-title {
            text-align: center;
            margin-bottom: 20px;
            font-size: 26px;
            font-weight: 600;
        }

        table.table {
            margin-bottom: 15px;
        }

        .btn-back {
            margin-top: 5px;
        }
    </style>
</head>
<body>

<%
    String source = (String) request.getAttribute("sourceCity");
    String dest   = (String) request.getAttribute("destCity");
    List<Flight> flights = (List<Flight>) request.getAttribute("flights");
%>

<div class="overlay">
    <div class="results-card">
        <h2 class="results-title">
            Flights from <%= source %> to <%= dest %>
        </h2>

        <table class="table table-bordered table-hover mb-2">
            <thead class="thead-dark">
            <tr>
                <th>Flight No</th>
                <th>Airline</th>
                <th>Departure</th>
                <th>Arrival</th>
                <th>Seats</th>
                <th>Price</th>
                <th>Action</th>
            </tr>
            </thead>
            <tbody>
            <%
                if (flights != null && !flights.isEmpty()) {
                    for (Flight f : flights) {
            %>
            <tr>
                <td><%= f.getFlightNumber() %></td>
                <td><%= f.getAirlineName() %></td>
                <td><%= f.getDepartureTime() %></td>
                <td><%= f.getArrivalTime() %></td>
                <td><%= f.getAvailableSeats() %></td>
                <td><%= f.getPrice() %></td>
                <td>
                    <a href="book?flightId=<%= f.getId() %>"
                       class="btn btn-primary btn-sm">Book</a>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="7" class="text-center">No flights found.</td>
            </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <button type="button"
                class="btn btn-secondary btn-back"
                onclick="window.location.href='customer-search.jsp'">
            Back to Search
        </button>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script
        src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
