<%@page import="java.util.List"%>
<%@page import="com.erp.model.Attendance"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Attendance Report</title>
</head>
<body>

<h2>Attendance Report</h2>

<table border="1" cellpadding="10">

<tr>
<th>ID</th>
<th>Student ID</th>
<th>Date</th>
<th>Status</th>
</tr>

<%
List<Attendance> list =
(List<Attendance>)request.getAttribute("attendanceList");

if(list != null){

for(Attendance a : list){
%>

<tr>
<td><%=a.getAttendanceId()%></td>
<td><%=a.getStudentId()%></td>
<td><%=a.getAttendanceDate()%></td>
<td><%=a.getStatus()%></td>
</tr>

<%
}
}
%>

</table>

</body>
</html>