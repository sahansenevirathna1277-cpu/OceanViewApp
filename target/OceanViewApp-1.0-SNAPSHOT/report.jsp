<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.oceanview.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // Check if user logged in
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int totalBookings = 0;
    double totalRevenue = 0.0;

    try {

        Connection conn = DBConnection.getConnection();

        PreparedStatement ps = conn.prepareStatement(
        "SELECT COUNT(*) AS total, SUM(totalBill) AS rev FROM reservations");

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            totalBookings = rs.getInt("total");
            totalRevenue = rs.getDouble("rev");
        }

        rs.close();
        ps.close();
        conn.close();

    } catch(Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Reports - Ocean View Resort</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>

<body>

<div class="navbar">
    <h2>Ocean View Resort Admin</h2>
    <div>
        <a href="managerDashboard.jsp">Dashboard</a> |
        <a href="login.jsp">Logout</a>
    </div>
</div>

<div class="container">

<h2>System Reports</h2>

<div class="dashboard-links" style="margin-top: 2rem;">

<div class="dashboard-card" style="background: var(--success);">
<h3>Total Bookings</h3>
<h1><%= totalBookings %></h1>
</div>

<div class="dashboard-card" style="background: var(--primary-color);">
<h3>Total Revenue</h3>
<h1>$<%= String.format("%.2f", totalRevenue) %></h1>
</div>

</div>

<div style="margin-top: 2rem; text-align: center;">
<button class="btn"
style="width:auto;padding:10px 30px;"
onclick="window.print()">

Print Report

</button>
</div>

</div>

</body>
</html>