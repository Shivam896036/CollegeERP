package com.erp.servlet;

import com.erp.dao.StudentDAO;
import com.erp.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddStudentServlet")
public class AddStudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String course = request.getParameter("course");

        Student s = new Student();

        s.setName(name);
        s.setEmail(email);
        s.setMobile(mobile);
        s.setCourse(course);

        StudentDAO dao = new StudentDAO();

        if (dao.addStudent(s)) {

            response.getWriter().println(
            "Student Added Successfully");

        } else {

            response.getWriter().println(
            "Student Not Added");

        }
    }
}