
package com.foodify.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://localhost:3308/foodify_db";

    private static final String USERNAME =
            System.getenv("FOODIFY_DB_USERNAME");

    private static final String PASSWORD =
            System.getenv("FOODIFY_DB_PASSWORD");

    public static Connection getConnection() {

        Connection con = null;

        try {
            if (USERNAME == null || PASSWORD == null) {
                throw new IllegalStateException(
                    "Database environment variables are missing."
                );
            }

            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    URL, USERNAME, PASSWORD);

            System.out.println("Database connected successfully!");

        } catch (ClassNotFoundException |
                 SQLException |
                 IllegalStateException e) {

            e.printStackTrace();
        }

        return con;
    }
}
