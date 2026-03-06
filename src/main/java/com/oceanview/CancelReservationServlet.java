package com.oceanview;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/CancelReservationServlet")
public class CancelReservationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String resIdStr = request.getParameter("reservationId");
        if (resIdStr != null && !resIdStr.isEmpty()) {
            try {
                int resId = Integer.parseInt(resIdStr);
                ReservationDAO dao = new ReservationDAO();
                boolean success = dao.cancelReservation(resId);

                if (success) {
                    session.setAttribute("successMessage", "Reservation " + resId + " cancelled successfully.");
                } else {
                    session.setAttribute("errorMessage", "Could not find reservation to cancel.");
                }
            } catch (NumberFormatException e) {
                session.setAttribute("errorMessage", "Invalid Reservation ID.");
            }
        }
        response.sendRedirect("viewReservations.jsp");
    }
}
