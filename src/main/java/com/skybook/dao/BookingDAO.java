package com.skybook.dao;

import com.skybook.model.Booking;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    private static final String JDBC_URL  = "jdbc:mysql://localhost:3306/skybook_db";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = "Naga@123";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("MySQL Driver loaded (BookingDAO)");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    // Create new booking and reduce available seats
    public boolean createBooking(Booking booking) {
        String insertSql      = "INSERT INTO flight_bookings " +
                "(flight_id, passenger_name, passenger_email, passenger_phone, seats_booked) " +
                "VALUES (?, ?, ?, ?, ?)";
        String updateSeatsSql = "UPDATE flights SET available_seats = available_seats - ? " +
                "WHERE id = ?";

        Connection conn = null;
        try {
            conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
            conn.setAutoCommit(false);

            // Insert booking
            try (PreparedStatement pstmt = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {
                pstmt.setInt(1, booking.getFlightId());
                pstmt.setString(2, booking.getPassengerName());
                pstmt.setString(3, booking.getPassengerEmail());
                pstmt.setString(4, booking.getPassengerPhone());
                pstmt.setInt(5, booking.getSeatsBooked());

                int rows = pstmt.executeUpdate();
                if (rows > 0) {
                    try (ResultSet rs = pstmt.getGeneratedKeys()) {
                        if (rs.next()) {
                            booking.setId(rs.getInt(1));
                        }
                    }
                }
            }

            // Reduce seats in flights table
            try (PreparedStatement updateStmt = conn.prepareStatement(updateSeatsSql)) {
                updateStmt.setInt(1, booking.getSeatsBooked());
                updateStmt.setInt(2, booking.getFlightId());
                updateStmt.executeUpdate();
            }

            conn.commit();
            return true;
        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            e.printStackTrace();
            return false;
        } finally {
            if (conn != null) {
                try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        }
    }

    // Convenience overload
    public boolean createBooking(int flightId, String name, String email, String phone, int seats) {
        Booking booking = new Booking();
        booking.setFlightId(flightId);
        booking.setPassengerName(name);
        booking.setPassengerEmail(email);
        booking.setPassengerPhone(phone);
        booking.setSeatsBooked(seats);
        return createBooking(booking);
    }

    // Get all bookings for admin page
    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT * FROM flight_bookings ORDER BY booking_time DESC";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                Booking b = new Booking();
                b.setId(rs.getInt("id"));
                b.setFlightId(rs.getInt("flight_id"));
                b.setPassengerName(rs.getString("passenger_name"));
                b.setPassengerEmail(rs.getString("passenger_email"));
                b.setPassengerPhone(rs.getString("passenger_phone"));
                b.setSeatsBooked(rs.getInt("seats_booked"));
                b.setBookingTime(rs.getTimestamp("booking_time"));
                bookings.add(b);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    // Get single booking by id
    public Booking getBookingById(int id) {
        String sql = "SELECT * FROM flight_bookings WHERE id = ?";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Booking b = new Booking();
                    b.setId(rs.getInt("id"));
                    b.setFlightId(rs.getInt("flight_id"));
                    b.setPassengerName(rs.getString("passenger_name"));
                    b.setPassengerEmail(rs.getString("passenger_email"));
                    b.setPassengerPhone(rs.getString("passenger_phone"));
                    b.setSeatsBooked(rs.getInt("seats_booked"));
                    b.setBookingTime(rs.getTimestamp("booking_time"));
                    return b;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateBooking(Booking booking) {
        String sql = "UPDATE flight_bookings " +
                     "SET passenger_name = ?, " +
                     "    passenger_email = ?, " +
                     "    passenger_phone = ?, " +
                     "    seats_booked = ? " +
                     "WHERE id = ?";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, booking.getPassengerName());
            pstmt.setString(2, booking.getPassengerEmail());
            pstmt.setString(3, booking.getPassengerPhone());
            pstmt.setInt(4, booking.getSeatsBooked());
            pstmt.setInt(5, booking.getId());

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


    // Cancel booking: delete row and return seats to flight
    public boolean cancelBooking(int bookingId) {
        String selectSql      = "SELECT flight_id, seats_booked FROM flight_bookings WHERE id = ?";
        String deleteSql      = "DELETE FROM flight_bookings WHERE id = ?";
        String updateSeatsSql = "UPDATE flights SET available_seats = available_seats + ? WHERE id = ?";

        Connection conn = null;
        try {
            conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
            conn.setAutoCommit(false);

            int flightId = 0;
            int seats    = 0;

            // Get flight_id and seats_booked
            try (PreparedStatement ps = conn.prepareStatement(selectSql)) {
                ps.setInt(1, bookingId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        flightId = rs.getInt("flight_id");
                        seats    = rs.getInt("seats_booked");
                    } else {
                        return false;
                    }
                }
            }

            // Delete booking
            try (PreparedStatement psDel = conn.prepareStatement(deleteSql)) {
                psDel.setInt(1, bookingId);
                psDel.executeUpdate();
            }

            // Increase available seats back
            try (PreparedStatement psUpd = conn.prepareStatement(updateSeatsSql)) {
                psUpd.setInt(1, seats);
                psUpd.setInt(2, flightId);
                psUpd.executeUpdate();
            }

            conn.commit();
            return true;
        } catch (Exception e) {
            if (conn != null) {
                try { conn.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
            }
            e.printStackTrace();
            return false;
        } finally {
            if (conn != null) {
                try { conn.close(); } catch (Exception e) { e.printStackTrace(); }
            }
        }
    }

    // Get all bookings for a specific customer (by email)
    public List<Booking> getBookingsByEmail(String email) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT * FROM flight_bookings " +
                     "WHERE passenger_email = ? " +
                     "ORDER BY booking_time DESC";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, email);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Booking b = new Booking();
                    b.setId(rs.getInt("id"));
                    b.setFlightId(rs.getInt("flight_id"));
                    b.setPassengerName(rs.getString("passenger_name"));
                    b.setPassengerEmail(rs.getString("passenger_email"));
                    b.setPassengerPhone(rs.getString("passenger_phone"));
                    b.setSeatsBooked(rs.getInt("seats_booked"));
                    b.setBookingTime(rs.getTimestamp("booking_time"));
                    bookings.add(b);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
}
