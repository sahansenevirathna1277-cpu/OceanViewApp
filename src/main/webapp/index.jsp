<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Welcome to Ocean View Resort</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>

    <body>
        <jsp:include page="navbar.jsp" />

        <div class="hero">
            <h1>Experience Luxury by the Sea</h1>
            <p>Your perfect coastal escape starts here at Ocean View Resort. Book your stay today and wake up to the
                sound of the ocean.</p>
            <a href="accommodations.jsp" class="btn">Explore Our Rooms</a>
        </div>

        <div class="container" style="text-align: center;">
            <h2>About Ocean View Resort</h2>
            <p style="max-width: 800px; margin: 1rem auto; font-size: 1.1rem; color: #555;">
                Founded in 2024, Ocean View Resort is a premier 5-star destination offering world-class amenities,
                stunning oceanfront suites, and unforgettable memories. Whether you're here for an adventure or peaceful
                relaxation, our distinguished staff is dedicated to making every moment of your stay absolutely perfect.
            </p>

            <hr style="border: 0; border-top: 1px solid #ddd; margin: 4rem 0;">

            <h2>Help & Contact Support</h2>
            <p style="margin-top: 1rem; color: #555;">Have questions before you book? We are here 24/7 to assist you.
            </p>
            <p style="font-size: 1.1rem; margin-top: 0.5rem; color: #1a4b6c;">
                <strong>Email:</strong> reservations@oceanview.com <span style="margin: 0 1rem;">|</span>
                <strong>Phone:</strong> 1-800-555-0199
            </p>
        </div>
    </body>

    </html>