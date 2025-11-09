<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Security check: If no student is in session, kick them back to login
    if (session.getAttribute("student") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head><title>Dashboard</title></head>
<body>
    <h1>Welcome, ${student.name}!</h1>
    <p>You have successfully logged in.</p>
    
    <h3>Quick Actions</h3>
    <ul>
        <li><a href="catalog">View Course Catalog</a></li>
    </ul>
</body>
</html>