package com.oceanview;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AddStaffServlet")
public class AddStaffServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Security check: only managers can add staff
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        User loggedInUser = (User) session.getAttribute("user");
        if (loggedInUser == null || !"manager".equals(loggedInUser.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        String confirmPass = request.getParameter("confirmPassword");
        String phone = request.getParameter("phone");
        String role = "staff"; // Force role to staff

        if (user == null || pass == null || confirmPass == null || phone == null ||
                user.trim().isEmpty() || pass.trim().isEmpty() || phone.trim().isEmpty()) {
            request.setAttribute("errorMessage", "All fields are required!");
            request.getRequestDispatcher("addStaff.jsp").forward(request, response);
            return;
        }

        if (!pass.equals(confirmPass)) {
            request.setAttribute("errorMessage", "Passwords do not match!");
            request.getRequestDispatcher("addStaff.jsp").forward(request, response);
            return;
        }

        ReservationDAO dao = new ReservationDAO();
        boolean success = dao.registerUser(user, pass, role, phone);

        if (success) {
            request.setAttribute("successMessage", "Staff account '" + user + "' created successfully!");
            // Forward back to the form so they can add another, or see the success message
            request.getRequestDispatcher("addStaff.jsp").forward(request, response);
        } else {
            String errorMsg = "Registration failed. Username might already exist.";
            if (ReservationDAO.lastError != null && !ReservationDAO.lastError.isEmpty()) {
                errorMsg += " [DB ERROR: " + ReservationDAO.lastError + "]";
            }
            request.setAttribute("errorMessage", errorMsg);
            request.getRequestDispatcher("addStaff.jsp").forward(request, response);
        }
    }
}
