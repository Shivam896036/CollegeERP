package com.erp.servlet;

import com.erp.dao.PlacementDAO;
import com.erp.model.Placement;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/EditPlacementServlet")
public class EditPlacementServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        PlacementDAO dao = new PlacementDAO();

        Placement placement =
        dao.getPlacementById(id);

        request.setAttribute("placement", placement);

        request.getRequestDispatcher("editPlacement.jsp")
               .forward(request, response);
    }
}