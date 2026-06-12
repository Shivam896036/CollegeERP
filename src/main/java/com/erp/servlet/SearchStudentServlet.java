package com.erp.servlet;

import com.erp.dao.StudentDAO;
import com.erp.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/SearchStudentServlet")
public class SearchStudentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(
                request.getParameter("id"));

        StudentDAO dao = new StudentDAO();

        Student student = dao.searchStudentById(id);

        request.setAttribute("student", student);

        request.getRequestDispatcher("searchResult.jsp")
               .forward(request, response);
    }
}