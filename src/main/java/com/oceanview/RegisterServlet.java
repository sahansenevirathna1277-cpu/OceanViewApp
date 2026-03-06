package com.oceanview;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        String confirmPass = request.getParameter("confirmPassword");
        String role = request.getParameter("role");
        String phone = request.getParameter("phone");

        if (role == null || (!role.equals("manager") && !role.equals("staff"))) {
            role = "guest"; // Default fallback
        }

        if (user == null || pass == null || confirmPass == null || phone == null ||
                user.trim().isEmpty() || pass.trim().isEmpty() || phone.trim().isEmpty()) {
            request.setAttribute("errorMessage", "All fields are required!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        if (!pass.equals(confirmPass)) {
            request.setAttribute("errorMessage", "Passwords do not match!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        ReservationDAO dao = new ReservationDAO();
        boolean success = dao.registerUser(user, pass, role, phone);

        if (success) {
            SMSService.sendSMS(phone,
                    "Welcome to Ocean View Resort! Your account '" + user + "' has been successfully created.");
            request.setAttribute("successMessage", "Registration successful! Please login.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            String errorMsg = "Registration failed. Username might already exist.";
            if (ReservationDAO.lastError != null && !ReservationDAO.lastError.isEmpty()) {
                errorMsg += " [DB ERROR: " + ReservationDAO.lastError + "]";
            }
            request.setAttribute("errorMessage", errorMsg);
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
