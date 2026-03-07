package com.oceanview;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {

    public static String lastError = "";

    public User validateUser(String username, String password) {
        lastError = "";
        String query = "SELECT * FROM users WHERE username = ? AND password = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, username);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new User(rs.getInt("userId"), rs.getString("username"), rs.getString("role"));
                }
            }
        } catch (Exception e) {
            lastError = e.getClass().getName() + ": " + e.getMessage();
            e.printStackTrace();
        }
        return null;
    }

    public boolean registerUser(String username, String password, String role, String phone) {
        lastError = "";
        String query = "INSERT INTO users (username, password, role, phone) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, role);
            ps.setString(4, phone);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public double getRoomPrice(String roomType) {
        String query = "SELECT price FROM rooms WHERE roomType = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, roomType);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("price");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public int getRoomCapacity(String roomType) {
        String query = "SELECT capacity FROM rooms WHERE roomType = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, roomType);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("capacity");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 3; // Fallback
    }

    public boolean isRoomAvailable(String roomType, String checkIn, String checkOut) {
        String query = "SELECT COUNT(*) FROM reservations WHERE roomType = ? AND " +
                "(checkIn < ? AND checkOut > ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, roomType);
            ps.setString(2, checkOut); // Ends after the new booking starts
            ps.setString(3, checkIn); // Starts before the new booking ends
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int bookedCount = rs.getInt(1);
                    int capacity = getRoomCapacity(roomType);
                    return bookedCount < capacity; // True if there space left
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public int createReservation(String username, String guestName, String email, String phone, String roomType,
            String checkIn,
            String checkOut,
            double totalBill) {
        String query = "INSERT INTO reservations (username, guestName, email, phone, roomType, checkIn, checkOut, totalBill) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, username);
            ps.setString(2, guestName);
            ps.setString(3, email);
            ps.setString(4, phone);
            ps.setString(5, roomType);
            ps.setString(6, checkIn);
            ps.setString(7, checkOut);
            ps.setDouble(8, totalBill);

            int affectedRows = ps.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        int resId = rs.getInt(1);
                        createBill(resId, totalBill);
                        return resId;
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    private void createBill(int reservationId, double amount) {
        String query = "INSERT INTO bills (reservationId, amount) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, reservationId);
            ps.setDouble(2, amount);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<String[]> getAllReservations() {
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM reservations";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String[] res = new String[] {
                        String.valueOf(rs.getInt("reservationId")),
                        rs.getString("guestName"),
                        rs.getString("email"),
                        rs.getString("roomType"),
                        rs.getString("checkIn"),
                        rs.getString("checkOut"),
                        String.valueOf(rs.getDouble("totalBill"))
                };
                list.add(res);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<String[]> getReservationsByUsername(String username) {
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM reservations WHERE username = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String[] res = new String[] {
                            String.valueOf(rs.getInt("reservationId")),
                            rs.getString("guestName"),
                            rs.getString("email"),
                            rs.getString("roomType"),
                            rs.getString("checkIn"),
                            rs.getString("checkOut"),
                            String.valueOf(rs.getDouble("totalBill"))
                    };
                    list.add(res);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean cancelReservation(int reservationId) {
        String query = "DELETE FROM reservations WHERE reservationId = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, reservationId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
