<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add New Learner</title>
</head>
<body>

<h1>Student Registration Form</h1>

<form action="<%= request.getContextPath() %>/staff" method="post">
    <input type="hidden" name="action" value="add">

    <p>
        <strong>Full Name</strong><br>
        <input type="text" name="name" required>
    </p>

    <p>
        <strong>Email ID</strong><br>
        <input type="email" name="email" required>
    </p>

    <p>
        <strong>Enrolled Course</strong><br>
        <input type="text" name="course" required>
    </p>

    <input type="submit" value="Add Student">
</form>

<hr>
<a href="<%= request.getContextPath() %>/staff?action=list">View Student List</a>

</body>
</html>
