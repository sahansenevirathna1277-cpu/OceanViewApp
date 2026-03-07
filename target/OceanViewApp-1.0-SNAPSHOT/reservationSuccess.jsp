<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Reservation Success - Ocean View Resort</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>

    <body>
        <div class="navbar">
            <h2>Ocean View Resort</h2>
            <div>
                <a href="reservation.jsp">New Booking</a>
            </div>
        </div>
        <div class="container">
            <h2 class="success-msg">Reservation Confirmed!</h2>
            <div style="max-width: 500px; margin: auto; padding: 2rem; border: 1px solid #ccc; border-radius: 8px;">
                <h3>Booking Details:</h3>
                <p><strong>Reservation ID:</strong>
                    <%= request.getAttribute("reservationId") %>
                </p>
                <p><strong>Guest Name:</strong>
                    <%= request.getAttribute("guestName") %>
                </p>
                <p><strong>Room Type:</strong>
                    <%= request.getAttribute("roomType") %>
                </p>
                <p><strong>Check-in:</strong>
                    <%= request.getAttribute("checkIn") %>
                </p>
                <p><strong>Check-out:</strong>
                    <%= request.getAttribute("checkOut") %>
                </p>
                <hr>
                <h3>Total Bill (Including 10% Tax): $<%= String.format("%.2f", request.getAttribute("totalBill")) %>
                </h3>
                <button class="btn" style="margin-top: 1rem;" onclick="window.print()">Print Bill</button>
            </div>
        </div>
    </body>

    </html>