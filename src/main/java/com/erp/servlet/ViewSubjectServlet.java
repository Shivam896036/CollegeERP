package com.erp.servlet;

import com.erp.dao.SubjectDAO;
import com.erp.model.Subject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewSubjectServlet")
public class ViewSubjectServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        SubjectDAO dao = new SubjectDAO();

        List<Subject> list = dao.getAllSubjects();

        request.setAttribute("subjectList", list);

        request.getRequestDispatcher("viewSubjects.jsp")
               .forward(request, response);
    }
}