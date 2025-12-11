<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.skybook.model.Flight" %>
<!DOCTYPE html>
<html>
<head>
    <title>Flight Booking</title>
    <style>
        body { font-family: Arial, sans-serif; }
        h2 { margin-top: 20px; }
        label { display: inline-block; width: 150px; }
        input { width: 250px; }
        .error { color: red; margin-bottom: 10px; }
    </style>
</head>
<body>

<%
    Flight flight = (Flight) request.getAttribute("flight");
    String nameParam  = request.getParameter("passengerName");
    String emailParam = request.getParameter("passengerEmail");
    String phoneParam = request.getParameter("passengerPhone");
    String seatsParam = request.getParameter("seats");
%>

<h2>Book Flight</h2>

<p class="error">
    <%= request.getAttribute("error") == null ? "" : request.getAttribute("error") %>
</p>

<h3>Flight Details</h3>
<p>
    Flight: <strong><%= flight.getFlightNumber() %></strong>
    (<%= flight.getSourceCity() %> → <%= flight.getDestCity() %>)<br>
    Departure: <%= flight.getDepartureTime() %><br>
    Arrival: <%= flight.getArrivalTime() %><br>
    Available seats: <%= flight.getAvailableSeats() %><br>
    Price: Rs. <%= flight.getPrice() %>
</p>

<h3>Passenger Details</h3>

<form action="book" method="post">
    <!-- keep flight id hidden -->
    <input type="hidden" name="flightId" value="<%= flight.getId() %>"/>

    <p>
        <label>Name:</label>
        <input type="text" name="passengerName"
               value="<%= (nameParam == null ? "" : nameParam) %>">
    </p>
    <p>
        <label>Email:</label>
        <input type="email" name="passengerEmail"
               value="<%= (emailParam == null ? "" : emailParam) %>">
    </p>
    <p>
        <label>Phone:</label>
        <input type="text" name="passengerPhone"
               value="<%= (phoneParam == null ? "" : phoneParam) %>">
    </p>
    <p>
        <label>Seats:</label>
        <input type="number" name="seats" min="1"
               value="<%= (seatsParam == null ? "1" : seatsParam) %>">
    </p>

    <p>
        <button type="submit">Confirm Booking</button>
    </p>
</form>

<p>
    <a href="index.jsp">← Back to Search</a>
</p>

</body>
</html>
