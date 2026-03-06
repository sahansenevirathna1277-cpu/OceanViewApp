<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Register - Ocean View Resort</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>

    <body>
        <jsp:include page="navbar.jsp" />
        <div class="form-container">
            <h2>Create an Account</h2>
            <% String error=(String) request.getAttribute("errorMessage"); if(error !=null) { %>
                <div class="error-msg">
                    <%= error %>
                </div>
                <% } %>

                    <form action="RegisterServlet" method="POST">
                        <label>Username:</label>
                        <input type="text" name="username" required>

                        <label>Phone Number:</label>
                        <input type="text" name="phone" required>

                        <label>Role:</label>
                        <select name="role" required>
                            <option value="guest">Guest</option>
                            <option value="staff">Staff (Front Desk)</option>
                            <option value="manager">Manager (Admin)</option>
                        </select>

                        <label>Password:</label>
                        <input type="password" name="password" required>

                        <label>Confirm Password:</label>
                        <input type="password" name="confirmPassword" required>

                        <input type="submit" value="Register Account" class="btn">
                    </form>
                    <p class="text-center" style="margin-top: 1.5rem;">
                        Already have an account? <a href="login.jsp" style="color: #fca311; font-weight: 600;">Login
                            Here</a>
                    </p>
        </div>
    </body>

    </html>