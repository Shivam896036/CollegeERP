package com.erp.servlet;

import com.erp.dao.FeeDAO;
import com.erp.model.Fee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewFeeServlet")
public class ViewFeeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        FeeDAO dao = new FeeDAO();

        List<Fee> list = dao.getAllFees();

        request.setAttribute("feeList", list);

        request.getRequestDispatcher("viewFees.jsp")
               .forward(request, response);
    }
}