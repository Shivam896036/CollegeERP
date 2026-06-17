package com.erp.servlet;

import com.erp.dao.StudentDAO;
import com.erp.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;

@WebServlet("/AddStudentServlet")
@MultipartConfig
public class AddStudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String course = request.getParameter("course");

        Part filePart = request.getPart("photo");
        String fileName = filePart.getSubmittedFileName();

        String uploadPath =
                getServletContext().getRealPath("") +
                File.separator + "uploads";

        File dir = new File(uploadPath);

        if (!dir.exists()) {
            dir.mkdir();
        }

        if (fileName != null && !fileName.isEmpty()) {
            filePart.write(uploadPath +
                    File.separator +
                    fileName);
        }

        Student s = new Student();

        s.setName(name);
        s.setEmail(email);
        s.setMobile(mobile);
        s.setCourse(course);
        s.setPhoto(fileName);

        StudentDAO dao = new StudentDAO();

        if (dao.addStudent(s)) {

            response.getWriter().println(
                    "Student Added Successfully");

        } else {

            response.getWriter().println(
                    "Student Not Added");
        }
    }
}