package com.erp.dao;

import com.erp.db.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    public boolean login(String username,
                         String password) {

        try {

            Connection con =
            DBConnection.getConnection();

            String sql =
            "SELECT * FROM Users WHERE Username=? AND Password=?";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs =
            ps.executeQuery();

            return rs.next();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}