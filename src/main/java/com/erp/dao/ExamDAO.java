package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Exam;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class ExamDAO {

    public boolean addExam(Exam e) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Exams(ExamName, ExamDate) VALUES(?,?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, e.getExamName());
            ps.setString(2, e.getExamDate());

            return ps.executeUpdate() > 0;

        } catch(Exception ex) {
            ex.printStackTrace();
        }

        return false;
    }
}