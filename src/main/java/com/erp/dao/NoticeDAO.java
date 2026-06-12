package com.erp.dao;

import com.erp.db.DBConnection;
import com.erp.model.Notice;
import java.sql.Connection;
import java.sql.PreparedStatement;
    import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;


public class NoticeDAO {

    public boolean addNotice(Notice n) {

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "INSERT INTO Notices(Title,NoticeText,NoticeDate) VALUES(?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1, n.getTitle());
            ps.setString(2, n.getNoticeText());
            ps.setString(3, n.getNoticeDate());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

public List<Notice> getAllNotices() {

    List<Notice> list = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM Notices ORDER BY NoticeDate DESC";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while(rs.next()) {

            Notice n = new Notice();

            n.setNoticeId(rs.getInt("NoticeID"));
            n.setTitle(rs.getString("Title"));
            n.setNoticeText(rs.getString("NoticeText"));
            n.setNoticeDate(rs.getString("NoticeDate"));

            list.add(n);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
public Notice getNoticeById(int id) {

    Notice n = null;

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "SELECT * FROM Notices WHERE NoticeID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            n = new Notice();

            n.setNoticeId(rs.getInt("NoticeID"));
            n.setTitle(rs.getString("Title"));
            n.setNoticeText(rs.getString("NoticeText"));
            n.setNoticeDate(rs.getString("NoticeDate"));
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return n;
}

public boolean updateNotice(Notice n) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "UPDATE Notices SET Title=?, NoticeText=?, NoticeDate=? WHERE NoticeID=?";

        PreparedStatement ps =
        con.prepareStatement(sql);

        ps.setString(1, n.getTitle());
        ps.setString(2, n.getNoticeText());
        ps.setString(3, n.getNoticeDate());
        ps.setInt(4, n.getNoticeId());

        return ps.executeUpdate() > 0;

    } catch(Exception e) {
        e.printStackTrace();
    }

    return false;
}

public boolean deleteNotice(int id) {

    try {

        Connection con = DBConnection.getConnection();

        String sql =
        "DELETE FROM Notices WHERE NoticeID=?";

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