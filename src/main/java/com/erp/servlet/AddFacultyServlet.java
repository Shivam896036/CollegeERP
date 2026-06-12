package com.erp.servlet;

import com.erp.dao.FacultyDAO;
import com.erp.model.Faculty;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddFacultyServlet")
public class AddFacultyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Faculty f = new Faculty();

        f.setName(request.getParameter("name"));
        f.setEmail(request.getParameter("email"));
        f.setMobile(request.getParameter("mobile"));
        f.setDepartment(request.getParameter("department"));

        FacultyDAO dao = new FacultyDAO();

        if(dao.addFaculty(f)) {

            response.getWriter().println(
            "Faculty Added Successfully");

        } else {

            response.getWriter().println(
            "Faculty Not Added");
        }
    }
}