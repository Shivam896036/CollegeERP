package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Timetable;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class TimetableDAO {

    public boolean addTimetable(Timetable t) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Timetable(SubjectName,FacultyName,DayName,TimeSlot) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, t.getSubjectName());
            ps.setString(2, t.getFacultyName());
            ps.setString(3, t.getDayName());
            ps.setString(4, t.getTimeSlot());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<Timetable> getAllTimetable() {

        List<Timetable> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM Timetable";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                Timetable t = new Timetable();

                t.setTimetableId(rs.getInt("TimetableID"));
                t.setSubjectName(rs.getString("SubjectName"));
                t.setFacultyName(rs.getString("FacultyName"));
                t.setDayName(rs.getString("DayName"));
                t.setTimeSlot(rs.getString("TimeSlot"));

                list.add(t);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public Timetable getTimetableById(int id) {

    Timetable t = null;

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Timetable WHERE TimetableID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            t = new Timetable();

            t.setTimetableId(rs.getInt("TimetableID"));
            t.setSubjectName(rs.getString("SubjectName"));
            t.setFacultyName(rs.getString("FacultyName"));
            t.setDayName(rs.getString("DayName"));
            t.setTimeSlot(rs.getString("TimeSlot"));
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return t;
}

public boolean updateTimetable(Timetable t) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "UPDATE Timetable SET SubjectName=?, FacultyName=?, DayName=?, TimeSlot=? WHERE TimetableID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, t.getSubjectName());
        ps.setString(2, t.getFacultyName());
        ps.setString(3, t.getDayName());
        ps.setString(4, t.getTimeSlot());
        ps.setInt(5, t.getTimetableId());

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}

public boolean deleteTimetable(int id) {

    try {

        Connection con = DBConnection.getConnection();

        String sql = "DELETE FROM Timetable WHERE TimetableID=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}
}