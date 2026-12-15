<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.academy.model.Student" %>
<%@ page import="com.academy.dao.StudentDAO" %>

<%!
    String escape(String text) {
        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student List</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
            text-align: center;
        }

        h2 {
            color: #234567;
            margin-top: 50px;
        }

        table {
            width: 80%;
            margin: 30px auto;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            padding: 15px;
            border: 1px solid #ddd;
        }

        th {
            background: #2563eb;
            color: white;
        }

        tr:hover {
            background: #dbeafe;
        }

        a {
            background: #16a34a;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>

<body>

<h2>Registered Students</h2>

<table>

    <tr>
        <th>Student ID</th>
        <th>Full Name</th>
        <th>Email</th>
        <th>Age</th>
        <th>Course</th>
    </tr>

    <%
        try {
            StudentDAO dao = new StudentDAO();
            List<Student> list = dao.getAllStudents();

            for (Student s : list) {
    %>

    <tr>
        <td><%= s.getStudentId() %></td>
        <td><%= escape(s.getFullName()) %></td>
        <td><%= escape(s.getEmail()) %></td>
        <td><%= s.getAge() %></td>
        <td><%= escape(s.getCourse()) %></td>
    </tr>

    <%
            }

            if (list.isEmpty()) {
    %>
        <tr>
            <td colspan="5">No students registered.</td>
        </tr>
    <%
            }
        } catch (java.sql.SQLException e) {
            application.log("Database error", e);
    %>
        <tr>
            <td colspan="5">Unable to load students.</td>
        </tr>
    <%
        }
    %>

</table>

<a href="register.jsp">Register New Student</a>

</body>
</html>