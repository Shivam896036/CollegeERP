<%@page import="com.erp.model.Notice"%>

<%
Notice n =
(Notice)request.getAttribute("notice");
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Notice</title>
</head>
<body>

<h2>Edit Notice</h2>

<form action="UpdateNoticeServlet" method="post">

<input type="hidden"
name="id"
value="<%=n.getNoticeId()%>">

Title:
<input type="text"
name="title"
value="<%=n.getTitle()%>">

<br><br>

Notice:
<input type="text"
name="noticeText"
value="<%=n.getNoticeText()%>">

<br><br>

Date:
<input type="date"
name="noticeDate"
value="<%=n.getNoticeDate()%>">

<br><br>

<input type="submit"
value="Update Notice">

</form>

</body>
</html>