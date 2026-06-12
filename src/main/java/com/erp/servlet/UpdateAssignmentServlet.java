package com.erp.servlet;

import com.erp.dao.AssignmentDAO;
import com.erp.model.Assignment;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateAssignmentServlet")
public class UpdateAssignmentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Assignment a = new Assignment();

        a.setAssignmentId(
        Integer.parseInt(request.getParameter("id")));

        a.setTitle(
        request.getParameter("title"));

        a.setDescription(
        request.getParameter("description"));

        a.setDueDate(
        request.getParameter("dueDate"));

        AssignmentDAO dao = new AssignmentDAO();

        dao.updateAssignment(a);

        response.sendRedirect("ViewAssignmentServlet");
    }
}