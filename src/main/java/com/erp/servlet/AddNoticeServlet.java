package com.erp.servlet;

import com.erp.dao.NoticeDAO;
import com.erp.model.Notice;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddNoticeServlet")
public class AddNoticeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Notice n = new Notice();

        n.setTitle(request.getParameter("title"));
        n.setNoticeText(request.getParameter("noticeText"));
        n.setNoticeDate(request.getParameter("noticeDate"));

        NoticeDAO dao = new NoticeDAO();

        if(dao.addNotice(n)) {

            response.getWriter().println(
            "Notice Added Successfully");

        } else {

            response.getWriter().println(
            "Notice Not Added");
        }
    }
}