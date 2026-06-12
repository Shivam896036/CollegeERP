package com.erp.servlet;

import com.erp.dao.MarksDAO;
import com.erp.model.Marks;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddMarksServlet")
public class AddMarksServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Marks m = new Marks();

        m.setStudentId(
            Integer.parseInt(request.getParameter("studentId"))
        );

        m.setSubjectId(
            Integer.parseInt(request.getParameter("subjectId"))
        );

        m.setExamId(
            Integer.parseInt(request.getParameter("examId"))
        );

        m.setMarksObtained(
            Integer.parseInt(request.getParameter("marksObtained"))
        );

        MarksDAO dao = new MarksDAO();

        if(dao.addMarks(m)) {

            response.getWriter().println(
            "Marks Added Successfully");

        } else {

            response.getWriter().println(
            "Marks Not Added");
        }
    }
}