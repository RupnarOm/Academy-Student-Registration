<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Academy Student Registration</title>

    <style>
        body {
            font-family: Arial;
            background-color: #eef2f7;
        }

        .container {
            width: 350px;
            margin: 80px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px #cccccc;
        }

        h2 {
            text-align: center;
            color: #234567;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin: 8px 0 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #1e40af;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Student Registration</h2>

    <form action="StudentServlet" method="post">

        <label>Full Name</label>
        <input type="text" name="full_name"
               placeholder="Enter full name"
               maxlength="100" required>

        <label>Email</label>
        <input type="email" name="email"
               placeholder="Enter email"
               maxlength="100" required>

        <label>Age</label>
        <input type="number" name="age"
               placeholder="Enter age"
               min="16" max="100" required>

        <label>Course</label>
        <select name="course" required>
            <option value="">Select Course</option>
            <option value="BCA">BCA</option>
            <option value="BBA">BBA</option>
            <option value="BSc CS">BSc CS</option>
            <option value="MCA">MCA</option>
            <option value="MBA">MBA</option>
            <option value="BTech">BTech</option>
        </select>

        <button type="submit">Register Student</button>

    </form>

</div>

</body>
</html>