package com.erp.servlet;

import com.erp.dao.BookDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteBookServlet")
public class DeleteBookServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        BookDAO dao = new BookDAO();

        dao.deleteBook(id);

        response.sendRedirect("ViewBookServlet");
    }
}