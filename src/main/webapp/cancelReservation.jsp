<%@page contentType="text/html" pageEncoding="UTF-8" %>

    <% /* Check login */ if (session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; }
        com.oceanview.User user=(com.oceanview.User) session.getAttribute("user"); %>

        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Cancel Reservation - Ocean View Resort</title>
            <link rel="stylesheet" type="text/css" href="css/style.css">
        </head>

        <body>

            <jsp:include page="navbar.jsp" />

            <div class="container center-form">

                <h2>Cancel Reservation</h2>

                <% String error=(String) session.getAttribute("errorMessage"); if (error !=null) { %>
                    <div class="error-msg">
                        <%= error %>
                    </div>
                    <% session.removeAttribute("errorMessage"); } String success=(String)
                        session.getAttribute("successMessage"); if (success !=null) { %>
                        <div class="success-msg">
                            <%= success %>
                        </div>
                        <% session.removeAttribute("successMessage"); } %>

                            <form action="CancelReservationServlet" method="POST">

                                <div class="form-group">
                                    <label>Enter Reservation ID to Cancel:</label>
                                    <input type="number" name="reservationId" required>
                                </div>

                                <button type="submit" class="btn btn-danger">
                                    Cancel Reservation
                                </button>

                            </form>

            </div>

        </body>

        </html>