<%@ page contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>SkyBook - Search Flights</title>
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
            color: #fff;
        }

        /* full-screen overlay */
        .welcome-section {
            width: 100%;
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            background-color: rgba(0, 0, 0, 0.45);
            text-align: center;
        }

        /* title */
        .page-title {
            font-weight: 700;
            font-size: 40px;
            margin-bottom: 30px;
        }

        /* large translucent card */
        .search-card {
            background: rgba(0, 0, 0, 0.65);
            padding: 30px 40px 25px 40px;
            border-radius: 18px;
            box-shadow: 0 18px 35px rgba(0, 0, 0, 0.6);
            min-width: 650px;
        }

        .search-card h5 {
            font-size: 22px;
            margin-bottom: 20px;
        }

        /* form layout: stacked on small, 2‑column on large */
        .form-row-custom {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
        }

        .form-group-custom {
            flex: 0 0 48%;
            margin-bottom: 18px;
        }

        .form-control {
            border-radius: 8px;
            padding: 10px 12px;
            border: none;
        }

        /* yellow rounded search button */
        .btn-search-main {
            background-color: #ffb400;
            border: none;
            color: #000;
            font-weight: 600;
            padding: 12px 40px;
            border-radius: 25px;
            font-size: 16px;
            margin-top: 10px;
        }

        .btn-search-main:hover {
            background-color: #ffa000;
            color: #000;
        }

        .back-btn {
            margin-top: 18px;
            border-radius: 20px;
        }

        @media (max-width: 768px) {
            .search-card {
                min-width: 90%;
                padding: 25px 20px;
            }
            .form-group-custom {
                flex: 0 0 100%;
            }
        }
    </style>
</head>
<body>

<div class="welcome-section">
    <h1 class="page-title">Find Your Flight</h1>

    <div class="search-card">
        <h5>Search Flights</h5>

        <form action="flights" method="get">
            <div class="form-row-custom">
                <div class="form-group-custom">
                    <label>From City</label>
                    <select name="sourceCity" class="form-control" required>
                        <option value="" selected disabled>-- Select Source --</option>
                        <option>Delhi</option>
                        <option>Mumbai</option>
                        <option>Bangalore</option>
                        <option>Hyderabad</option>
                        <option>Chennai</option>
                    </select>
                </div>

                <div class="form-group-custom">
                    <label>To City</label>
                    <select name="destCity" class="form-control" required>
                        <option value="" selected disabled>-- Select Destination --</option>
                        <option>Delhi</option>
                        <option>Mumbai</option>
                        <option>Bangalore</option>
                        <option>Hyderabad</option>
                        <option>Chennai</option>
                    </select>
                </div>
            </div>

            <!-- you can later add Departure / Passengers / Class fields here -->

            <button type="submit" class="btn btn-search-main">
                Search Flights
            </button>
        </form>
    </div>

    <button type="button"
            class="btn btn-light back-btn"
            onclick="window.location.href='customer-dashboard.jsp'">
        Back to Dashboard
    </button>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script
        src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
