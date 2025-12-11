<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>About SkyBook</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background-color: #2f3133;    /* dark grey */
            color: #e6e6e6;
        }

        .about-wrapper {
            max-width: 900px;
            margin: 80px auto 40px auto;
        }

        .about-title {
            font-size: 40px;
            color: #ffcc00;               /* yellow heading */
            margin-bottom: 24px;
        }

        .about-text {
            line-height: 1.6;
            font-size: 15px;
            margin-bottom: 26px;
        }

        .section-title {
            font-size: 22px;
            margin-bottom: 10px;
        }

        .about-line {
            margin-bottom: 6px;
            font-size: 15px;
        }

        .icon {
            display: inline-block;
            width: 20px;
        }

        .about-link {
            color: #e6e6e6;
            text-decoration: none;
        }

        .about-link:hover {
            text-decoration: underline;
        }

        .back-btn {
            display: inline-block;
            margin-top: 26px;
            padding: 10px 26px;
            background-color: #ffcc00;
            color: #222;
            border-radius: 4px;
            text-decoration: none;
            font-weight: 600;
            font-size: 15px;
        }

        .back-btn:hover {
            background-color: #e6b800;
        }
    </style>
</head>
<body>

<div class="about-wrapper">
    <h1 class="about-title">About SkyBook</h1>

    <p class="about-text">
        Welcome to SkyBook, your simple and reliable platform for booking domestic flights between major cities.
        Search available flights, compare timings and prices, and confirm your ticket in just a few steps.
    </p>

    <h2 class="section-title">Location</h2>

    <!-- Location pin -->
    <p class="about-line">
        <span class="icon">&#x1F4CD;</span> Central City, India
    </p>

    <!-- Phone -->
    <p class="about-line">
        <span class="icon">&#x260E;</span> Phone: +91-9876543210
    </p>

    <!-- Email -->
    <p class="about-line">
        <span class="icon">&#x2709;</span>
        Email:
        <a href="mailto:contact@skybook.com" class="about-link">contact@skybook.com</a>
    </p>

    <a href="index.jsp" class="back-btn">Back to Home</a>
</div>

</body>
</html>
