package com.oceanview;

import java.io.IOException;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ReservationServlet")
public class ReservationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String guestName = request.getParameter("guestName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String roomType = request.getParameter("roomType");
        String checkIn = request.getParameter("checkIn");
        String checkOut = request.getParameter("checkOut");

        if (guestName == null || email == null || phone == null || roomType == null || checkIn == null
                || checkOut == null ||
                guestName.isEmpty() || email.isEmpty() || phone.isEmpty() || roomType.isEmpty() || checkIn.isEmpty()
                || checkOut.isEmpty()) {
            request.setAttribute("errorMessage", "All fields are mandatory.");
            request.getRequestDispatcher("reservation.jsp").forward(request, response);
            return;
        }

        LocalDate inDate = LocalDate.parse(checkIn);
        LocalDate outDate = LocalDate.parse(checkOut);

        if (inDate.isBefore(LocalDate.now())) {
            request.setAttribute("errorMessage", "Check-in date cannot be in the past.");
            request.getRequestDispatcher("reservation.jsp").forward(request, response);
            return;
        }

        if (outDate.isBefore(inDate) || outDate.isEqual(inDate)) {
            request.setAttribute("errorMessage", "Check-out date must be after check-in date.");
            request.getRequestDispatcher("reservation.jsp").forward(request, response);
            return;
        }

        ReservationDAO dao = new ReservationDAO();
        if (!dao.isRoomAvailable(roomType, checkIn, checkOut)) {
            request.setAttribute("errorMessage",
                    "Room is not available for the selected dates. Double booking prevented.");
            request.getRequestDispatcher("reservation.jsp").forward(request, response);
            return;
        }

        // Extract Logged In Username
        String username = null;
        com.oceanview.User userObj = (com.oceanview.User) request.getSession().getAttribute("user");
        if (userObj != null) {
            username = userObj.getUsername();
        }

        double roomPrice = dao.getRoomPrice(roomType);
        double totalBill = BillCalculator.calculateBill(roomType, checkIn, checkOut, roomPrice);

        int resId = dao.createReservation(username, guestName, email, phone, roomType, checkIn, checkOut, totalBill);

        if (resId != -1) {

            // Trigger Simulated SMS
            String smsBody = "Hello " + guestName + "!\n" +
                    "Your booking for a " + roomType + " room is confirmed.\n" +
                    "Check-In: " + checkIn + "\n" +
                    "Check-Out: " + checkOut + "\n" +
                    "Reservation ID: #" + resId;
            SMSService.sendSMS(phone, smsBody);

            request.setAttribute("reservationId", resId);
            request.setAttribute("guestName", guestName);
            request.setAttribute("roomType", roomType);
            request.setAttribute("checkIn", checkIn);
            request.setAttribute("checkOut", checkOut);
            request.setAttribute("totalBill", totalBill);
            request.getRequestDispatcher("reservationSuccess.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "An error occurred while creating the reservation.");
            request.getRequestDispatcher("reservation.jsp").forward(request, response);
        }
    }
}
