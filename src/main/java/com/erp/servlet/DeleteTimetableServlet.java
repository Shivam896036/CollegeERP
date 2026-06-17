package com.erp.servlet;

import com.erp.dao.TimetableDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteTimetableServlet")
public class DeleteTimetableServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(
                request.getParameter("id"));

        TimetableDAO dao = new TimetableDAO();

        dao.deleteTimetable(id);

        response.sendRedirect("ViewTimetableServlet");
    }
}