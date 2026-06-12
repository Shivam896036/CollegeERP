package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Subject;
import java.sql.Connection;
import java.sql.PreparedStatement;
    import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class SubjectDAO {

    public boolean addSubject(Subject s) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Subjects(SubjectName) VALUES(?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1, s.getSubjectName());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

public List<Subject> getAllSubjects() {

    List<Subject> list = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Subjects";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while(rs.next()) {

            Subject s = new Subject();

            s.setSubjectId(rs.getInt("SubjectID"));
            s.setSubjectName(rs.getString("SubjectName"));

            list.add(s);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
public int getSubjectCount() {

    int count = 0;

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT COUNT(*) FROM Subjects";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            count = rs.getInt(1);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return count;
}
}