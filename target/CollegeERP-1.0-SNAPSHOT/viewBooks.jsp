<%@page import="java.util.List"%>
<%@page import="com.erp.model.Book"%>

<!DOCTYPE html>
<html>
<head>
<title>Books List</title>
</head>
<body>

<h2>Library Books</h2>

<table border="1">

<tr>
<th>ID</th>
<th>Book Name</th>
<th>Author</th>
<th>Quantity</th>
<th>Action</th>
</tr>

<%
List<Book> list =
(List<Book>)request.getAttribute("bookList");

if(list != null){

for(Book b : list){
%>

<tr>
<td><%=b.getBookId()%></td>
<td><%=b.getBookName()%></td>
<td><%=b.getAuthorName()%></td>
<td><%=b.getQuantity()%></td>

<td>
<a href="EditBookServlet?id=<%=b.getBookId()%>">
Edit
</a>

|

<a href="DeleteBookServlet?id=<%=b.getBookId()%>">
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