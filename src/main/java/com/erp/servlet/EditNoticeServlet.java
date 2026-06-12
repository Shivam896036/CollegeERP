package com.erp.servlet;

import com.erp.dao.NoticeDAO;
import com.erp.model.Notice;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/EditNoticeServlet")
public class EditNoticeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        NoticeDAO dao = new NoticeDAO();

        Notice notice =
        dao.getNoticeById(id);

        request.setAttribute("notice", notice);

        request.getRequestDispatcher("editNotice.jsp")
               .forward(request, response);
    }
}