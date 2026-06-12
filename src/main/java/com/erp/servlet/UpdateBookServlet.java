package com.erp.servlet;

import com.erp.dao.BookDAO;
import com.erp.model.Book;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateBookServlet")
public class UpdateBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Book b = new Book();

        b.setBookId(
        Integer.parseInt(request.getParameter("id")));

        b.setBookName(
        request.getParameter("bookName"));

        b.setAuthorName(
        request.getParameter("authorName"));

        b.setQuantity(
        Integer.parseInt(request.getParameter("quantity")));

        BookDAO dao = new BookDAO();

        dao.updateBook(b);

        response.sendRedirect("ViewBookServlet");
    }
}