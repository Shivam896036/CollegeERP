<%@page import="java.util.List"%>
<%@page import="com.erp.model.BookIssue"%>

<!DOCTYPE html>
<html>
<head>
<title>Issued Books</title>
</head>
<body>

<h2>Issued Books List</h2>

<table border="1">

<tr>
<th>Issue ID</th>
<th>Student ID</th>
<th>Book ID</th>
<th>Issue Date</th>
<th>Return Date</th>
</tr>

<%
List<BookIssue> list =
(List<BookIssue>)request.getAttribute("issueList");

if(list != null){

for(BookIssue b : list){
%>

<tr>
<td><%=b.getIssueId()%></td>
<td><%=b.getStudentId()%></td>
<td><%=b.getBookId()%></td>
<td><%=b.getIssueDate()%></td>
<td><%=b.getReturnDate()%></td>
</tr>

<%
}
}
%>

</table>

</body>
</html>