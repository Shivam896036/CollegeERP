package com.erp.servlet;

import com.erp.dao.TransportDAO;
import com.erp.model.Transport;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/EditTransportServlet")
public class EditTransportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        TransportDAO dao = new TransportDAO();

        Transport transport = dao.getTransportById(id);

        request.setAttribute("transport", transport);

        request.getRequestDispatcher("editTransport.jsp")
               .forward(request, response);
    }
}