<%@page import="java.util.List"%>
<%@page import="com.erp.model.Notice"%>

<!DOCTYPE html>
<html>
<head>
<title>Notices</title>
</head>
<body>

<h2>Notice Board</h2>

<table border="1">

<tr>
<th>ID</th>
<th>Title</th>
<th>Notice</th>
<th>Date</th>
<th>Action</th>
</tr>

<%
List<Notice> list =
(List<Notice>)request.getAttribute("noticeList");

if(list != null){

for(Notice n : list){
%>

<tr>
<td><%=n.getNoticeId()%></td>
<td><%=n.getTitle()%></td>
<td><%=n.getNoticeText()%></td>
<td><%=n.getNoticeDate()%></td>
<td>

<a href="EditNoticeServlet?id=<%=n.getNoticeId()%>">
Edit
</a>

|

<a href="DeleteNoticeServlet?id=<%=n.getNoticeId()%>">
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