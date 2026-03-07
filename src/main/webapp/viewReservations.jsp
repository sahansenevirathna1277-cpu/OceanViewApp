<%@page import="java.util.List" %>
    <%@page import="com.oceanview.ReservationDAO" %>
        <%@page contentType="text/html" pageEncoding="UTF-8" %>

            <% /* Check login */ if (session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; }
                %>

                <!DOCTYPE html>
                <html>

                <head>
                    <meta charset="UTF-8">
                    <title>View Reservations - Ocean View Resort</title>
                    <link rel="stylesheet" type="text/css" href="css/style.css">
                </head>

                <body>

                    <jsp:include page="navbar.jsp" />

                    <div class="container">

                        <h2>All Reservations</h2>

                        <% String success=(String) session.getAttribute("successMessage"); if(success !=null){ %>
                            <div class="success-msg">
                                <%= success %>
                            </div>
                            <% session.removeAttribute("successMessage"); } String error=(String)
                                session.getAttribute("errorMessage"); if(error !=null){ %>
                                <div class="error-msg">
                                    <%= error %>
                                </div>
                                <% session.removeAttribute("errorMessage"); } %>

                                    <table>

                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Guest Name</th>
                                                <th>Email</th>
                                                <th>Room Type</th>
                                                <th>Check In</th>
                                                <th>Check Out</th>
                                                <th>Total Bill ($)</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>

                                        <tbody>

                                            <% ReservationDAO dao=new ReservationDAO(); List<String[]> list =
                                                dao.getAllReservations();

                                                for(String[] row : list){
                                                %>

                                                <tr>

                                                    <td>
                                                        <%= row[0] %>
                                                    </td>
                                                    <td>
                                                        <%= row[1] %>
                                                    </td>
                                                    <td>
                                                        <%= row[2] %>
                                                    </td>
                                                    <td>
                                                        <%= row[3] %>
                                                    </td>
                                                    <td>
                                                        <%= row[4] %>
                                                    </td>
                                                    <td>
                                                        <%= row[5] %>
                                                    </td>
                                                    <td>
                                                        <%= String.format("%.2f", Double.parseDouble(row[6])) %>
                                                    </td>

                                                    <td>
                                                        <form action="CancelReservationServlet" method="POST"
                                                            style="margin:0;">
                                                            <input type="hidden" name="reservationId"
                                                                value="<%= row[0] %>">

                                                            <button type="submit" class="btn btn-danger"
                                                                onclick="return confirm('Are you sure you want to cancel this reservation?');">

                                                                Cancel

                                                            </button>

                                                        </form>
                                                    </td>

                                                </tr>

                                                <% } %>

                                        </tbody>
                                    </table>

                    </div>

                </body>

                </html>