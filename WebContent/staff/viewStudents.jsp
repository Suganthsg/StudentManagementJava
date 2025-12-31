<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, com.student.model.Student" %>

<%
    List<Student> studentData = (List<Student>) request.getAttribute("students");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Students Overview</title>
</head>
<body>

<h1>Student Database</h1>

<p>
    <a href="<%= request.getContextPath() %>/staff?action=addForm">➕ Register Student</a>
</p>

<table border="1" cellspacing="0" cellpadding="8">
    <tr>
        <th>Student ID</th>
        <th>Student Name</th>
        <th>Email</th>
        <th>Course</th>
        <th>Manage</th>
    </tr>

    <%
        if (studentData != null && !studentData.isEmpty()) {
            for (Student st : studentData) {
    %>
    <tr>
        <td><%= st.getId() %></td>
        <td><%= st.getName() %></td>
        <td><%= st.getEmail() %></td>
        <td><%= st.getCourse() %></td>
        <td>
            <a href="<%= request.getContextPath() %>/staff?action=edit&id=<%= st.getId() %>">Update</a>
            |
            <a href="<%= request.getContextPath() %>/staff?action=delete&id=<%= st.getId() %>"
               onclick="return confirm('Are you sure?');">
               Remove
            </a>
        </td>
    </tr>
    <%
            }
        } else {
    %>
    <tr>
        <td colspan="5">No students found</td>
    </tr>
    <%
        }
    %>
</table>

</body>
</html>
