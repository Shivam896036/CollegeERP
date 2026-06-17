package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Transport;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class TransportDAO {

    public boolean addTransport(Transport t) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Transport(BusNo,RouteName,DriverName,StudentName) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, t.getBusNo());
            ps.setString(2, t.getRouteName());
            ps.setString(3, t.getDriverName());
            ps.setString(4, t.getStudentName());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<Transport> getAllTransport() {

        List<Transport> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM Transport";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                Transport t = new Transport();

                t.setTransportId(rs.getInt("TransportID"));
                t.setBusNo(rs.getString("BusNo"));
                t.setRouteName(rs.getString("RouteName"));
                t.setDriverName(rs.getString("DriverName"));
                t.setStudentName(rs.getString("StudentName"));

                list.add(t);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public Transport getTransportById(int id) {

    Transport t = null;

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Transport WHERE TransportID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            t = new Transport();

            t.setTransportId(rs.getInt("TransportID"));
            t.setBusNo(rs.getString("BusNo"));
            t.setRouteName(rs.getString("RouteName"));
            t.setDriverName(rs.getString("DriverName"));
            t.setStudentName(rs.getString("StudentName"));
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return t;
}

public boolean updateTransport(Transport t) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "UPDATE Transport SET BusNo=?, RouteName=?, DriverName=?, StudentName=? WHERE TransportID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, t.getBusNo());
        ps.setString(2, t.getRouteName());
        ps.setString(3, t.getDriverName());
        ps.setString(4, t.getStudentName());
        ps.setInt(5, t.getTransportId());

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}

public boolean deleteTransport(int id) {

    try {

        Connection con = DBConnection.getConnection();

        String sql = "DELETE FROM Transport WHERE TransportID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}
}