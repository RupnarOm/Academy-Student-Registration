# 🎓 Academy Student Registration System

A Java-based web application that allows users to register
students and manage student records using JSP, Servlets,
JDBC and MySQL.

## 🚀 Features

- Student Registration Form
- MySQL Database Integration
- Automatic Student ID Generation
- Server-Side Input Validation
- Age Validation (16–100)
- Email Validation
- PreparedStatement for SQL Queries
- Registered Students Directory
- Exception Handling

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| Java 17 | Backend |
| JSP | User Interface |
| HTML & CSS | Frontend Design |
| Jakarta Servlet | Request Handling |
| JDBC | Database Connectivity |
| MySQL | Database |
| Maven | Dependency Management |
| Apache Tomcat 10.1 | Web Server |

## 📂 Project Structure

- **dao** – Database operations
- **model** – Student entity
- **servlet** – Request handling and validation
- **util** – Database connection
- **webapp** – JSP pages
- **WEB-INF** – Web configuration

## 🗄️ Database Setup

```sql
CREATE DATABASE academy3_db;

USE academy3_db;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    age INT NOT NULL CHECK (age BETWEEN 16 AND 100),
    course VARCHAR(50) NOT NULL
);
```

## ⚙️ Installation

### 1. Clone Repository

```bash
git clone https://github.com/RupnarOm/Academy-Student-Registration.git
```

### 2. Open Project

```bash
cd Academy-Student-Registration
```

### 3. Configure Database

Create the database using the SQL script above.
Configure the MySQL credentials in DBConnection.java
using environment variables such as DB_PASSWORD.

### 4. Build Project

```bash
mvn clean package
```

### 5. Deploy Application

Copy target/academy.war to the Apache Tomcat
webapps directory and start Tomcat.

## 🌐 Application URLs

- http://localhost:8080/academy/register.jsp
- http://localhost:8080/academy/students.jsp

## 📚 Concepts Implemented

- Object-Oriented Programming
- Encapsulation
- DAO Design Pattern
- JDBC Connectivity
- Exception Handling
- HTTP POST Requests
- Form Validation
- Maven Build Management

## 👨‍💻 Developer

**RupnarOm**

GitHub: https://github.com/RupnarOm

---

⭐ If you found this project useful, consider giving it a star!
