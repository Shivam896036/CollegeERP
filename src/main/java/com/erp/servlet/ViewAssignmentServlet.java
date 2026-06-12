package com.erp.servlet;

import com.erp.dao.AssignmentDAO;
import com.erp.model.Assignment;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewAssignmentServlet")
public class ViewAssignmentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        AssignmentDAO dao = new AssignmentDAO();

        List<Assignment> list = dao.getAllAssignments();

        request.setAttribute("assignmentList", list);

        request.getRequestDispatcher("viewAssignments.jsp")
               .forward(request, response);
    }
}