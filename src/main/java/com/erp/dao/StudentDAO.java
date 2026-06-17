package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Student;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {

    public boolean addStudent(Student s) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Students(Name,Email,Mobile,Course,Photo) VALUES(?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getMobile());
            ps.setString(4, s.getCourse());
            ps.setString(5, s.getPhoto());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<Student> getAllStudents() {

        List<Student> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM Students";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                Student s = new Student();

                s.setStudentId(rs.getInt("StudentID"));
                s.setName(rs.getString("Name"));
                s.setEmail(rs.getString("Email"));
                s.setMobile(rs.getString("Mobile"));
                s.setCourse(rs.getString("Course"));
                s.setPhoto(rs.getString("Photo"));

                list.add(s);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public Student getStudentById(int id) {

        Student s = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM Students WHERE StudentID=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                s = new Student();

                s.setStudentId(rs.getInt("StudentID"));
                s.setName(rs.getString("Name"));
                s.setEmail(rs.getString("Email"));
                s.setMobile(rs.getString("Mobile"));
                s.setCourse(rs.getString("Course"));
                s.setPhoto(rs.getString("Photo"));
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return s;
    }

    public boolean updateStudent(Student s) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "UPDATE Students SET Name=?, Email=?, Mobile=?, Course=?, Photo=? WHERE StudentID=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getMobile());
            ps.setString(4, s.getCourse());
            ps.setString(5, s.getPhoto());
            ps.setInt(6, s.getStudentId());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean deleteStudent(int id) {

        try {

            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM Students WHERE StudentID=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public int getStudentCount() {

        int count = 0;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT COUNT(*) FROM Students";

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

    public Student searchStudentById(int id) {

        Student s = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM Students WHERE StudentID=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                s = new Student();

                s.setStudentId(rs.getInt("StudentID"));
                s.setName(rs.getString("Name"));
                s.setEmail(rs.getString("Email"));
                s.setMobile(rs.getString("Mobile"));
                s.setCourse(rs.getString("Course"));
                s.setPhoto(rs.getString("Photo"));
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return s;
    }
}