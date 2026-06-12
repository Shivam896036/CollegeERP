package com.erp.servlet;

import com.erp.dao.FacultyDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteFacultyServlet")
public class DeleteFacultyServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        FacultyDAO dao = new FacultyDAO();

        dao.deleteFaculty(id);

        response.sendRedirect("ViewFacultyServlet");
    }
}