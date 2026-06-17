package com.erp.servlet;

import com.erp.dao.HostelDAO;
import com.erp.model.Hostel;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateHostelServlet")
public class UpdateHostelServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Hostel h = new Hostel();

        h.setHostelId(
            Integer.parseInt(request.getParameter("id"))
        );

        h.setStudentName(
            request.getParameter("studentName")
        );

        h.setHostelName(
            request.getParameter("hostelName")
        );

        h.setRoomNo(
            request.getParameter("roomNo")
        );

        h.setFeeStatus(
            request.getParameter("feeStatus")
        );

        HostelDAO dao = new HostelDAO();

        dao.updateHostel(h);

        response.sendRedirect("ViewHostelServlet");
    }
}