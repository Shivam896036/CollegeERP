<%@page import="java.util.List"%>
<%@page import="com.erp.model.Fee"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Fee Report</title>
</head>
<body>

<h2>Fee Report</h2>

<table border="1" cellpadding="10">

<tr>
<th>Fee ID</th>
<th>Student ID</th>
<th>Amount</th>
<th>Fee Date</th>
<th>Status</th>
</tr>

<%
List<Fee> list =
(List<Fee>)request.getAttribute("feeList");

if(list != null){

for(Fee f : list){
%>

<tr>
<td><%=f.getFeeId()%></td>
<td><%=f.getStudentId()%></td>
<td><%=f.getAmount()%></td>
<td><%=f.getFeeDate()%></td>
<td><%=f.getStatus()%></td>
</tr>

<%
}
}
%>

</table>

</body>
</html>