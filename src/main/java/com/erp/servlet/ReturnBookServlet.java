package com.erp.servlet;

import com.erp.dao.BookIssueDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ReturnBookServlet")
public class ReturnBookServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int issueId =
        Integer.parseInt(request.getParameter("issueId"));

        String returnDate =
        request.getParameter("returnDate");

        BookIssueDAO dao = new BookIssueDAO();

        if(dao.returnBook(issueId, returnDate)) {

            response.getWriter().println(
            "Book Returned Successfully");

        } else {

            response.getWriter().println(
            "Book Return Failed");
        }
    }
}