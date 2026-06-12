<%@page import="com.erp.model.Faculty"%>

<%
Faculty f = (Faculty)request.getAttribute("faculty");
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Faculty</title>
</head>
<body>

<h2>Edit Faculty</h2>

<form action="UpdateFacultyServlet" method="post">

<input type="hidden"
name="id"
value="<%=f.getFacultyId()%>">

Name:
<input type="text"
name="name"
value="<%=f.getName()%>">

<br><br>

Email:
<input type="text"
name="email"
value="<%=f.getEmail()%>">

<br><br>

Mobile:
<input type="text"
name="mobile"
value="<%=f.getMobile()%>">

<br><br>

Department:
<input type="text"
name="department"
value="<%=f.getDepartment()%>">

<br><br>

<input type="submit" value="Update Faculty">

</form>

</body>
</html>