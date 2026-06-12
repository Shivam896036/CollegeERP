package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Marks;
import java.sql.Connection;
import java.sql.PreparedStatement;
    import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class MarksDAO {

    public boolean addMarks(Marks m) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Marks(StudentID,SubjectID,ExamID,MarksObtained) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, m.getStudentId());
            ps.setInt(2, m.getSubjectId());
            ps.setInt(3, m.getExamId());
            ps.setInt(4, m.getMarksObtained());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }


public List<Marks> getAllMarks() {

    List<Marks> list = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Marks";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while(rs.next()) {

            Marks m = new Marks();

            m.setMarkId(rs.getInt("MarkID"));
            m.setStudentId(rs.getInt("StudentID"));
            m.setSubjectId(rs.getInt("SubjectID"));
            m.setExamId(rs.getInt("ExamID"));
            m.setMarksObtained(rs.getInt("MarksObtained"));

            list.add(m);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
public int getTotalMarksByStudent(int studentId) {

    int total = 0;

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "SELECT SUM(MarksObtained) FROM Marks WHERE StudentID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, studentId);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            total = rs.getInt(1);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return total;
}
}