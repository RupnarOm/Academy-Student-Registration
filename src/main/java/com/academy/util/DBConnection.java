package com.academy.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    public static Connection getConnection()  throws SQLException {
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
} catch (ClassNotFoundException e) {
    throw new SQLException("MySQL Driver not found", e);
}
        String url = "jdbc:mysql://localhost:3306/academy3_db";
        String username = "root";
        String password = "DB Password";

        return DriverManager.getConnection(url, username, password);
    }

    public static void main(String[] args) {

        try (Connection con = getConnection()) {

            System.out.println("Database Connected Successfully!");

        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }
}