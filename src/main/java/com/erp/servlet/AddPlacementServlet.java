package com.erp.servlet;

import com.erp.dao.PlacementDAO;
import com.erp.model.Placement;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddPlacementServlet")
public class AddPlacementServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Placement p = new Placement();

        p.setStudentId(
        Integer.parseInt(request.getParameter("studentId")));

        p.setCompanyName(
        request.getParameter("companyName"));

        p.setPackageAmount(
        Double.parseDouble(request.getParameter("packageAmount")));

        p.setStatus(
        request.getParameter("status"));

        PlacementDAO dao = new PlacementDAO();

        if(dao.addPlacement(p)) {
            response.getWriter().println("Placement Added Successfully");
        } else {
            response.getWriter().println("Failed");
        }
    }
}