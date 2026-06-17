package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Placement;
import java.sql.Connection;
import java.sql.PreparedStatement;
   import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class PlacementDAO {

    public boolean addPlacement(Placement p) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Placement(StudentID,CompanyName,Package,Status) VALUES(?,?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setInt(1, p.getStudentId());
            ps.setString(2, p.getCompanyName());
            ps.setDouble(3, p.getPackageAmount());
            ps.setString(4, p.getStatus());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }
 

public List<Placement> getAllPlacements() {

    List<Placement> list = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Placement";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while(rs.next()) {

            Placement p = new Placement();

            p.setPlacementId(rs.getInt("PlacementID"));
            p.setStudentId(rs.getInt("StudentID"));
            p.setCompanyName(rs.getString("CompanyName"));
            p.setPackageAmount(rs.getDouble("Package"));
            p.setStatus(rs.getString("Status"));

            list.add(p);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
public Placement getPlacementById(int id) {

    Placement p = null;

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "SELECT * FROM Placement WHERE PlacementID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            p = new Placement();

            p.setPlacementId(rs.getInt("PlacementID"));
            p.setStudentId(rs.getInt("StudentID"));
            p.setCompanyName(rs.getString("CompanyName"));
            p.setPackageAmount(rs.getDouble("Package"));
            p.setStatus(rs.getString("Status"));
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return p;
}

public boolean updatePlacement(Placement p) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "UPDATE Placement SET StudentID=?, CompanyName=?, Package=?, Status=? WHERE PlacementID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setInt(1, p.getStudentId());
        ps.setString(2, p.getCompanyName());
        ps.setDouble(3, p.getPackageAmount());
        ps.setString(4, p.getStatus());
        ps.setInt(5, p.getPlacementId());

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}

public boolean deletePlacement(int id) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "DELETE FROM Placement WHERE PlacementID=?";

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