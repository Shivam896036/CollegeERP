package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Book;
import java.sql.Connection;
import java.sql.PreparedStatement;
 import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class BookDAO {

    public boolean addBook(Book b) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Books(BookName,AuthorName,Quantity) VALUES(?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1, b.getBookName());
            ps.setString(2, b.getAuthorName());
            ps.setInt(3, b.getQuantity());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }
   

public List<Book> getAllBooks() {

    List<Book> list = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Books";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while(rs.next()) {

            Book b = new Book();

            b.setBookId(rs.getInt("BookID"));
            b.setBookName(rs.getString("BookName"));
            b.setAuthorName(rs.getString("AuthorName"));
            b.setQuantity(rs.getInt("Quantity"));

            list.add(b);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
public Book getBookById(int id) {

    Book b = null;

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "SELECT * FROM Books WHERE BookID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            b = new Book();

            b.setBookId(rs.getInt("BookID"));
            b.setBookName(rs.getString("BookName"));
            b.setAuthorName(rs.getString("AuthorName"));
            b.setQuantity(rs.getInt("Quantity"));
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return b;
}

public boolean updateBook(Book b) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "UPDATE Books SET BookName=?, AuthorName=?, Quantity=? WHERE BookID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setString(1, b.getBookName());
        ps.setString(2, b.getAuthorName());
        ps.setInt(3, b.getQuantity());
        ps.setInt(4, b.getBookId());

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}

public boolean deleteBook(int id) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "DELETE FROM Books WHERE BookID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setInt(1, id);

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}
public int getBookCount() {

    int count = 0;

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT COUNT(*) FROM Books";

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