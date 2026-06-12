<%@page import="com.erp.model.Student"%>

<%
Student s = (Student)request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Student</title>
</head>
<body>

<h2>Edit Student</h2>

<form action="UpdateStudentServlet" method="post">

    <input type="hidden"
           name="id"
           value="<%=s.getStudentId()%>">

    Name:
    <input type="text"
           name="name"
           value="<%=s.getName()%>">

    <br><br>

    Email:
    <input type="text"
           name="email"
           value="<%=s.getEmail()%>">

    <br><br>

    Mobile:
    <input type="text"
           name="mobile"
           value="<%=s.getMobile()%>">

    <br><br>

    Course:
    <input type="text"
           name="course"
           value="<%=s.getCourse()%>">

    <br><br>

    <input type="submit" value="Update Student">

</form>

</body>
</html>