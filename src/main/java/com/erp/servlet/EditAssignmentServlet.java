package com.erp.servlet;

import com.erp.dao.AssignmentDAO;
import com.erp.model.Assignment;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/EditAssignmentServlet")
public class EditAssignmentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        AssignmentDAO dao = new AssignmentDAO();

        Assignment a =
        dao.getAssignmentById(id);

        request.setAttribute("assignment", a);

        request.getRequestDispatcher("editAssignment.jsp")
               .forward(request, response);
    }
}