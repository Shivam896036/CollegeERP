<%@page import="java.util.List"%>
<%@page import="com.erp.model.Assignment"%>

<!DOCTYPE html>
<html>
<head>
<title>Assignments</title>
</head>
<body>

<h2>Assignments List</h2>

<table border="1">

<tr>
<th>ID</th>
<th>Title</th>
<th>Description</th>
<th>Due Date</th>
<th>Action</th>
</tr>

<%
List<Assignment> list =
(List<Assignment>)request.getAttribute("assignmentList");

if(list != null){

for(Assignment a : list){
%>

<tr>
<td><%=a.getAssignmentId()%></td>
<td><%=a.getTitle()%></td>
<td><%=a.getDescription()%></td>
<td><%=a.getDueDate()%></td>
<td>
<a href="EditAssignmentServlet?id=<%=a.getAssignmentId()%>">
Edit
</a>

|

<a href="DeleteAssignmentServlet?id=<%=a.getAssignmentId()%>">
Delete
</a>
</td>
</tr>

<%
}
}
%>

</table>

</body>
</html>