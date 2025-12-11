package com.skybook.dao;

import com.skybook.model.Passenger;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PassengerDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/skybook_db";
    private String jdbcUsername = "root";
    private String jdbcPassword = "Naga@123";

    private static final String INSERT_SQL =
            "INSERT INTO passenger (first_name, last_name, email, phone, gender, passport_no, address) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?)";

    private static final String SELECT_BY_ID_SQL =
            "SELECT id, first_name, last_name, email, phone, gender, passport_no, address " +
            "FROM passenger WHERE id = ?";

    private static final String SELECT_ALL_SQL =
            "SELECT id, first_name, last_name, email, phone, gender, passport_no, address FROM passenger";

    private static final String UPDATE_SQL =
            "UPDATE passenger SET first_name=?, last_name=?, email=?, phone=?, gender=?, " +
            "passport_no=?, address=? WHERE id=?";

    private static final String DELETE_SQL =
            "DELETE FROM passenger WHERE id=?";

    public PassengerDAO() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // CREATE
    public void savePassenger(Passenger p) throws SQLException {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_SQL)) {

            ps.setString(1, p.getFirstName());
            ps.setString(2, p.getLastName());
            ps.setString(3, p.getEmail());
            ps.setString(4, p.getPhone());
            ps.setString(5, p.getGender());
            ps.setString(6, p.getPassportNumber());
            ps.setString(7, p.getAddress());

            ps.executeUpdate();
        }
    }

    // READ by id
    public Passenger getPassengerById(int id) throws SQLException {
        Passenger p = null;

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID_SQL)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    p = new Passenger();
                    p.setId(rs.getInt("id"));
                    p.setFirstName(rs.getString("first_name"));
                    p.setLastName(rs.getString("last_name"));
                    p.setEmail(rs.getString("email"));
                    p.setPhone(rs.getString("phone"));
                    p.setGender(rs.getString("gender"));
                    p.setPassportNumber(rs.getString("passport_no"));
                    p.setAddress(rs.getString("address"));
                }
            }
        }
        return p;
    }

    // READ all
    public List<Passenger> getAllPassengers() throws SQLException {
        List<Passenger> list = new ArrayList<>();

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL_SQL);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Passenger p = new Passenger();
                p.setId(rs.getInt("id"));
                p.setFirstName(rs.getString("first_name"));
                p.setLastName(rs.getString("last_name"));
                p.setEmail(rs.getString("email"));
                p.setPhone(rs.getString("phone"));
                p.setGender(rs.getString("gender"));
                p.setPassportNumber(rs.getString("passport_no"));
                p.setAddress(rs.getString("address"));
                list.add(p);
            }
        }
        return list;
    }

    // UPDATE
    public void updatePassenger(Passenger p) throws SQLException {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_SQL)) {

            ps.setString(1, p.getFirstName());
            ps.setString(2, p.getLastName());
            ps.setString(3, p.getEmail());
            ps.setString(4, p.getPhone());
            ps.setString(5, p.getGender());
            ps.setString(6, p.getPassportNumber());
            ps.setString(7, p.getAddress());
            ps.setInt(8, p.getId());

            ps.executeUpdate();
        }
    }

    // DELETE
    public void deletePassenger(int id) throws SQLException {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_SQL)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}
