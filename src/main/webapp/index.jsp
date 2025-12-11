<%@ page contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>SkyBook - Flight Booking System</title>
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
            background: url('https://images.pexels.com/photos/912050/pexels-photo-912050.jpeg') no-repeat center center fixed;;
            background-size: cover;
            color: white;
        }

       
        .welcome-section {
            height: calc(100vh - 56px);        
            margin-top: 56px;                  
            display: flex;
            flex-direction: column;
            justify-content: center;           
            align-items: center;               
            background-color: rgba(0, 0, 0, 0.6);
            text-align: center;
        }

        /* bigger hero text */
        .hero-title {
            font-size: 4.5rem;   
            letter-spacing: 2px;
        }

        .hero-subtitle {
            font-size: 1.6rem;
        }

        .btn-custom {
            width: 130px;
            margin: 4px;
            font-size: 0.875rem;
            padding: 6px 12px;
        }
        .feature-section {
            background-color: rgba(0, 0, 0, 0.75);
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 40px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.6);
        }
       h2.section-heading {
    margin-top: 10px;        
    margin-bottom: 80px;     
    text-align: center;
    color: #ffffff;
    font-weight: bold;
    font-size: 2.8rem;
    letter-spacing: 1px;
}




        footer {
            background-color: rgba(0, 0, 0, 0.6);
            color: white;
            padding: 15px 0;
            text-align: center;
        }
        .navbar {
            z-index: 10;
        }
    </style>
</head>
<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">
    <a class="navbar-brand font-weight-bold" href="#">SkyBook</a>
    <button class="navbar-toggler" type="button" data-toggle="collapse"
            data-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse justify-content-end"
         id="navbarNav">
        <div class="navbar-nav">
            <a href="about.jsp" class="btn btn-outline-light btn-custom">About</a>
            <a href="contact.jsp" class="btn btn-outline-light btn-custom">Contact</a>
            <a href="admin-login.jsp" class="btn btn-outline-light btn-custom">Admin Login</a>
            <a href="customer-login.jsp" class="btn btn-primary btn-custom">Customer Login</a>
            <a href="customer-register.jsp" class="btn btn-success btn-custom">Register</a>
        </div>
    </div>
</nav>

<!-- Centered Welcome Section -->
<div class="welcome-section">
    <h1 class="display-4 font-weight-bold hero-title">Welcome to SkyBook</h1>
    <p class="lead hero-subtitle">A Simple Flight Ticket Booking Experience</p>
</div>

<!-- Features Section -->
<div class="container">
    <h2 class="section-heading">Why Book with SkyBook?</h2>

    <div class="row feature-section">
        <div class="col-md-4">
            <h4 class="text-warning">Easy Search</h4>
            <p>Quickly find flights between major cities with real-time seat availability.</p>
        </div>
        <div class="col-md-4">
            <h4 class="text-warning">Secure Booking</h4>
            <p>Each booking safely stored with unique ID and linked to flight details.</p>
        </div>
        <div class="col-md-4">
            <h4 class="text-warning">Admin Control</h4>
            <p>Admins can add flights, view all bookings, and cancel tickets when required.</p>
        </div>
    </div>
</div>

<!-- Footer -->
<footer>
    &copy; SkyBook - Airplane Ticketing System
</footer>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script
        src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
