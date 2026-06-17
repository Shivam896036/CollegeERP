<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List"%>
<%@ page import="com.erp.model.Subject"%>

<%
List<Subject> list =
(List<Subject>)request.getAttribute("subjectList");

int totalSubjects =
(list != null) ? list.size() : 0;
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Subject Management</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

body{
    font-family:'Poppins',sans-serif;
    background:linear-gradient(135deg,#0f172a,#1e293b);
    min-height:100vh;
}

.dashboard-header{
    background:linear-gradient(135deg,#06b6d4,#3b82f6);
    color:white;
    padding:30px;
    border-radius:20px;
    margin-bottom:25px;
    box-shadow:0 10px 25px rgba(0,0,0,.25);
}

.stats-card{
    background:white;
    border-radius:20px;
    padding:25px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,.12);
}

.table-container{
    background:white;
    border-radius:20px;
    overflow:hidden;
    box-shadow:0 10px 25px rgba(0,0,0,.15);
}

.subject-badge{
    background:#0d6efd;
    color:white;
    padding:8px 15px;
    border-radius:20px;
    font-size:13px;
}

.search-box{
    border-radius:12px;
    padding:12px;
}

.table tbody tr:hover{
    background:#eef7ff;
}

</style>

</head>

<body>

<div class="container py-4">

<div class="dashboard-header">

    <h1 class="fw-bold">
        📚 Subject Management System
    </h1>

    <p class="mb-0">
        Manage Academic Subjects & Curriculum Records
    </p>

</div>

<div class="row mb-4">

    <div class="col-md-3">

        <div class="stats-card">

            <i class="fas fa-book-open fa-3x text-primary"></i>

            <h2 class="mt-3 fw-bold">
                <%= totalSubjects %>
            </h2>

            <p class="text-muted mb-0">
                Total Subjects
            </p>

        </div>

    </div>

</div>

<div class="row mb-4">

    <div class="col-md-4">

        <input type="text"
               id="subjectSearch"
               class="form-control search-box"
               placeholder="🔍 Search Subject">

    </div>

    <div class="col-md-8 text-end">

        <a href="dashboard.jsp"
           class="btn btn-light">

            <i class="fas fa-home"></i>
            Dashboard

        </a>

        <a href="addSubject.jsp"
           class="btn btn-success">

            <i class="fas fa-plus"></i>
            Add Subject

        </a>

    </div>

</div>

<div class="table-container">

<div class="table-responsive">

<table id="subjectTable"
       class="table table-hover align-middle mb-0">

<thead class="table-dark">

<tr>

<th>ID</th>
<th>Subject Name</th>

</tr>

</thead>

<tbody>

<%
if(list != null && !list.isEmpty()){

for(Subject s : list){
%>

<tr>

<td>
    <strong><%=s.getSubjectId()%></strong>
</td>

<td>

<span class="subject-badge">

<%=s.getSubjectName()%>

</span>

</td>

</tr>

<%
}
}else{
%>

<tr>

<td colspan="2"
    class="text-center py-5">

<i class="fas fa-book fa-3x text-secondary"></i>

<h5 class="mt-3">
No Subjects Found
</h5>

</td>

</tr>

<%
}
%>

</tbody>

</table>

</div>

</div>

</div>

<script>

document.getElementById("subjectSearch")
.addEventListener("keyup", function(){

let value =
this.value.toLowerCase();

let rows =
document.querySelectorAll(
"#subjectTable tbody tr"
);

rows.forEach(function(row){

row.style.display =
row.innerText.toLowerCase()
.includes(value)
? ""
: "none";

});

});

</script>

</body>

</html>