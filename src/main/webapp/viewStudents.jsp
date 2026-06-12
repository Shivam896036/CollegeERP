<%@page import="java.util.List"%>
<%@page import="com.erp.model.Student"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Students List</title>
</head>
<body>

<h2>Students List</h2>

<table border="1" cellpadding="10">

<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Mobile</th>
<th>Course</th>
<th>Action</th>
</tr>

<%
List<Student> list =
(List<Student>)request.getAttribute("students");

if(list != null){

for(Student s : list){
%>

<tr>
<td><%=s.getStudentId()%></td>
<td><%=s.getName()%></td>
<td><%=s.getEmail()%></td>
<td><%=s.getMobile()%></td>
<td><%=s.getCourse()%></td>

<td>
<a href="EditStudentServlet?id=<%=s.getStudentId()%>">
Edit
</a>

|

<a href="DeleteStudentServlet?id=<%=s.getStudentId()%>"
onclick="return confirm('Delete Student?')">
Delete
</a>
</td>

</tr>

<%
}
}
%>

</table>

<br><br>

<a href="addStudent.jsp">Add New Student</a>

</body>
</html>