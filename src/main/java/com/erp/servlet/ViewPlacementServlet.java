package com.erp.servlet;

import com.erp.dao.PlacementDAO;
import com.erp.model.Placement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewPlacementServlet")
public class ViewPlacementServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        PlacementDAO dao = new PlacementDAO();

        List<Placement> list =
        dao.getAllPlacements();

        request.setAttribute("placementList", list);

        request.getRequestDispatcher("viewPlacements.jsp")
               .forward(request, response);
    }
}