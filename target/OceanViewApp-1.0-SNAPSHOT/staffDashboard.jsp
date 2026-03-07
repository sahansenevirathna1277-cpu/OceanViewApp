<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <% com.oceanview.User user=(com.oceanview.User) session.getAttribute("user"); if (user==null ||
        !"staff".equals(user.getRole())) { response.sendRedirect("login.jsp"); return; } %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Staff Dashboard - Ocean View Resort</title>
            <link rel="stylesheet" type="text/css" href="css/style.css">
        </head>

        <body>
            <div class="navbar">
                <h2>Ocean View Resort Admin</h2>
                <div>
                    Welcome Staff, <%= user.getUsername() %> |
                        <a href="login.jsp">Logout</a>
                </div>
            </div>
            <div class="container">
                <h2>Front Desk Staff Dashboard</h2>
                <div class="dashboard-links">
                    <a href="viewReservations.jsp" class="dashboard-card">View & Cancel Reservations</a>
                    <a href="reservation.jsp" class="dashboard-card">Create New Walk-in Booking</a>
                </div>
            </div>
        </body>

        </html>