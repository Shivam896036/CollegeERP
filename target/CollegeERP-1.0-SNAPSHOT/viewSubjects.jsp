<%@page import="java.util.List"%>
<%@page import="com.erp.model.Subject"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Subjects</title>
</head>
<body>

<h2>Subjects List</h2>

<table border="1">

<tr>
<th>ID</th>
<th>Subject Name</th>
</tr>

<%
List<Subject> list =
(List<Subject>)request.getAttribute("subjectList");

if(list != null){

for(Subject s : list){
%>

<tr>
<td><%=s.getSubjectId()%></td>
<td><%=s.getSubjectName()%></td>
</tr>

<%
}
}
%>

</table>

</body>
</html>