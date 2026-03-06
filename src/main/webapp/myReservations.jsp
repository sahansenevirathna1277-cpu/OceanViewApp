<%@page import="java.util.List" %>
<%@page import="com.oceanview.ReservationDAO" %>
<%@page contentType="text/html" pageEncoding="UTF-8" %>

<% 
    // 1. Session Check Logic
    if (session.getAttribute("user") == null) { 
        response.sendRedirect("login.jsp"); 
        return; 
    } 
    
    com.oceanview.User user = (com.oceanview.User) session.getAttribute("user"); 
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Reservations - Ocean View Resort</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>

    <jsp:include page="navbar.jsp" />

    <div class="container">
        <h2>My Reservations</h2>

        <%-- 2. Message Handling --%>
        <% 
            String success = (String) session.getAttribute("successMessage"); 
            if (success != null) { 
        %>
            <div class="success-msg"><%= success %></div>
        <% 
            session.removeAttribute("successMessage"); 
            } 

            String error = (String) session.getAttribute("errorMessage"); 
            if (error != null) { 
        %>
            <div class="error-msg"><%= error %></div>
        <% 
            session.removeAttribute("errorMessage"); 
            } 
        %>

        <table>
            <thead>
                <tr>
                    <th>Reservation ID</th>
                    <th>Room Type</th>
                    <th>Check In</th>
                    <th>Check Out</th>
                    <th>Total Bill ($)</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    ReservationDAO dao = new ReservationDAO(); 
                    // Fetching reservations for the logged-in user 
                    List<String[]> list = dao.getReservationsByUsername(user.getUsername());

                    if (list == null || list.isEmpty()) { 
                %>
                    <tr>
                        <td colspan="6" class="text-center" style="padding: 2rem;">
                            You do not have any upcoming reservations.
                        </td>
                    </tr>
                <% 
                    } else { 
                        for (String[] row : list) { 
                %>
                    <tr>
                        <td>#<%= row[0] %></td>
                        <td><%= row[3] %></td>
                        <td><%= row[4] %></td>
                        <td><%= row[5] %></td>
                        <td>
                            <%= String.format("%.2f", Double.parseDouble(row[6])) %>
                        </td>
                        <td>
                            <form action="CancelReservationServlet" method="POST" style="margin:0;">
                                <input type="hidden" name="reservationId" value="<%= row[0] %>">
                                <button type="submit" class="btn btn-danger" 
                                        onclick="return confirm('Are you sure you want to cancel this reservation?');">
                                    Cancel
                                </button>
                            </form>
                        </td>
                    </tr>
                <% 
                        } 
                    } 
                %>
            </tbody>
        </table>

        <div class="text-center" style="margin-top: 2rem;">
            <a href="accommodations.jsp" class="btn">Book a New Room</a>
        </div>
    </div>

</body>
</html>