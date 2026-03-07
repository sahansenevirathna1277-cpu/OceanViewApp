<%@page import="com.oceanview.User" %>
    <%@page contentType="text/html" pageEncoding="UTF-8" %>

        <% User loggedInUser=(User) session.getAttribute("user"); %>

            <div class="navbar">
                <h2>Ocean View Resort</h2>

                <div>
                    <a href="index.jsp">Home</a>
                    <a href="accommodations.jsp">Accommodations</a>

                    <% if (loggedInUser !=null) { %>

                        <%-- Dynamic Dashboard Routing --%>
                            <% if ("manager".equals(loggedInUser.getRole())) { %>
                                <a href="managerDashboard.jsp" style="font-weight: 600; color: #ffb703;">Dashboard</a>
                                <% } else if ("staff".equals(loggedInUser.getRole())) { %>
                                    <a href="staffDashboard.jsp" style="font-weight: 600; color: #ffb703;">Dashboard</a>
                                    <% } else { %>
                                        <a href="guestDashboard.jsp"
                                            style="font-weight: 600; color: #ffb703;">Dashboard</a>
                                        <% } %>

                                            <a href="LogoutServlet" class="logout-link">Logout</a>

                                            <% } else { %>

                                                <a href="login.jsp" style="font-weight: 600;">Login / Register</a>

                                                <% } %>
                </div>
            </div>