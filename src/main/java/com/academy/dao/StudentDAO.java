package com.academy.dao;

import com.academy.model.Student;
import com.academy.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {

    // Insert Student
    public boolean insertStudent(Student student) throws SQLException {

        String sql = "INSERT INTO Student (full_name, email, age, course) VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, student.getFullName());
            ps.setString(2, student.getEmail());
            ps.setInt(3, student.getAge());
            ps.setString(4, student.getCourse());

            return ps.executeUpdate() > 0;
        }
    }

    // Display Students
    public List<Student> getAllStudents() throws SQLException {

        List<Student> list = new ArrayList<>();

        String sql = "SELECT * FROM Student ORDER BY student_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Student s = new Student();

                s.setStudentId(rs.getInt("student_id"));
                s.setFullName(rs.getString("full_name"));
                s.setEmail(rs.getString("email"));
                s.setAge(rs.getInt("age"));
                s.setCourse(rs.getString("course"));

                list.add(s);
            }
        }

        return list;
    }
}