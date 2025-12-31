<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.student.model.Student" %>

<%
    Student sObj = (Student) request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Modify Student</title>
</head>
<body>

<h1>Update Student Information</h1>

<form action="<%= request.getContextPath() %>/staff" method="post">
    <input type="hidden" name="action" value="update">
    <input type="hidden" name="id" value="<%= sObj.getId() %>">

    <p>
        Name:<br>
        <input type="text" name="name" value="<%= sObj.getName() %>" required>
    </p>

    <p>
        Email:<br>
        <input type="email" name="email" value="<%= sObj.getEmail() %>" required>
    </p>

    <p>
        Course:<br>
        <input type="text" name="course" value="<%= sObj.getCourse() %>" required>
    </p>

    <button type="submit">Save Changes</button>
</form>

<br>
<a href="<%= request.getContextPath() %>/staff?action=list">Cancel</a>

</body>
</html>
