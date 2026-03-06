package com.oceanview;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

public class BillCalculator {

    public static double calculateBill(String roomType, String checkInStr, String checkOutStr, double roomPrice) {
        LocalDate checkIn = LocalDate.parse(checkInStr);
        LocalDate checkOut = LocalDate.parse(checkOutStr);

        long nights = ChronoUnit.DAYS.between(checkIn, checkOut);

        if (nights <= 0) {
            nights = 1; // Minimum 1 night charge usually, or handle invalid dates earlier
        }

        double subTotal = roomPrice * nights;
        double tax = subTotal * 0.10; // 10% tax

        return subTotal + tax;
    }
}
