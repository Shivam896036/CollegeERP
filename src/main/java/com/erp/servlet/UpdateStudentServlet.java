package com.erp.servlet;

import com.erp.dao.StudentDAO;
import com.erp.model.Student;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateStudentServlet")
public class UpdateStudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Student s = new Student();

        s.setStudentId(
            Integer.parseInt(request.getParameter("id"))
        );

        s.setName(request.getParameter("name"));
        s.setEmail(request.getParameter("email"));
        s.setMobile(request.getParameter("mobile"));
        s.setCourse(request.getParameter("course"));

        StudentDAO dao = new StudentDAO();

        dao.updateStudent(s);

        response.sendRedirect("ViewStudentServlet");
    }
}