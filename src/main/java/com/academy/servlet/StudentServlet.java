package com.academy.servlet;

import java.io.IOException;
import java.sql.SQLException;

import com.academy.dao.StudentDAO;
import com.academy.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/StudentServlet")
public class StudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain;charset=UTF-8");

        String name = request.getParameter("full_name");
        String email = request.getParameter("email");
        String ageText = request.getParameter("age");
        String course = request.getParameter("course");

        if (name == null || name.isBlank() ||
            email == null || email.isBlank() ||
            ageText == null || ageText.isBlank() ||
            course == null || course.isBlank()) {

            response.getWriter().println("All fields are required!");
            return;
        }

        if (!email.trim().matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) {
            response.getWriter().println("Invalid email address!");
            return;
        }

        try {
            int age = Integer.parseInt(ageText.trim());

            if (age < 16 || age > 100) {
                response.getWriter().println(
                    "Age must be between 16 and 100!");
                return;
            }

            Student student = new Student();

            student.setFullName(name.trim());
            student.setEmail(email.trim());
            student.setAge(age);
            student.setCourse(course.trim());

            StudentDAO dao = new StudentDAO();

            if (dao.insertStudent(student)) {
                response.sendRedirect("students.jsp");
            } else {
                response.getWriter().println("Registration failed!");
            }

        } catch (NumberFormatException e) {
            response.getWriter().println("Enter a valid age!");

        } catch (SQLException e) {
            log("Student registration failed", e);
            response.getWriter().println(
                "Database error. Please try again.");
        }
    }
}