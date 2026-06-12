<!DOCTYPE html>
<html>
<head>
<title>Result Report</title>
</head>
<body>

<h2>Student Result Report</h2>

<p>Student ID :
<%=request.getAttribute("studentId")%></p>

<p>Total Marks :
<%=request.getAttribute("totalMarks")%></p>

<p>Percentage :
<%=request.getAttribute("percentage")%>%</p>

<p>Status :
<b><%=request.getAttribute("status")%></b></p>

</body>
</html>