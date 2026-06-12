package com.erp.servlet;

import com.erp.dao.AttendanceDAO;
import com.erp.model.Attendance;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewAttendanceServlet")
public class ViewAttendanceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        AttendanceDAO dao = new AttendanceDAO();

        List<Attendance> list = dao.getAllAttendance();

        request.setAttribute("attendanceList", list);

        request.getRequestDispatcher("viewAttendance.jsp")
               .forward(request, response);
    }
}