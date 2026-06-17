package com.erp.servlet;

import com.erp.dao.PlacementDAO;
import com.erp.model.Placement;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdatePlacementServlet")
public class UpdatePlacementServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Placement p = new Placement();

        p.setPlacementId(
        Integer.parseInt(request.getParameter("id")));

        p.setStudentId(
        Integer.parseInt(request.getParameter("studentId")));

        p.setCompanyName(
        request.getParameter("companyName"));

        p.setPackageAmount(
        Double.parseDouble(request.getParameter("packageAmount")));

        p.setStatus(
        request.getParameter("status"));

        PlacementDAO dao = new PlacementDAO();

        dao.updatePlacement(p);

        response.sendRedirect("ViewPlacementServlet");
    }
}