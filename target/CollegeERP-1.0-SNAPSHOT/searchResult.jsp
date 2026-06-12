<%@page import="com.erp.model.Student"%>

<%
Student s = (Student)request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>
<title>Search Result</title>
</head>
<body>

<h2>Student Details</h2>

<%
if(s != null){
%>

<p>ID : <%=s.getStudentId()%></p>
<p>Name : <%=s.getName()%></p>
<p>Email : <%=s.getEmail()%></p>
<p>Mobile : <%=s.getMobile()%></p>
<p>Course : <%=s.getCourse()%></p>

<%
}else{
%>

<h3>Student Not Found</h3>

<%
}
%>

</body>
</html>