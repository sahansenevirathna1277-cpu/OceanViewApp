<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <% com.oceanview.User user=(com.oceanview.User) session.getAttribute("user"); if (user==null ||
        !"manager".equals(user.getRole())) { response.sendRedirect("login.jsp"); return; } %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Manager Dashboard - Ocean View Resort</title>
            <link rel="stylesheet" type="text/css" href="css/style.css">
        </head>

        <body>
            <div class="navbar">
                <h2>Ocean View Resort Admin</h2>
                <div>
                    Welcome Manager, <%= user.getUsername() %> |
                        <a href="LogoutServlet">Logout</a>
                </div>
            </div>
            <div class="container">
                <h2>Manager Dashboard</h2>
                <div class="dashboard-links">
                    <a href="viewReservations.jsp" class="dashboard-card">Manage All Reservations</a>
                    <a href="addStaff.jsp" class="dashboard-card">Add New Staff Account</a>
                    <a href="report.jsp" class="dashboard-card">Financial Reports & Totals</a>
                </div>
            </div>
        </body>

        </html>