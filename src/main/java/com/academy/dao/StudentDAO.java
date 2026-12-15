package com.academy.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.academy.model.Student;
import com.academy.util.DBConnection;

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
   public List<Student> getAllStudents(String keyword)
        throws SQLException {

    List<Student> list = new ArrayList<>();

    if (keyword == null) {
        keyword = "";
    }

    String sql = "SELECT * FROM Student " +
                 "WHERE full_name LIKE ? ESCAPE '!' " +
                 "OR course LIKE ? ESCAPE '!' " +
                 "ORDER BY student_id DESC";

    String search = keyword.trim()
            .replace("!", "!!")
            .replace("%", "!%")
            .replace("_", "!_");

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, "%" + search + "%");
        ps.setString(2, "%" + search + "%");

        try (ResultSet rs = ps.executeQuery()) {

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
    }

    return list;
}}