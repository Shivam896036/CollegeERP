package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Assignment;
import java.sql.Connection;
import java.sql.PreparedStatement;
    import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;


public class AssignmentDAO {

    public boolean addAssignment(Assignment a) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Assignments(Title,Description,DueDate) VALUES(?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1, a.getTitle());
            ps.setString(2, a.getDescription());
            ps.setString(3, a.getDueDate());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

public List<Assignment> getAllAssignments() {

    List<Assignment> list = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Assignments";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while(rs.next()) {

            Assignment a = new Assignment();

            a.setAssignmentId(rs.getInt("AssignmentID"));
            a.setTitle(rs.getString("Title"));
            a.setDescription(rs.getString("Description"));
            a.setDueDate(rs.getString("DueDate"));

            list.add(a);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
public Assignment getAssignmentById(int id) {

    Assignment a = null;

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "SELECT * FROM Assignments WHERE AssignmentID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            a = new Assignment();

            a.setAssignmentId(
                rs.getInt("AssignmentID"));

            a.setTitle(
                rs.getString("Title"));

            a.setDescription(
                rs.getString("Description"));

            a.setDueDate(
                rs.getString("DueDate"));
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return a;
}

public boolean updateAssignment(Assignment a) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "UPDATE Assignments SET Title=?, Description=?, DueDate=? WHERE AssignmentID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setString(1, a.getTitle());
        ps.setString(2, a.getDescription());
        ps.setString(3, a.getDueDate());
        ps.setInt(4, a.getAssignmentId());

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}

public boolean deleteAssignment(int id) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "DELETE FROM Assignments WHERE AssignmentID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setInt(1, id);

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}
}