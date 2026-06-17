package com.erp.servlet;

import com.erp.dao.HostelDAO;
import com.erp.model.Hostel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewHostelServlet")
public class ViewHostelServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HostelDAO dao = new HostelDAO();

        List<Hostel> list = dao.getAllHostels();

        request.setAttribute("hostels", list);

        request.getRequestDispatcher("viewHostels.jsp")
               .forward(request, response);
    }
}