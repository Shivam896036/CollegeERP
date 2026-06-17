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
</html><%@page import="java.util.List"%>
<%@page import="com.erp.model.Book"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Library Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#141e30,#243b55);
    min-height:100vh;
    font-family:'Segoe UI',sans-serif;
}

.dashboard{
    padding:40px;
}

.header-card{
    background:white;
    border-radius:20px;
    padding:25px;
    margin-bottom:25px;
    box-shadow:0 5px 20px rgba(0,0,0,.15);
}

.stat-card{
    background:white;
    border-radius:20px;
    padding:25px;
    text-align:center;
    box-shadow:0 5px 20px rgba(0,0,0,.15);
}

.table-card{
    background:white;
    border-radius:20px;
    padding:25px;
    box-shadow:0 5px 20px rgba(0,0,0,.15);
}

.table tbody tr:hover{
    background:#f5f8ff;
}

.edit-btn{
    text-decoration:none;
    background:#0d6efd;
    color:white;
    padding:8px 12px;
    border-radius:8px;
    margin-right:5px;
}

.delete-btn{
    text-decoration:none;
    background:#dc3545;
    color:white;
    padding:8px 12px;
    border-radius:8px;
}

.badge-stock{
    background:#198754;
    color:white;
    padding:8px 12px;
    border-radius:20px;
}

.badge-low{
    background:#ffc107;
    color:black;
    padding:8px 12px;
    border-radius:20px;
}

</style>

</head>

<body>

<div class="container-fluid dashboard">

<%
List<Book> list =
(List<Book>)request.getAttribute("bookList");

int totalBooks = (list != null) ? list.size() : 0;
%>

<div class="header-card text-center">

    <h1>
        <i class="fas fa-book-open"></i>
        Library Management Dashboard
    </h1>

    <p class="text-muted">
        Manage Library Books, Authors and Inventory
    </p>

</div>

<div class="row mb-4">

    <div class="col-md-4">

        <div class="stat-card">

            <i class="fas fa-book fa-3x text-primary"></i>

            <h2 class="mt-3">
                <%= totalBooks %>
            </h2>

            <p>Total Books</p>

        </div>

    </div>

</div>

<div class="table-card">

    <h3 class="mb-4">
        <i class="fas fa-bookmark"></i>
        Library Books List
    </h3>

    <div class="table-responsive">

        <table class="table table-bordered table-hover align-middle">

            <thead class="table-dark">

            <tr>
                <th>ID</th>
                <th>Book Name</th>
                <th>Author</th>
                <th>Quantity</th>
                <th>Status</th>
                <th>Action</th>
            </tr>

            </thead>

            <tbody>

            <%
            if(list != null){

            for(Book b : list){
            %>

            <tr>

                <td><%=b.getBookId()%></td>

                <td>
                    <b><%=b.getBookName()%></b>
                </td>

                <td>
                    <%=b.getAuthorName()%>
                </td>

                <td>
                    <%=b.getQuantity()%>
                </td>

                <td>

                <%
                if(b.getQuantity() > 5){
                %>

                <span class="badge-stock">
                    Available
                </span>

                <%
                }else{
                %>

                <span class="badge-low">
                    Low Stock
                </span>

                <%
                }
                %>

                </td>

                <td>

                    <a class="edit-btn"
                       href="EditBookServlet?id=<%=b.getBookId()%>">

                       <i class="fas fa-pen"></i>
                       Edit

                    </a>

                    <a class="delete-btn"
                       href="DeleteBookServlet?id=<%=b.getBookId()%>"
                       onclick="return confirm('Delete this book?');">

                       <i class="fas fa-trash"></i>
                       Delete

                    </a>

                </td>

            </tr>

            <%
            }
            }
            %>

            </tbody>

        </table>

    </div>

</div>

</div>

</body>
</html>