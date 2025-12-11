<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.skybook.model.Booking" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Booking</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        html, body {
            height: 100%;
            margin: 0;
        }

        /* background image */
        body {
            font-family: 'Segoe UI', sans-serif;
            background: url(https://images.pexels.com/photos/91217/pexels-photo-91217.jpeg?cs=srgb&dl=pexels-stefanstefancik-91217.jpg&fm=jpg)
                        no-repeat center center fixed;
            background-size: cover;
            color: #fff;
        }

        /* center compact dark card */
        .overlay {
            height: 100vh;
            width: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
            background: rgba(0, 0, 0, 0.35);
            padding: 20px;
        }

        .update-card {
            width: 100%;
            max-width: 360px;                 /* reduced width */
            background: rgba(0, 0, 0, 0.92);
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.8);
            padding: 14px 22px 12px 22px;     /* smaller padding -> less height */
        }

        .update-card h3 {
            text-align: center;
            margin-bottom: 10px;
            color: #fff;
        }

        .update-card label {
            color: #ddd;
            font-size: 14px;
        }

        .update-card .form-group {
            margin-bottom: 8px;              /* tighter field spacing */
        }

        .update-card .form-control {
            border: none;
            border-radius: 4px;
            font-size: 14px;
        }

        .btn-save {
            width: 100%;
            margin-top: 6px;
            background-color: #007bff;
            border-color: #007bff;
            font-weight: 600;
        }

        .btn-cancel {
            width: 100%;
            margin-top: 6px;
            background-color: #dc3545;       /* red cancel button */
            border-color: #dc3545;
            font-weight: 600;
            color: #fff;
        }
    </style>
</head>
<body>

<%
    Booking booking = (Booking) request.getAttribute("booking");
%>

<div class="overlay">
    <div class="update-card">
        <h3>Update Booking</h3>

        <form action="update-booking" method="post">
            <input type="hidden" name="id" value="<%= booking.getId() %>"/>

            <div class="form-group">
                <label>Passenger Name</label>
                <input type="text" name="name" class="form-control"
                       value="<%= booking.getPassengerName() %>" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" class="form-control"
                       value="<%= booking.getPassengerEmail() %>" required>
            </div>

            <div class="form-group">
                <label>Phone</label>
                <input type="text" name="phone" class="form-control"
                       value="<%= booking.getPassengerPhone() %>" required>
            </div>

            <div class="form-group">
                <label>Seats</label>
                <input type="number" name="seats" class="form-control"
                       value="<%= booking.getSeatsBooked() %>" min="1" required>
            </div>

            <button type="submit" class="btn btn-save">Save</button>
            <a href="admin" class="btn btn-cancel">Cancel</a>
        </form>
    </div>
</div>

</body>
</html>
