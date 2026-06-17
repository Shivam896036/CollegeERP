package com.erp.servlet;

import com.erp.dao.TransportDAO;
import com.erp.model.Transport;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateTransportServlet")
public class UpdateTransportServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Transport t = new Transport();

        t.setTransportId(
            Integer.parseInt(request.getParameter("id"))
        );

        t.setBusNo(request.getParameter("busNo"));
        t.setRouteName(request.getParameter("routeName"));
        t.setDriverName(request.getParameter("driverName"));
        t.setStudentName(request.getParameter("studentName"));

        TransportDAO dao = new TransportDAO();

        dao.updateTransport(t);

        response.sendRedirect("ViewTransportServlet");
    }
}