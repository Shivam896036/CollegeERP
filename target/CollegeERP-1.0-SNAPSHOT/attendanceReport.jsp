<%@page import="com.erp.dao.AttendanceDAO"%>

<%
AttendanceDAO dao = new AttendanceDAO();

int studentId = 101;

int present = dao.getPresentCount(studentId);
int total = dao.getTotalAttendance(studentId);

double percentage = 0;

if(total > 0){
    percentage = (present * 100.0) / total;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Attendance Report</title>
</head>
<body>

<h2>Attendance Report</h2>

<p>Student ID : <%= studentId %></p>

<p>Present Days : <%= present %></p>

<p>Total Classes : <%= total %></p>

<p>Attendance Percentage : <%= String.format("%.2f", percentage) %>%</p>

<%
if(percentage >= 75){
%>
<h3>Eligible</h3>
<%
}else{
%>
<h3>Short Attendance</h3>
<%
}
%>

</body>
</html>