package com.erp.servlet;

import com.erp.dao.TransportDAO;
import com.erp.model.Transport;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewTransportServlet")
public class ViewTransportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        TransportDAO dao = new TransportDAO();

        List<Transport> list =
                dao.getAllTransport();

        request.setAttribute("transports", list);

        request.getRequestDispatcher("viewTransport.jsp")
               .forward(request, response);
    }
}