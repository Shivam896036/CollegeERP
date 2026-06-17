package com.erp.servlet;

import com.erp.dao.HostelDAO;
import com.erp.model.Hostel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddHostelServlet")
public class AddHostelServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String studentName =
                request.getParameter("studentName");

        String hostelName =
                request.getParameter("hostelName");

        String roomNo =
                request.getParameter("roomNo");

        String feeStatus =
                request.getParameter("feeStatus");

        Hostel h = new Hostel();

        h.setStudentName(studentName);
        h.setHostelName(hostelName);
        h.setRoomNo(roomNo);
        h.setFeeStatus(feeStatus);

        HostelDAO dao = new HostelDAO();

        if (dao.addHostel(h)) {

            response.getWriter().println(
                    "Hostel Record Added Successfully");

        } else {

            response.getWriter().println(
                    "Failed To Add Hostel Record");
        }
    }
}