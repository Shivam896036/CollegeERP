package com.erp.servlet;

import com.erp.dao.FacultyDAO;
import com.erp.model.Faculty;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/EditFacultyServlet")
public class EditFacultyServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        FacultyDAO dao = new FacultyDAO();

        Faculty faculty = dao.getFacultyById(id);

        request.setAttribute("faculty", faculty);

        request.getRequestDispatcher("editFaculty.jsp")
               .forward(request, response);
    }
}