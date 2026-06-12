package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.BookIssue;
import java.sql.Connection;
import java.sql.PreparedStatement;
    import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;


public class BookIssueDAO {

    public boolean issueBook(BookIssue b) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO BookIssue(StudentID,BookID,IssueDate) VALUES(?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setInt(1, b.getStudentId());
            ps.setInt(2, b.getBookId());
            ps.setString(3, b.getIssueDate());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

public List<BookIssue> getAllIssuedBooks() {

    List<BookIssue> list = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM BookIssue";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while(rs.next()) {

            BookIssue b = new BookIssue();

            b.setIssueId(rs.getInt("IssueID"));
            b.setStudentId(rs.getInt("StudentID"));
            b.setBookId(rs.getInt("BookID"));
            b.setIssueDate(rs.getString("IssueDate"));
            b.setReturnDate(rs.getString("ReturnDate"));

            list.add(b);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
public boolean returnBook(int issueId, String returnDate) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "UPDATE BookIssue SET ReturnDate=? WHERE IssueID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setString(1, returnDate);
        ps.setInt(2, issueId);

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}
public int getIssuedBookCount() {

    int count = 0;

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "SELECT COUNT(*) FROM BookIssue WHERE ReturnDate IS NULL";

        PreparedStatement ps =
        con.prepareStatement(sql);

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