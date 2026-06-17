package com.erp.servlet;

import com.erp.dao.TimetableDAO;
import com.erp.model.Timetable;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/EditTimetableServlet")
public class EditTimetableServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        TimetableDAO dao = new TimetableDAO();

        Timetable timetable = dao.getTimetableById(id);

        request.setAttribute("timetable", timetable);

        request.getRequestDispatcher("editTimetable.jsp")
               .forward(request, response);
    }
}