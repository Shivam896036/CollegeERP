package com.erp.servlet;

import com.erp.dao.AssignmentDAO;
import com.erp.model.Assignment;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddAssignmentServlet")
public class AddAssignmentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Assignment a = new Assignment();

        a.setTitle(request.getParameter("title"));
        a.setDescription(request.getParameter("description"));
        a.setDueDate(request.getParameter("dueDate"));

        AssignmentDAO dao = new AssignmentDAO();

        if(dao.addAssignment(a)) {
            response.getWriter().println("Assignment Added Successfully");
        } else {
            response.getWriter().println("Assignment Not Added");
        }
    }
}