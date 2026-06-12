package com.erp.servlet;

import com.erp.dao.AssignmentDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteAssignmentServlet")
public class DeleteAssignmentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        AssignmentDAO dao = new AssignmentDAO();

        dao.deleteAssignment(id);

        response.sendRedirect("ViewAssignmentServlet");
    }
}