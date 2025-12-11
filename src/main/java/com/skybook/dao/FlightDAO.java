package com.skybook.dao;

import com.skybook.model.Flight;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FlightDAO {

    private static final String JDBC_URL  = "jdbc:mysql://localhost:3306/skybook_db";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = "Naga@123";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("MySQL Driver loaded (FlightDAO)");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    // Get all flights (for admin flights list) – including airline name
    public List<Flight> getAllFlights() {
        List<Flight> flights = new ArrayList<>();
        String sql = "SELECT f.*, a.name AS airline_name " +
                     "FROM flights f " +
                     "JOIN airlines a ON f.airline_id = a.id";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                flights.add(mapRowToFlight(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flights;
    }

    // Search flights for user (with airline name)
    public List<Flight> searchFlights(String sourceCity, String destCity) {
        List<Flight> flights = new ArrayList<>();
        String sql = "SELECT f.*, a.name AS airline_name " +
                     "FROM flights f " +
                     "JOIN airlines a ON f.airline_id = a.id " +
                     "WHERE f.source_city = ? AND f.dest_city = ? AND f.available_seats > 0";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, sourceCity);
            pstmt.setString(2, destCity);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    flights.add(mapRowToFlight(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flights;
    }

    // Single flight by id – can use simple SELECT; airlineName set only if column present
    public Flight getFlightById(int id) {
        String sql = "SELECT f.*, a.name AS airline_name " +
                     "FROM flights f " +
                     "JOIN airlines a ON f.airline_id = a.id " +
                     "WHERE f.id = ?";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapRowToFlight(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Decrease available seats after booking
    public boolean updateAvailableSeats(int flightId, int seatsToBook) {
        String sql = "UPDATE flights " +
                     "SET available_seats = available_seats - ? " +
                     "WHERE id = ? AND available_seats >= ?";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, seatsToBook);
            pstmt.setInt(2, flightId);
            pstmt.setInt(3, seatsToBook);

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Optional helper for cancel (you already use BookingDAO.cancelBooking)
    public boolean increaseAvailableSeats(int flightId, int seatsToAdd) {
        String sql = "UPDATE flights SET available_seats = available_seats + ? WHERE id = ?";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, seatsToAdd);
            pstmt.setInt(2, flightId);

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Insert new flight (unchanged from earlier, still using airline_id foreign key)
    public boolean insertFlight(Flight flight) {
        String sql = "INSERT INTO flights " +
                "(airline_id, flight_number, source_city, dest_city, " +
                "departure_time, arrival_time, total_seats, available_seats, price, status) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, flight.getAirlineId());
            pstmt.setString(2, flight.getFlightNumber());
            pstmt.setString(3, flight.getSourceCity());
            pstmt.setString(4, flight.getDestCity());
            pstmt.setTimestamp(5, flight.getDepartureTime());
            pstmt.setTimestamp(6, flight.getArrivalTime());
            pstmt.setInt(7, flight.getTotalSeats());
            pstmt.setInt(8, flight.getAvailableSeats());
            pstmt.setDouble(9, flight.getPrice());
            pstmt.setString(10, flight.getStatus());

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Map a row to Flight, including airlineName when present
    private Flight mapRowToFlight(ResultSet rs) throws SQLException {
        Flight flight = new Flight();
        flight.setId(rs.getInt("id"));
        flight.setAirlineId(rs.getInt("airline_id"));
        flight.setFlightNumber(rs.getString("flight_number"));
        flight.setSourceCity(rs.getString("source_city"));
        flight.setDestCity(rs.getString("dest_city"));
        flight.setDepartureTime(rs.getTimestamp("departure_time"));
        flight.setArrivalTime(rs.getTimestamp("arrival_time"));
        flight.setTotalSeats(rs.getInt("total_seats"));
        flight.setAvailableSeats(rs.getInt("available_seats"));
        flight.setPrice(rs.getDouble("price"));
        flight.setStatus(rs.getString("status"));
        // airline_name alias from JOIN
        try {
            String airlineName = rs.getString("airline_name");
            flight.setAirlineName(airlineName);
        } catch (SQLException e) {
            // ignore if column not present
        }
        return flight;
    }
}
