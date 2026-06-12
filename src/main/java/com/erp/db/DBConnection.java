package com.erp.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        Connection con = null;

        try {

            Class.forName(
            "com.microsoft.sqlserver.jdbc.SQLServerDriver");

            con = DriverManager.getConnection(
            "jdbc:sqlserver://localhost:1433;databaseName=CollegeERP;encrypt=true;trustServerCertificate=true",
            "sa",
            "12345678");

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}