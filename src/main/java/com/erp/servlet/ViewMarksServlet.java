package com.erp.servlet;

import com.erp.dao.MarksDAO;
import com.erp.model.Marks;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewMarksServlet")
public class ViewMarksServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        MarksDAO dao = new MarksDAO();

        List<Marks> list = dao.getAllMarks();

        request.setAttribute("marksList", list);

        request.getRequestDispatcher("viewMarks.jsp")
               .forward(request, response);
    }
}