<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <% com.oceanview.User user=(com.oceanview.User) session.getAttribute("user"); if (user==null ||
        !"manager".equals(user.getRole())) { response.sendRedirect("login.jsp"); return; } %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Add Staff - Ocean View Resort</title>
            <link rel="stylesheet" type="text/css" href="css/style.css">
        </head>

        <body>
            <div class="navbar">
                <h2>Ocean View Resort Admin</h2>
                <div>
                    Welcome Manager, <%= user.getUsername() %> |
                        <a href="managerDashboard.jsp">Dashboard</a> |
                        <a href="LogoutServlet">Logout</a>
                </div>
            </div>
            <div class="form-container">
                <h2>Add New Staff Account</h2>
                <% String error=(String) request.getAttribute("errorMessage"); if (error !=null) { %>
                    <div class="error-msg">
                        <%= error %>
                    </div>
                    <% } %>
                        <% String success=(String) request.getAttribute("successMessage"); if (success !=null) { %>
                            <div class="success-msg"
                                style="color: green; background-color: #d4edda; padding: 10px; border: 1px solid #c3e6cb; border-radius: 5px; margin-bottom: 15px;">
                                <%= success %>
                            </div>
                            <% } %>

                                <form action="AddStaffServlet" method="POST">
                                    <label>Username:</label>
                                    <input type="text" name="username" required>

                                    <label>Phone Number:</label>
                                    <input type="text" name="phone" required>

                                    <input type="hidden" name="role" value="staff">

                                    <label>Password:</label>
                                    <input type="password" name="password" required>

                                    <label>Confirm Password:</label>
                                    <input type="password" name="confirmPassword" required>

                                    <input type="submit" value="Create Staff Account" class="btn">
                                </form>
            </div>
        </body>

        </html>