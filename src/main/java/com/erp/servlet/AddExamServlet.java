package com.erp.servlet;

import com.erp.dao.ExamDAO;
import com.erp.model.Exam;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddExamServlet")
public class AddExamServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Exam e = new Exam();

        e.setExamName(request.getParameter("examName"));
        e.setExamDate(request.getParameter("examDate"));

        ExamDAO dao = new ExamDAO();

        if(dao.addExam(e)) {

            response.getWriter().println(
                    "Exam Added Successfully");

        } else {

            response.getWriter().println(
                    "Exam Not Added");
        }
    }
}