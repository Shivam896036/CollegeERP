package com.erp.servlet;

import com.erp.dao.NoticeDAO;
import com.erp.model.Notice;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateNoticeServlet")
public class UpdateNoticeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Notice n = new Notice();

        n.setNoticeId(
        Integer.parseInt(request.getParameter("id")));

        n.setTitle(
        request.getParameter("title"));

        n.setNoticeText(
        request.getParameter("noticeText"));

        n.setNoticeDate(
        request.getParameter("noticeDate"));

        NoticeDAO dao = new NoticeDAO();

        dao.updateNotice(n);

        response.sendRedirect("ViewNoticeServlet");
    }
}