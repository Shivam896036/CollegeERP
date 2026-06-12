package com.erp.servlet;

import com.erp.dao.BookDAO;
import com.erp.model.Book;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddBookServlet")
public class AddBookServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Book b = new Book();

        b.setBookName(
        request.getParameter("bookName"));

        b.setAuthorName(
        request.getParameter("authorName"));

        b.setQuantity(
        Integer.parseInt(request.getParameter("quantity")));

        BookDAO dao = new BookDAO();

        if(dao.addBook(b)) {

            response.getWriter().println(
            "Book Added Successfully");

        } else {

            response.getWriter().println(
            "Book Not Added");
        }
    }
}