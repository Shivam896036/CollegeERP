package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Faculty;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class FacultyDAO {

    public boolean addFaculty(Faculty f) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Faculty(Name,Email,Mobile,Department) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, f.getName());
            ps.setString(2, f.getEmail());
            ps.setString(3, f.getMobile());
            ps.setString(4, f.getDepartment());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<Faculty> getAllFaculty() {

        List<Faculty> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM Faculty";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                Faculty f = new Faculty();

                f.setFacultyId(rs.getInt("FacultyID"));
                f.setName(rs.getString("Name"));
                f.setEmail(rs.getString("Email"));
                f.setMobile(rs.getString("Mobile"));
                f.setDepartment(rs.getString("Department"));

                list.add(f);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public Faculty getFacultyById(int id) {

    Faculty f = null;

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Faculty WHERE FacultyID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            f = new Faculty();

            f.setFacultyId(rs.getInt("FacultyID"));
            f.setName(rs.getString("Name"));
            f.setEmail(rs.getString("Email"));
            f.setMobile(rs.getString("Mobile"));
            f.setDepartment(rs.getString("Department"));
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return f;
}

public boolean updateFaculty(Faculty f) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "UPDATE Faculty SET Name=?, Email=?, Mobile=?, Department=? WHERE FacultyID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, f.getName());
        ps.setString(2, f.getEmail());
        ps.setString(3, f.getMobile());
        ps.setString(4, f.getDepartment());
        ps.setInt(5, f.getFacultyId());

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}

public boolean deleteFaculty(int id) {

    try {

        Connection con = DBConnection.getConnection();

        String sql = "DELETE FROM Faculty WHERE FacultyID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}
public int getFacultyCount() {

    int count = 0;

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT COUNT(*) FROM Faculty";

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