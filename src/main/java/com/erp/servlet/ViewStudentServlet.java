package com.erp.servlet;

import com.erp.dao.StudentDAO;
import com.erp.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewStudentServlet")
public class ViewStudentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        StudentDAO dao = new StudentDAO();

        List<Student> list =
                dao.getAllStudents();

        request.setAttribute("students", list);

        request.getRequestDispatcher(
                "viewStudents.jsp")
                .forward(request, response);
    }
}