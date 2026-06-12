package com.erp.servlet;

import com.erp.dao.NoticeDAO;
import com.erp.model.Notice;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewNoticeServlet")
public class ViewNoticeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        NoticeDAO dao = new NoticeDAO();

        List<Notice> list = dao.getAllNotices();

        request.setAttribute("noticeList", list);

        request.getRequestDispatcher("viewNotices.jsp")
               .forward(request, response);
    }
}