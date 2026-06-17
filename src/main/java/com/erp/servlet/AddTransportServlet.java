package com.erp.servlet;

import com.erp.dao.TransportDAO;
import com.erp.model.Transport;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddTransportServlet")
public class AddTransportServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Transport t = new Transport();

        t.setBusNo(request.getParameter("busNo"));
        t.setRouteName(request.getParameter("routeName"));
        t.setDriverName(request.getParameter("driverName"));
        t.setStudentName(request.getParameter("studentName"));

        TransportDAO dao = new TransportDAO();

        if(dao.addTransport(t)) {

            response.getWriter().println(
            "Transport Record Added Successfully");

        } else {

            response.getWriter().println(
            "Failed To Add Transport Record");
        }
    }
}