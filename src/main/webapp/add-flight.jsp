<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add New Flight</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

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

        /* full-screen background image */
        body {
            background: url("https://images.unsplash.com/photo-1573068057232-fa17a193d54d?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZmxpZ2h0c3xlbnwwfHwwfHx8MA%3D%3D")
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

       
        .flight-card {
            width: 600px;
            background: rgba(0, 0, 0, 0.92);
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.8);
            padding: 18px 26px 14px 26px;
            color: #fff;
        }

        .flight-card h3 {
            text-align: center;
            margin-bottom: 12px;
            font-size: 24px;
            color: #fff;
        }

        .error {
            color: #ff8080;
            text-align: center;
            margin-bottom: 8px;
            font-size: 13px;
        }

        .flight-row {
            margin-bottom: 7px;
        }

        .flight-row label {
            display: block;
            font-size: 13px;
            color: #ddd;
            margin-bottom: 3px;
        }

        .flight-row input,
        .flight-row select {
            width: 100%;
            padding: 6px 8px;
            border-radius: 4px;
            border: none;
            font-size: 13px;
        }

        .btn {
            width: 100%;
            padding: 9px 0;
            border: none;
            border-radius: 4px;
            font-size: 15px;
            cursor: pointer;
            margin-top: 8px;
            font-weight: 600;
        }

        .btn-save {
            background-color: #28a745;
            color: #fff;
        }

        .btn-save:hover {
            background-color: #218838;
        }

        .btn-cancel {
            background-color: #ffffff;
            color: #333;
        }

        .btn-cancel:hover {
            background-color: #f0f0f0;
        }
    </style>
</head>
<body>

<div class="overlay">
    <div class="flight-card">
        <h3>Add New Flight</h3>

        <p class="error">
            <%= request.getAttribute("error") == null ? "" : request.getAttribute("error") %>
        </p>

        <form action="add-flight" method="post">
            <div class="flight-row">
                <label>Airline ID</label>
                <input type="number" name="airlineId" required>
            </div>

            <div class="flight-row">
                <label>Flight Number</label>
                <input type="text" name="flightNumber" required>
            </div>

            <div class="flight-row">
                <label>Source City</label>
                <input type="text" name="sourceCity" required>
            </div>

            <div class="flight-row">
                <label>Dest City</label>
                <input type="text" name="destCity" required>
            </div>

            <div class="flight-row">
                <label>Departure Time (yyyy-MM-dd HH:mm:ss)</label>
                <input type="text" name="departureTime"
                       placeholder="2025-12-10 06:00:00" required>
            </div>

            <div class="flight-row">
                <label>Arrival Time (yyyy-MM-dd HH:mm:ss)</label>
                <input type="text" name="arrivalTime"
                       placeholder="2025-12-10 08:00:00" required>
            </div>

            <div class="flight-row">
                <label>Total Seats</label>
                <input type="number" name="totalSeats" required>
            </div>

            <div class="flight-row">
                <label>Available Seats</label>
                <input type="number" name="availableSeats" required>
            </div>

            <div class="flight-row">
                <label>Price</label>
                <input type="number" step="0.01" name="price" required>
            </div>

            <div class="flight-row">
                <label>Status</label>
                <input type="text" name="status" value="SCHEDULED" required>
            </div>

            <button type="submit" class="btn btn-save">Add Flight</button>
            <button type="button" class="btn btn-cancel"
                    onclick="window.location.href='admin-flights'">
                Cancel
            </button>
        </form>
    </div>
</div>

</body>
</html>
