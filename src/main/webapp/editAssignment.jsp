<%@page import="com.erp.model.Assignment"%>

<%
Assignment a =
(Assignment)request.getAttribute("assignment");
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Assignment</title>
</head>
<body>

<h2>Edit Assignment</h2>

<form action="UpdateAssignmentServlet" method="post">

<input type="hidden"
name="id"
value="<%=a.getAssignmentId()%>">

Title:
<input type="text"
name="title"
value="<%=a.getTitle()%>">

<br><br>

Description:
<input type="text"
name="description"
value="<%=a.getDescription()%>">

<br><br>

Due Date:
<input type="date"
name="dueDate"
value="<%=a.getDueDate()%>">

<br><br>

<input type="submit"
value="Update Assignment">

</form>

</body>
</html>