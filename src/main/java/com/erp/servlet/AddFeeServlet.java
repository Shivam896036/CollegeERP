package com.erp.servlet;

import com.erp.dao.FeeDAO;
import com.erp.model.Fee;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddFeeServlet")
public class AddFeeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Fee f = new Fee();

        f.setStudentId(
            Integer.parseInt(request.getParameter("studentId"))
        );

        f.setAmount(
            Double.parseDouble(request.getParameter("amount"))
        );

        f.setFeeDate(
            request.getParameter("feeDate")
        );

        f.setStatus(
            request.getParameter("status")
        );

        FeeDAO dao = new FeeDAO();

        if(dao.addFee(f)) {

            response.getWriter().println(
            "Fee Saved Successfully");

        } else {

            response.getWriter().println(
            "Fee Not Saved");
        }
    }
}