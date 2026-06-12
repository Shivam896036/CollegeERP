package com.erp.servlet;

import com.erp.dao.AttendanceDAO;
import com.erp.model.Attendance;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddAttendanceServlet")
public class AddAttendanceServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Attendance a = new Attendance();

        a.setStudentId(
            Integer.parseInt(request.getParameter("studentId"))
        );

        a.setAttendanceDate(
            request.getParameter("attendanceDate")
        );

        a.setStatus(
            request.getParameter("status")
        );

        AttendanceDAO dao = new AttendanceDAO();

        if(dao.addAttendance(a)) {

            response.getWriter().println(
            "Attendance Saved Successfully");

        } else {

            response.getWriter().println(
            "Attendance Not Saved");
        }
    }
}