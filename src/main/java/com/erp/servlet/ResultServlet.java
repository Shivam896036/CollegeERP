package com.erp.servlet;

import com.erp.dao.MarksDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ResultServlet")
public class ResultServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int studentId =
        Integer.parseInt(request.getParameter("studentId"));

        MarksDAO dao = new MarksDAO();

        int totalMarks =
        dao.getTotalMarksByStudent(studentId);

        double percentage = totalMarks / 5.0;

        String status;

        if(percentage >= 40){
            status = "PASS";
        }else{
            status = "FAIL";
        }

        request.setAttribute("studentId", studentId);
        request.setAttribute("totalMarks", totalMarks);
        request.setAttribute("percentage", percentage);
        request.setAttribute("status", status);

        request.getRequestDispatcher("resultReport.jsp")
               .forward(request, response);
    }
}