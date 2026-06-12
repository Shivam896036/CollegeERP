package com.erp.servlet;

import com.erp.dao.FacultyDAO;
import com.erp.model.Faculty;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateFacultyServlet")
public class UpdateFacultyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Faculty f = new Faculty();

        f.setFacultyId(
            Integer.parseInt(request.getParameter("id"))
        );

        f.setName(request.getParameter("name"));
        f.setEmail(request.getParameter("email"));
        f.setMobile(request.getParameter("mobile"));
        f.setDepartment(request.getParameter("department"));

        FacultyDAO dao = new FacultyDAO();

        dao.updateFaculty(f);

        response.sendRedirect("ViewFacultyServlet");
    }
}