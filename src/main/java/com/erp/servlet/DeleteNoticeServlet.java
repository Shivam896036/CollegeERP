package com.erp.servlet;

import com.erp.dao.NoticeDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteNoticeServlet")
public class DeleteNoticeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        NoticeDAO dao = new NoticeDAO();

        dao.deleteNotice(id);

        response.sendRedirect("ViewNoticeServlet");
    }
}