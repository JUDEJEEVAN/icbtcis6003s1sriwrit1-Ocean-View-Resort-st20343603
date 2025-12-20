package com.oceanview.resort.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DatabaseManager {

    private static DatabaseManager instance;
    private static final String DB_PATH = System.getProperty("user.home") + "/oceanview-resort.db";
    private static final String DB_URL  = "jdbc:sqlite:" + DB_PATH;

    private DatabaseManager() {
        initializeDatabase();
    }

    public static synchronized DatabaseManager getInstance() {
        if (instance == null) {
            instance = new DatabaseManager();
        }
        return instance;
    }

    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(DB_URL);
    }

    private void initializeDatabase() {
        String createUsers =
            "CREATE TABLE IF NOT EXISTS users (" +
            "  id          INTEGER PRIMARY KEY AUTOINCREMENT," +
            "  username    TEXT NOT NULL UNIQUE," +
            "  password    TEXT NOT NULL," +
            "  full_name   TEXT NOT NULL," +
            "  created_at  TEXT DEFAULT (datetime('now'))" +
            ")";

        String createReservations =
            "CREATE TABLE IF NOT EXISTS reservations (" +
            "  id                 INTEGER PRIMARY KEY AUTOINCREMENT," +
            "  reservation_number TEXT NOT NULL UNIQUE," +
            "  guest_name         TEXT NOT NULL," +
            "  address            TEXT NOT NULL," +
            "  contact_number     TEXT NOT NULL," +
            "  room_type          TEXT NOT NULL," +
            "  check_in_date      TEXT NOT NULL," +
            "  check_out_date     TEXT NOT NULL," +
            "  status             TEXT DEFAULT 'ACTIVE'," +
            "  created_at         TEXT DEFAULT (datetime('now'))" +
            ")";

        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement()) {
            stmt.execute(createUsers);
            stmt.execute(createReservations);
            seedDefaultUsers(conn);
        } catch (SQLException e) {
            throw new RuntimeException("Database initialisation failed: " + e.getMessage(), e);
        }
    }

    private void seedDefaultUsers(Connection conn) throws SQLException {
        String countSql = "SELECT COUNT(*) FROM users";
        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(countSql)) {
            if (rs.getInt(1) == 0) {
                String insertSql = "INSERT INTO users (username, password, full_name) VALUES (?, ?, ?)";
                try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                    ps.setString(1, "admin");
                    ps.setString(2, PasswordUtil.hash("admin123"));
                    ps.setString(3, "System Administrator");
                    ps.executeUpdate();

                    ps.setString(1, "staff");
                    ps.setString(2, PasswordUtil.hash("staff123"));
                    ps.setString(3, "Front Desk Staff");
                    ps.executeUpdate();
                }
            }
        }
    }
}
