package com.erp.servlet;

import com.erp.dao.TimetableDAO;
import com.erp.model.Timetable;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateTimetableServlet")
public class UpdateTimetableServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Timetable t = new Timetable();

        t.setTimetableId(
            Integer.parseInt(request.getParameter("id"))
        );

        t.setSubjectName(request.getParameter("subjectName"));
        t.setFacultyName(request.getParameter("facultyName"));
        t.setDayName(request.getParameter("dayName"));
        t.setTimeSlot(request.getParameter("timeSlot"));

        TimetableDAO dao = new TimetableDAO();

        dao.updateTimetable(t);

        response.sendRedirect("ViewTimetableServlet");
    }
}