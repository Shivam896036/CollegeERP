package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Hostel;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class HostelDAO {

    public boolean addHostel(Hostel h) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Hostel(StudentName,HostelName,RoomNo,FeeStatus) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, h.getStudentName());
            ps.setString(2, h.getHostelName());
            ps.setString(3, h.getRoomNo());
            ps.setString(4, h.getFeeStatus());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<Hostel> getAllHostels() {

        List<Hostel> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM Hostel";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                Hostel h = new Hostel();

                h.setHostelId(rs.getInt("HostelID"));
                h.setStudentName(rs.getString("StudentName"));
                h.setHostelName(rs.getString("HostelName"));
                h.setRoomNo(rs.getString("RoomNo"));
                h.setFeeStatus(rs.getString("FeeStatus"));

                list.add(h);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public Hostel getHostelById(int id) {

    Hostel h = null;

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Hostel WHERE HostelID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            h = new Hostel();

            h.setHostelId(rs.getInt("HostelID"));
            h.setStudentName(rs.getString("StudentName"));
            h.setHostelName(rs.getString("HostelName"));
            h.setRoomNo(rs.getString("RoomNo"));
            h.setFeeStatus(rs.getString("FeeStatus"));
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return h;
}

public boolean updateHostel(Hostel h) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "UPDATE Hostel SET StudentName=?, HostelName=?, RoomNo=?, FeeStatus=? WHERE HostelID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, h.getStudentName());
        ps.setString(2, h.getHostelName());
        ps.setString(3, h.getRoomNo());
        ps.setString(4, h.getFeeStatus());
        ps.setInt(5, h.getHostelId());

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}

public boolean deleteHostel(int id) {

    try {

        Connection con = DBConnection.getConnection();

        String sql = "DELETE FROM Hostel WHERE HostelID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}
}