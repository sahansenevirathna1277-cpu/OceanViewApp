<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Room Reservation - Ocean View Resort</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>

    <body>
        <jsp:include page="navbar.jsp" />

        <div class="form-container" style="max-width: 600px;">
            <h2>Book Your Coastal Escape</h2>
            <% String error=(String) request.getAttribute("errorMessage"); if(error !=null) { %>
                <div class="error-msg">
                    <%= error %>
                </div>
                <% } %>

                    <form action="ReservationServlet" method="POST">
                        <label>Guest Name:</label>
                        <input type="text" name="guestName" required>

                        <label>Email Address:</label>
                        <input type="email" name="email" required>

                        <label>Phone Number:</label>
                        <input type="text" name="phone" required>

                        <label>Select Room Tier:</label>
                        <% String selectedRoom=request.getParameter("roomType"); %>
                            <select name="roomType" required>
                                <option value="Standard" <%="Standard" .equals(selectedRoom) ? "selected" : "" %>
                                    >Standard Room - $100/night</option>
                                <option value="Deluxe" <%="Deluxe" .equals(selectedRoom) ? "selected" : "" %>>Deluxe
                                    Room - $150/night</option>
                                <option value="Suite" <%="Suite" .equals(selectedRoom) ? "selected" : "" %>>Premium
                                    Suite - $250/night</option>
                            </select>

                            <label>Check-In Date:</label>
                            <input type="date" name="checkIn" required>

                            <label>Check-Out Date:</label>
                            <input type="date" name="checkOut" required>

                            <input type="submit" value="Check Availability & Book" class="btn">
                    </form>
        </div>
    </body>

    </html>