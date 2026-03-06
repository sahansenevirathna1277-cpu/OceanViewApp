package com.oceanview;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        if (user == null || pass == null || user.trim().isEmpty() || pass.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Username and password cannot be empty!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        ReservationDAO dao = new ReservationDAO();
        User loggedInUser = dao.validateUser(user, pass);

        if (loggedInUser != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", loggedInUser);
            // Role-based routing logic
            if ("manager".equals(loggedInUser.getRole())) {
                session.setAttribute("admin", loggedInUser.getUsername()); // Backwards compat
                response.sendRedirect("managerDashboard.jsp");
            } else if ("staff".equals(loggedInUser.getRole())) {
                session.setAttribute("admin", loggedInUser.getUsername()); // Backwards compat
                response.sendRedirect("staffDashboard.jsp");
            } else {
                response.sendRedirect("guestDashboard.jsp");
            }
        } else {
            String errorMsg = "Invalid username or password.";
            if (ReservationDAO.lastError != null && !ReservationDAO.lastError.isEmpty()) {
                errorMsg += " [DB ERROR: " + ReservationDAO.lastError + "]";
            }
            request.setAttribute("errorMessage", errorMsg);
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
