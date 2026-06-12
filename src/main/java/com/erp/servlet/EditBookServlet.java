package com.erp.servlet;

import com.erp.dao.BookDAO;
import com.erp.model.Book;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/EditBookServlet")
public class EditBookServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        BookDAO dao = new BookDAO();

        Book book = dao.getBookById(id);

        request.setAttribute("book", book);

        request.getRequestDispatcher("editBook.jsp")
               .forward(request, response);
    }
}