package com.erp.servlet;

import com.erp.dao.SubjectDAO;
import com.erp.model.Subject;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddSubjectServlet")
public class AddSubjectServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Subject s = new Subject();

        s.setSubjectName(
            request.getParameter("subjectName")
        );

        SubjectDAO dao = new SubjectDAO();

        if(dao.addSubject(s)) {

            response.getWriter().println(
            "Subject Added Successfully");

        } else {

            response.getWriter().println(
            "Subject Not Added");
        }
    }
}