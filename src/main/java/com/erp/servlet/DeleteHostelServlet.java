package com.erp.servlet;

import com.erp.dao.HostelDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteHostelServlet")
public class DeleteHostelServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(
                request.getParameter("id"));

        HostelDAO dao = new HostelDAO();

        dao.deleteHostel(id);

        response.sendRedirect("ViewHostelServlet");
    }
}