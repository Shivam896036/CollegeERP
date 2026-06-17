package com.erp.servlet;

import com.erp.dao.HostelDAO;
import com.erp.model.Hostel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/EditHostelServlet")
public class EditHostelServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        HostelDAO dao = new HostelDAO();

        Hostel hostel = dao.getHostelById(id);

        request.setAttribute("hostel", hostel);

        request.getRequestDispatcher("editHostel.jsp")
               .forward(request, response);
    }
}