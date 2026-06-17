package com.erp.servlet;

import com.erp.dao.TimetableDAO;
import com.erp.model.Timetable;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewTimetableServlet")
public class ViewTimetableServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        TimetableDAO dao = new TimetableDAO();

        List<Timetable> list =
                dao.getAllTimetable();

        request.setAttribute("timetables", list);

        request.getRequestDispatcher("viewTimetable.jsp")
               .forward(request, response);
    }
}