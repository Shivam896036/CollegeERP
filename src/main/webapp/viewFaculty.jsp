<%@page import="java.util.List"%>
<%@page import="com.erp.model.Faculty"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Faculty List</title>
</head>
<body>

<h2>Faculty List</h2>

<table border="1" cellpadding="10">

<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Mobile</th>
<th>Department</th>
<th>Action</th>
</tr>

<%
List<Faculty> list =
(List<Faculty>)request.getAttribute("facultyList");

if(list != null){

for(Faculty f : list){
%>

<tr>
<td><%=f.getFacultyId()%></td>
<td><%=f.getName()%></td>
<td><%=f.getEmail()%></td>
<td><%=f.getMobile()%></td>
<td><%=f.getDepartment()%></td>
<td>
<a href="EditFacultyServlet?id=<%=f.getFacultyId()%>">
Edit
</a>

|

<a href="DeleteFacultyServlet?id=<%=f.getFacultyId()%>"
onclick="return confirm('Delete Faculty?')">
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

<a href="addFaculty.jsp">Add Faculty</a>

</body>
</html>