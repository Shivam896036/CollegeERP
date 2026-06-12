package com.erp.servlet;

import com.erp.dao.FacultyDAO;
import com.erp.model.Faculty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewFacultyServlet")
public class ViewFacultyServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        FacultyDAO dao = new FacultyDAO();

        List<Faculty> list = dao.getAllFaculty();

        request.setAttribute("facultyList", list);

        request.getRequestDispatcher("viewFaculty.jsp")
                .forward(request, response);
    }
}