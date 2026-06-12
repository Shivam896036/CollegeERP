package com.erp.servlet;

import com.erp.dao.BookIssueDAO;
import com.erp.model.BookIssue;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/IssueBookServlet")
public class IssueBookServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        BookIssue b = new BookIssue();

        b.setStudentId(
        Integer.parseInt(request.getParameter("studentId")));

        b.setBookId(
        Integer.parseInt(request.getParameter("bookId")));

        b.setIssueDate(
        request.getParameter("issueDate"));

        BookIssueDAO dao = new BookIssueDAO();

        if(dao.issueBook(b)) {

            response.getWriter().println(
            "Book Issued Successfully");

        } else {

            response.getWriter().println(
            "Book Issue Failed");
        }
    }
}