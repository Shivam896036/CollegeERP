<%@page import="com.erp.model.Book"%>

<%
Book b = (Book)request.getAttribute("book");
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Book</title>
</head>
<body>

<h2>Edit Book</h2>

<form action="UpdateBookServlet" method="post">

<input type="hidden"
name="id"
value="<%=b.getBookId()%>">

Book Name:
<input type="text"
name="bookName"
value="<%=b.getBookName()%>">

<br><br>

Author:
<input type="text"
name="authorName"
value="<%=b.getAuthorName()%>">

<br><br>

Quantity:
<input type="number"
name="quantity"
value="<%=b.getQuantity()%>">

<br><br>

<input type="submit"
value="Update Book">

</form>

</body>
</html>