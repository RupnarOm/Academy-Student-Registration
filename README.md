# Academy Student Registration & Directory

A Java web application for registering students and finding them by name or course. Staff can submit a registration, view the newest records first, and filter the directory without changing the saved data.

**Java 17 · Jakarta Servlet 6 · JSP · JSTL 3 · JDBC · MySQL · Maven · Apache Tomcat 10.1**

## Features

- **Registration** collects full name, email, age and course. The servlet checks required fields, email format and the inclusive age range of 16–100.
- **Student directory** shows each student's ID, name, email, age and course. After a successful registration, the browser redirects to the directory so refreshing the list does not repeat the POST.
- **Search** matches part of a name or course. An empty search or Reset shows all records. The DAO binds the keyword with a prepared statement and treats `%` and `_` as literal search characters.
- **Responsive interface** uses a table on larger screens and a card layout on smaller screens. JSTL renders the rows and escapes student details.

## Run locally

Install JDK 17 or later, Maven, MySQL 8 and Apache Tomcat 10.1. The commands below use Windows Command Prompt.

### 1. Clone the project

```cmd
git clone https://github.com/RupnarOm/Academy-Student-Registration.git
cd Academy-Student-Registration
```

### 2. Create the database

Run this script in MySQL Workbench or the MySQL command line. If the table already exists, check that its columns match the schema below.

```sql
CREATE DATABASE IF NOT EXISTS academy3_db CHARACTER SET utf8mb4;
USE academy3_db;

CREATE TABLE IF NOT EXISTS Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    age INT NOT NULL CHECK (age BETWEEN 16 AND 100),
    course VARCHAR(50) NOT NULL
);
```

### 3. Configure JDBC

Open [DBConnection.java](src/main/java/com/academy/util/DBConnection.java). Check the JDBC URL and username against your local MySQL setup. The default URL is `jdbc:mysql://localhost:3306/academy3_db`.

If the password line contains a literal placeholder such as `"DB Password"`, replace that line with the following before building.

```java
String password = System.getenv("DB_PASSWORD");
```

Set `DB_PASSWORD` in your Windows user environment, then open a new terminal so Tomcat inherits it. Keep real credentials out of source control. A dedicated application account needs only SELECT and INSERT on the Student table.

### 4. Build and deploy

Run Maven from the folder containing [pom.xml](pom.xml).

```cmd
mvn clean package
```

After `BUILD SUCCESS`, set `CATALINA_HOME` to your Tomcat installation. The example assumes Tomcat is stopped.

```cmd
set "CATALINA_HOME=C:\tools\apache-tomcat-10.1.62"
copy /Y target\academy.war "%CATALINA_HOME%\webapps\academy.war"
"%CATALINA_HOME%\bin\startup.bat"
```

### 5. Open the application

The deployment name determines the URL. Use the row that matches the WAR file in Tomcat's `webapps` folder.

| Deployed file | Registration | Directory |
| --- | --- | --- |
| `academy.war` | [Register](http://localhost:8080/academy/register.jsp) | [Search students](http://localhost:8080/academy/students) |
| `academy-ui.war` | [Register](http://localhost:8080/academy-ui/register.jsp) | [Search students](http://localhost:8080/academy-ui/students) |

Open the directory through `/students`. The servlet fetches the records and forwards them to `students.jsp`.

## How requests flow

| Request | Handler | Result |
| --- | --- | --- |
| `GET /register.jsp` | [Registration form](src/main/webapp/register.jsp) | Displays the form |
| `POST /StudentServlet` | [StudentServlet](src/main/java/com/academy/servlet/StudentServlet.java) | Validates and inserts a record, then redirects to the directory |
| `GET /students` | [StudentListServlet](src/main/java/com/academy/servlet/StudentListServlet.java) | Loads all students |
| `GET /students?keyword=MCA` | StudentListServlet | Returns records with MCA in the name or course |

[StudentDAO](src/main/java/com/academy/dao/StudentDAO.java) handles SQL and maps rows to [Student](src/main/java/com/academy/model/Student.java) objects. The list servlet passes `students` and `keyword` to [students.jsp](src/main/webapp/students.jsp). Both pages share [academy.css](src/main/webapp/academy.css).

## Manual checks

Use fictional data for local testing.

| Action | Expected result |
| --- | --- |
| Register Mira Shah, mira@example.com, age 20, MCA | The directory opens with a new student ID |
| Refresh the directory | No duplicate registration |
| Search for `Mir` or `MCA` | Mira appears among the matches |
| Search for an unmatched keyword | The page shows “No students found” |
| Search for an apostrophe, `%` or `_` | The query runs without a SQL error |
| Clear the keyword or select Reset | All records reappear |
| Try ages 15 and 101 or leave a required field empty | The registration is rejected |

## Troubleshooting

- **Maven cannot find the POM** — run `dir pom.xml` in the project root before building.
- **MySQL access denied** — check the account and password available to the Tomcat process. Restart Tomcat after changing the environment.
- **Old page or HTTP 404** — check the deployed WAR name and use the matching URL above. Check Tomcat's logs if deployment failed.

This project is intended for local coursework. Add authentication and access controls before using it with real student records on a public server.

## Author

[RupnarOm](https://github.com/RupnarOm) · [Java Fee Payment System](https://github.com/RupnarOm/Java-Fee-Payment-System)
