<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <% /* 1. Fixed Session Check Logic */ if (session.getAttribute("user")==null && session.getAttribute("admin")==null)
        { session.setAttribute("errorMessage", "Please login to view accommodations and book a room." );
        response.sendRedirect("login.jsp"); return; } %>

        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Accommodations - Ocean View Resort</title>
            <link rel="stylesheet" type="text/css" href="css/style.css">
        </head>

        <body>

            <jsp:include page="navbar.jsp" />

            <div class="container" style="max-width: 1100px; margin: 0 auto; padding: 20px;">

                <div class="text-center" style="text-align: center; margin-bottom: 30px;">
                    <h2>Our Accommodations</h2>
                    <p>Select your perfect room to begin booking.</p>
                </div>

                <div class="grid" style="display: flex; gap: 20px; justify-content: center; flex-wrap: wrap;">

                    <div class="card">
                        <img src="images/room_standard_1772787093776.png" alt="Standard Room" style="width:100%;">
                        <div class="card-content">
                            <h3>Standard Room</h3>
                            <span class="price"><strong>$100 / night</strong></span>
                            <p>Cozy and comfortable with all essential amenities for a relaxing stay.</p>
                            <a href="reservation.jsp?roomType=Standard" class="btn">Book Now</a>
                        </div>
                    </div>

                    <div class="card">
                        <img src="images/room_deluxe_1772787111653.png" alt="Deluxe Room" style="width:100%;">
                        <div class="card-content">
                            <h3>Deluxe Room</h3>
                            <span class="price"><strong>$150 / night</strong></span>
                            <p>Spacious room featuring a private balcony and a beautiful partial ocean view.</p>
                            <a href="reservation.jsp?roomType=Deluxe" class="btn">Book Now</a>
                        </div>
                    </div>

                    <div class="card">
                        <img src="images/room_suite_1772787128854.png" alt="Premium Suite" style="width:100%;">
                        <div class="card-content">
                            <h3>Premium Suite</h3>
                            <span class="price"><strong>$250 / night</strong></span>
                            <p>Ultimate luxury. Features a separate living area and a panoramic full ocean view.</p>
                            <a href="reservation.jsp?roomType=Suite" class="btn">Book Now</a>
                        </div>
                    </div>

                </div>
            </div>

        </body>

        </html>