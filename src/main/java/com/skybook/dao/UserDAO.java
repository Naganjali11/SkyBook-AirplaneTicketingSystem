package com.skybook.dao;

import com.skybook.model.User;
import java.sql.*;

public class UserDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/skybook_db";
    private String jdbcUsername = "root";
    private String jdbcPassword = "Naga@123";

    private static final String SELECT_BY_EMAIL_PASSWORD =
        "SELECT id, full_name, email, password, role FROM users WHERE email = ? AND password = ?";

    // >>> ADD THIS NEW CONSTANT AND METHOD HERE <<<
    private static final String INSERT_SQL =
        "INSERT INTO users (full_name, email, password, role) VALUES (?, ?, ?, ?)";

    public void saveUser(User user) throws SQLException {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_SQL)) {

            ps.setString(1, user.getFullName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getRole());
            ps.executeUpdate();
        }
    }
    // <<< END NEW CODE >>>

    private Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    public User validateUser(String email, String password) throws SQLException {
        User user = null;

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_EMAIL_PASSWORD)) {

            ps.setString(1, email);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    user = new User();
                    user.setId(rs.getInt("id"));
                    user.setFullName(rs.getString("full_name"));
                    user.setEmail(rs.getString("email"));
                    user.setPassword(rs.getString("password"));
                    user.setRole(rs.getString("role"));
                }
            }
        }
        return user;
    }
}
