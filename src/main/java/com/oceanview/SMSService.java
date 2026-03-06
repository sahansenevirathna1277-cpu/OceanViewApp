package com.oceanview;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class SMSService {

    /**
     * Simulates sending an SMS message by printing a formatted receipt to the
     * server console.
     * 
     * @param phoneNumber The destination phone number.
     * @param message     The text content of the SMS.
     */
    public static void sendSMS(String phoneNumber, String message) {
        if (phoneNumber == null || phoneNumber.trim().isEmpty()) {
            System.out.println("[SMS SERVICE ERROR] Cannot send SMS. Phone number is missing.");
            return;
        }

        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));

        System.out.println("\n=======================================================");
        System.out.println("                 [ simulated SMS ]                     ");
        System.out.println("=======================================================");
        System.out.println("TIMESTAMP : " + timestamp);
        System.out.println("TARGET    : " + phoneNumber);
        System.out.println("SENDER    : Ocean View Resort");
        System.out.println("-------------------------------------------------------");
        System.out.println(message);
        System.out.println("=======================================================\n");
    }
}
