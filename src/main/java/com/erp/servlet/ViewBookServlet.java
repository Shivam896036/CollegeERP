package com.erp.servlet;

import com.erp.dao.BookDAO;
import com.erp.model.Book;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewBookServlet")
public class ViewBookServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        BookDAO dao = new BookDAO();

        List<Book> list = dao.getAllBooks();

        request.setAttribute("bookList", list);

        request.getRequestDispatcher("viewBooks.jsp")
               .forward(request, response);
    }
}