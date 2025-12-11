<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Contact SkyBook</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        body {
            margin: 0;
            min-height: 100vh;
            font-family: 'Segoe UI', sans-serif;
            background-color: #333;
            color: #fff;
        }
        h1 {
            color: #17a2b8;
            margin-top: 40px;
            margin-bottom: 10px;
            text-align: center;
        }
        .container-custom {
            max-width: 1000px;
            padding-top: 20px;
            padding-bottom: 60px;
        }
        .intro-text {
            text-align: center;
            margin-bottom: 30px;
        }
        .section-title {
            font-size: 1.2rem;
            font-weight: 600;
            margin-bottom: 15px;
        }
        .btn-back {
            margin-top: 25px;
        }
    </style>
</head>
<body>
<div class="container container-custom">
    <h1>Contact SkyBook</h1>

    <p class="intro-text">
        We're here to help. Reach out to us anytime for inquiries, bookings, or feedback.
    </p>

    <div class="row mt-3">
        <!-- Left: contact info -->
        <div class="col-md-5">
            <div class="section-title">SkyBook Contact Info</div>
            <p><i class="fas fa-map-marker-alt mr-2"></i>Central City, India</p>
            <p><i class="fas fa-phone mr-2"></i>+91-9876543210</p>
            <p><i class="fas fa-envelope mr-2"></i>contact@skybook.com</p>
        </div>

        <!-- Right: message form -->
        <div class="col-md-7">
            <div class="section-title">Send Us a Message</div>
            <form>
                <div class="form-group">
                    <label>Your Name</label>
                    <input type="text" class="form-control" placeholder="Enter your name">
                </div>
                <div class="form-group">
                    <label>Your Email</label>
                    <input type="email" class="form-control" placeholder="Enter your email">
                </div>
                <div class="form-group">
                    <label>Message</label>
                    <textarea class="form-control" rows="4"
                              placeholder="Type your message here"></textarea>
                </div>
                <button type="button" class="btn btn-info">Send</button>
            </form>
        </div>
    </div>

    <div class="text-center">
        <a href="index.jsp" class="btn btn-primary btn-back">Back to Home</a>
    </div>
</div>
</body>
</html>
