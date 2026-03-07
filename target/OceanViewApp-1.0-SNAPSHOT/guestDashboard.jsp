<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <% com.oceanview.User user=(com.oceanview.User) session.getAttribute("user"); if (user==null ||
        !"guest".equals(user.getRole())) { response.sendRedirect("login.jsp"); return; } %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>My Account - Ocean View Resort</title>
            <link rel="stylesheet" type="text/css" href="css/style.css">
        </head>

        <body>
            <div class="navbar">
                <h2>Ocean View Resort</h2>
                <div>
                    Welcome, <%= user.getUsername() %> |
                        <a href="index.jsp">Home</a> |
                        <a href="login.jsp">Logout</a>
                </div>
            </div>
            <div class="container">
                <h2>Guest Dashboard</h2>
                <p class="text-center" style="margin-bottom: 2rem;">Welcome back! Here you can quickly access the
                    booking portal to plan your next coastal escape.</p>
                <div class="dashboard-links">
                    <a href="accommodations.jsp" class="dashboard-card">View Accommodations</a>
                    <a href="reservation.jsp" class="dashboard-card">Book a New Room</a>
                    <a href="myReservations.jsp" class="dashboard-card" style="border-left: 5px solid #023e8a;">My
                        Reservations</a>
                </div>
            </div>
        </body>

        </html>