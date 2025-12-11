<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.skybook.model.Booking,com.skybook.model.Flight" %>
<%
    Boolean success = (Boolean) request.getAttribute("success");
    Booking b = (Booking) request.getAttribute("booking");
    Flight f = (Flight) request.getAttribute("flight");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Summary</title>
</head>
<body>
<% if (success != null && success) { %>
    <h2>Booking Confirmed</h2>

    <h3>Flight Details</h3>
    <p>Flight: <%= f.getFlightNumber() %> (<%= f.getSourceCity() %> → <%= f.getDestCity() %>)</p>
    <p>Departure: <%= f.getDepartureTime() %></p>
    <p>Arrival: <%= f.getArrivalTime() %></p>

    <h3>Passenger Details</h3>
    <p>Name: <%= b.getPassengerName() %></p>
    <p>Email: <%= b.getPassengerEmail() %></p>
    <p>Phone: <%= b.getPassengerPhone() %></p>
    <p>Seats booked: <%= b.getSeatsBooked() %></p>
<% } else { %>
    <h2>Booking failed. Please try again.</h2>
<% } %>

<br><a href="index.jsp">Book another flight</a>
</body>
</html>
