package com.erp.servlet;

import com.erp.dao.TimetableDAO;
import com.erp.model.Timetable;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddTimetableServlet")
public class AddTimetableServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Timetable t = new Timetable();

        t.setSubjectName(request.getParameter("subjectName"));
        t.setFacultyName(request.getParameter("facultyName"));
        t.setDayName(request.getParameter("dayName"));
        t.setTimeSlot(request.getParameter("timeSlot"));

        TimetableDAO dao = new TimetableDAO();

        if(dao.addTimetable(t)) {

            response.getWriter().println(
            "Timetable Added Successfully");

        } else {

            response.getWriter().println(
            "Failed To Add Timetable");
        }
    }
}