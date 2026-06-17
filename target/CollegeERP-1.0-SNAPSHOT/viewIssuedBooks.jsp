<%@page import="java.util.List"%>
<%@page import="com.erp.model.BookIssue"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Issued Books Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#232526,#414345);
    min-height:100vh;
    font-family:'Segoe UI',sans-serif;
}

.dashboard{
    padding:40px;
}

.header-card{
    background:white;
    border-radius:25px;
    padding:30px;
    margin-bottom:25px;
    box-shadow:0 10px 25px rgba(0,0,0,.15);
}

.stat-card{
    background:white;
    border-radius:20px;
    padding:25px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,.12);
}

.table-card{
    background:white;
    border-radius:25px;
    padding:25px;
    box-shadow:0 10px 25px rgba(0,0,0,.12);
}

.table tbody tr:hover{
    background:#f5f8ff;
}

.active-badge{
    background:#198754;
    color:white;
    padding:6px 12px;
    border-radius:20px;
    font-weight:bold;
}

.returned-badge{
    background:#0d6efd;
    color:white;
    padding:6px 12px;
    border-radius:20px;
    font-weight:bold;
}

</style>

</head>

<body>

<div class="container-fluid dashboard">

<%
List<BookIssue> list =
(List<BookIssue>)request.getAttribute("issueList");

int totalIssues = (list != null) ? list.size() : 0;
%>

<div class="header-card text-center">

    <h1>
        <i class="fas fa-book-reader"></i>
        Library Issue Management
    </h1>

    <p class="text-muted">
        Monitor Issued Books and Return Records
    </p>

</div>

<div class="row mb-4">

    <div class="col-md-4">

        <div class="stat-card">

            <i class="fas fa-book fa-3x text-primary"></i>

            <h2 class="mt-3">
                <%= totalIssues %>
            </h2>

            <p>Total Issued Books</p>

        </div>

    </div>

</div>

<div class="table-card">

    <h3 class="mb-4">

        <i class="fas fa-list"></i>
        Issued Books Records

    </h3>

    <div class="table-responsive">

        <table class="table table-bordered table-hover align-middle">

            <thead class="table-dark">

            <tr>
                <th>Issue ID</th>
                <th>Student ID</th>
                <th>Book ID</th>
                <th>Issue Date</th>
                <th>Return Date</th>
                <th>Status</th>
            </tr>

            </thead>

            <tbody>

            <%
            if(list != null){

            for(BookIssue b : list){
            %>

            <tr>

                <td><%=b.getIssueId()%></td>

                <td><%=b.getStudentId()%></td>

                <td><%=b.getBookId()%></td>

                <td><%=b.getIssueDate()%></td>

                <td>
                    <%=b.getReturnDate()%>
                </td>

                <td>

                <%
                if(b.getReturnDate() == null){
                %>

                <span class="active-badge">
                    Issued
                </span>

                <%
                }else{
                %>

                <span class="returned-badge">
                    Returned
                </span>

                <%
                }
                %>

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