<%@page import="java.util.List"%>
<%@page import="com.erp.model.Marks"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Result Report</title>
</head>
<body>

<h2>Student Result Report</h2>

<table border="1" cellpadding="10">

<tr>
<th>Mark ID</th>
<th>Student ID</th>
<th>Subject ID</th>
<th>Exam ID</th>
<th>Marks</th>
</tr>

<%
List<Marks> list =
(List<Marks>)request.getAttribute("marksList");

if(list != null){

for(Marks m : list){
%>

<tr>
<td><%=m.getMarkId()%></td>
<td><%=m.getStudentId()%></td>
<td><%=m.getSubjectId()%></td>
<td><%=m.getExamId()%></td>
<td><%=m.getMarksObtained()%></td>
</tr>

<%
}
}
%>

</table>

</body>
</html>