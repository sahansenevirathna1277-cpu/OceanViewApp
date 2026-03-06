<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Ocean View Resort - Login</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>

    <body>
        <jsp:include page="navbar.jsp" />

        <div class="form-container">
            <h2>Login to Ocean View</h2>

            <%-- 1. Success Message (from Session) --%>
                <% String success=(String) session.getAttribute("successMessage"); if (success !=null) { %>
                    <div class="success-msg">
                        <%= success %>
                    </div>
                    <% session.removeAttribute("successMessage"); } %>

                        <%-- 2. Error Message (from Request) --%>
                            <% String error=(String) request.getAttribute("errorMessage"); if (error !=null) { %>
                                <div class="error-msg">
                                    <%= error %>
                                </div>
                                <% } %>

                                    <form action="LoginServlet" method="POST">
                                        <label for="username">Username:</label>
                                        <input type="text" id="username" name="username" required>

                                        <label for="password">Password:</label>
                                        <input type="password" id="password" name="password" required>

                                        <input type="submit" value="Login" class="btn">
                                    </form>

                                    <p class="text-center" style="margin-top: 1.5rem;">
                                        New guest? <a href="register.jsp"
                                            style="color: #fca311; font-weight: 600;">Create an Account</a>
                                    </p>
        </div>
    </body>

    </html>