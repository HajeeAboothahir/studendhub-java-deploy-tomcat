
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.studenthub.Student" %>

<!DOCTYPE html>
<html>
<head>
    <title>StudentsHub</title>

    <style>
        body {
            font-family: Arial;
            background: #f1f5f9;
            margin: 0;
            padding: 40px;
        }

        .container {
            max-width: 950px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
        }

        h1 {
            color: #2563eb;
        }

        input {
            padding: 11px;
            margin: 5px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }

        button {
            padding: 11px 18px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            padding: 14px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background: #eff6ff;
        }

        .delete {
            background: #dc2626;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>StudentsHub</h1>
    <p>Students Management Dashboard</p>

    <h3>Total Students: ${total}</h3>

    <h3>Add New Student</h3>

    <form action="students" method="post">

        <input type="text" name="name"
               placeholder="Student Name" required>

        <input type="email" name="email"
               placeholder="Email Address" required>

        <input type="text" name="course"
               placeholder="Course" required>

        <button type="submit">Add Student</button>

    </form>

    <h3>Student Records</h3>

    <form action="students" method="get">

        <input type="text" name="search"
               placeholder="Search student by name">

        <button type="submit">Search</button>

        <a href="students">View All</a>

    </form>

    <table>

        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Course</th>
            <th>Action</th>
        </tr>

        <%
            List<Student> students =
                (List<Student>) request.getAttribute("students");

            if (students != null) {
                for (Student student : students) {
        %>

        <tr>
            <td><%= student.getId() %></td>
            <td><%= student.getName() %></td>
            <td><%= student.getEmail() %></td>
            <td><%= student.getCourse() %></td>

            <td>
                <button class="delete"
                    onclick="deleteStudent(<%= student.getId() %>)">
                    Delete
                </button>
            </td>
        </tr>

        <%
                }
            }
        %>

    </table>

</div>

<script>
function deleteStudent(id) {

    if (confirm("Delete this student?")) {

        fetch("students?id=" + id, {
            method: "DELETE"
        }).then(() => {
            window.location.href = "students";
        });
    }
}
</script>

</body>
</html>
