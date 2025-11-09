<%@ page import="java.util.List" %>
<%@ page import="com.example.model.Course" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Course Catalog</title>
    <style>
        /* Simple CSS to make buttons look better next to each other */
        .action-forms { display: flex; gap: 5px; }
    </style>
</head>
<body>
    <h2>Available Courses</h2>

    <% 
        String msg = (String) request.getAttribute("message");
        String type = (String) request.getAttribute("messageType");
        if (msg != null) {
            String color = "green";
            if ("error".equals(type)) color = "red";
    %>
        <p style="color: <%= color %>; font-weight: bold; padding: 10px; border: 1px solid <%= color %>;">
            <%= msg %>
        </p>
    <% } %>

    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Instructor</th>
            <th>Seats Left</th>
            <th>Actions</th>
        </tr>
        <%
            @SuppressWarnings("unchecked")
            List<Course> courses = (List<Course>) request.getAttribute("courseList");
            if (courses != null) {
                for (Course c : courses) {
        %>
        <tr>
            <td><%= c.getId() %></td>
            <td><%= c.getName() %></td>
            <td><%= c.getInstructor() %></td>
            <td><%= c.getRemainingSeats() %> / <%= c.getTotalSeats() %></td>
            <td>
                <div class="action-forms">
                    <form action="${pageContext.request.contextPath}/enroll" method="post">
                        <input type="hidden" name="courseId" value="<%= c.getId() %>">
                        <% if (c.getRemainingSeats() > 0) { %>
                            <button type="submit">Enroll</button>
                        <% } else { %>
                            <button disabled style="background-color: #ccc;">Full</button>
                        <% } %>
                    </form>

                    <form action="${pageContext.request.contextPath}/drop" method="post">
                         <input type="hidden" name="courseId" value="<%= c.getId() %>">
                         <button type="submit" style="color: red;">Drop</button>
                    </form>
                </div>
            </td>
        </tr>
        <%      }
            }
        %>
    </table>
    <br>
    <a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>