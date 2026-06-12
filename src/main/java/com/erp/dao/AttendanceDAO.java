package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Attendance;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AttendanceDAO {

    public boolean addAttendance(Attendance a) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Attendance(StudentID,AttendanceDate,Status) VALUES(?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, a.getStudentId());
            ps.setString(2, a.getAttendanceDate());
            ps.setString(3, a.getStatus());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    public List<Attendance> getAllAttendance() {

    List<Attendance> list = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Attendance";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while(rs.next()) {

            Attendance a = new Attendance();

            a.setAttendanceId(rs.getInt("AttendanceID"));
            a.setStudentId(rs.getInt("StudentID"));
            a.setAttendanceDate(rs.getString("AttendanceDate"));
            a.setStatus(rs.getString("Status"));

            list.add(a);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
}