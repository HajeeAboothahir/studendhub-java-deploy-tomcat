
package com.studenthub;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    private static final List<Student> students =
            new ArrayList<>();

    private static int nextId = 101;

    @Override
    public void init() {

        students.add(new Student(
                nextId++, "Ahmed",
                "ahmed@gmail.com", "Java"));

        students.add(new Student(
                nextId++, "Rahman",
                "rahman@gmail.com", "DevOps"));

        students.add(new Student(
                nextId++, "Ibrahim",
                "ibrahim@gmail.com", "Python"));
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String search = request.getParameter("search");

        List<Student> result = new ArrayList<>();

        synchronized (students) {
            for (Student student : students) {

                if (search == null ||
                    student.getName().toLowerCase()
                    .contains(search.toLowerCase())) {

                    result.add(student);
                }
            }
        }

        request.setAttribute("students", result);
        request.setAttribute("total", students.size());

        request.getRequestDispatcher("/index.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String course = request.getParameter("course");

        if (name != null && !name.isBlank()
                && email != null && !email.isBlank()
                && course != null && !course.isBlank()) {

            synchronized (students) {
                students.add(new Student(
                        nextId++, name.trim(),
                        email.trim(), course.trim()));
            }
        }

        response.sendRedirect(
                request.getContextPath() + "/students");
    }

    @Override
    protected void doDelete(HttpServletRequest request,
                            HttpServletResponse response)
            throws IOException {

        String id = request.getParameter("id");

        try {
            int studentId = Integer.parseInt(id);

            synchronized (students) {
                students.removeIf(
                        student -> student.getId() == studentId);
            }

            response.setStatus(HttpServletResponse.SC_NO_CONTENT);

        } catch (NumberFormatException e) {
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST);
        }
    }
}
