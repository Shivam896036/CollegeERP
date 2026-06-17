package com.erp.servlet;

import com.erp.dao.PlacementDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeletePlacementServlet")
public class DeletePlacementServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        PlacementDAO dao = new PlacementDAO();

        dao.deletePlacement(id);

        response.sendRedirect("ViewPlacementServlet");
    }
}