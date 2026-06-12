package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Fee;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class FeeDAO {

    public boolean addFee(Fee f) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Fees(StudentID,Amount,FeeDate,Status) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, f.getStudentId());
            ps.setDouble(2, f.getAmount());
            ps.setString(3, f.getFeeDate());
            ps.setString(4, f.getStatus());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    public List<Fee> getAllFees() {

    List<Fee> list = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Fees";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while(rs.next()) {

            Fee f = new Fee();

            f.setFeeId(rs.getInt("FeeID"));
            f.setStudentId(rs.getInt("StudentID"));
            f.setAmount(rs.getDouble("Amount"));
            f.setFeeDate(rs.getString("FeeDate"));
            f.setStatus(rs.getString("Status"));

            list.add(f);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
}