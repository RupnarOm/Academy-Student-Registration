package com.academy.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.academy.dao.StudentDAO;
import com.academy.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/students")
public class StudentListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");

        StudentDAO dao = new StudentDAO();

        try {

            List<Student> list = dao.getAllStudents(keyword);

            request.setAttribute("students", list);
            request.setAttribute("keyword", keyword);

            request.getRequestDispatcher("/students.jsp")
                   .forward(request, response);

        } catch (SQLException e) {

            log("Error fetching students", e);

            response.sendError(500,
                    "Unable to load students.");
        }
    }
}