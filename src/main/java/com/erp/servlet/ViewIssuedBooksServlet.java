package com.erp.servlet;

import com.erp.dao.BookIssueDAO;
import com.erp.model.BookIssue;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewIssuedBooksServlet")
public class ViewIssuedBooksServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        BookIssueDAO dao = new BookIssueDAO();

        List<BookIssue> list =
        dao.getAllIssuedBooks();

        request.setAttribute("issueList", list);

        request.getRequestDispatcher("viewIssuedBooks.jsp")
               .forward(request, response);
    }
}