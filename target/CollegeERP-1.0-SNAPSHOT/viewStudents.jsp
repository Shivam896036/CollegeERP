<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List"%>
<%@ page import="com.erp.model.Student"%>

<%
List<Student> list =
(List<Student>)request.getAttribute("students");

int totalStudents =
(list != null) ? list.size() : 0;
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Student Management</title>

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
    background:linear-gradient(135deg,#2563eb,#7c3aed);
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

.student-avatar{
    width:55px;
    height:55px;
    object-fit:cover;
    border-radius:50%;
    border:3px solid #0d6efd;
    transition:.4s;
}

.student-avatar:hover{
    transform:scale(1.2);
    box-shadow:0 0 20px rgba(13,110,253,.5);
}

.avatar-placeholder{
    width:55px;
    height:55px;
    border-radius:50%;
    background:#e9ecef;
    display:flex;
    align-items:center;
    justify-content:center;
}

.search-box{
    border-radius:12px;
    padding:12px;
}

.course-badge{
    background:#0d6efd;
    color:white;
    padding:8px 14px;
    border-radius:20px;
    font-size:13px;
}

.table tbody tr:hover{
    background:#f5f9ff;
}

.action-btn{
    border-radius:20px;
}

</style>

</head>

<body>

<div class="container py-4">

<div class="dashboard-header">

    <h1 class="fw-bold">
        🎓 College ERP Student Management
    </h1>

    <p class="mb-0">
        Manage Student Records, Photos, Courses and Academic Details
    </p>

</div>

<div class="row mb-4">

    <div class="col-md-3">

        <div class="stats-card">

            <i class="fas fa-user-graduate fa-3x text-primary"></i>

            <h2 class="mt-3 fw-bold">
                <%= totalStudents %>
            </h2>

            <p class="text-muted mb-0">
                Total Students
            </p>

        </div>

    </div>

</div>

<div class="row mb-4">

    <div class="col-md-4">

        <input type="text"
               id="studentSearch"
               class="form-control search-box"
               placeholder="🔍 Search Student">

    </div>

    <div class="col-md-8 text-end">

        <a href="dashboard.jsp"
           class="btn btn-light">

            <i class="fas fa-home"></i>
            Dashboard

        </a>

        <a href="addStudent.jsp"
           class="btn btn-success">

            <i class="fas fa-plus"></i>
            Add Student

        </a>

    </div>

</div>

<div class="table-container">

<div class="table-responsive">

<table id="studentTable"
       class="table table-hover align-middle mb-0">

<thead class="table-dark">

<tr>

<th>ID</th>
<th>Photo</th>
<th>Name</th>
<th>Email</th>
<th>Mobile</th>
<th>Course</th>
<th>Action</th>

</tr>

</thead>

<tbody>

<%
if(list != null && !list.isEmpty()){

for(Student s : list){
%>

<tr>

<td>
    <strong><%=s.getStudentId()%></strong>
</td>

<td>

<%
if(s.getPhoto()!=null && !s.getPhoto().isEmpty()){
%>

<img src="uploads/<%=s.getPhoto()%>"
     class="student-avatar">

<%
}else{
%>

<div class="avatar-placeholder">

<i class="fas fa-user text-secondary"></i>

</div>

<%
}
%>

</td>

<td>

<strong>
<%=s.getName()%>
</strong>

</td>

<td>

<i class="fas fa-envelope text-secondary"></i>

<%=s.getEmail()%>

</td>

<td>

<i class="fas fa-phone text-secondary"></i>

<%=s.getMobile()%>

</td>

<td>

<span class="course-badge">

<%=s.getCourse()%>

</span>

</td>

<td>

<a href="EditStudentServlet?id=<%=s.getStudentId()%>"
   class="btn btn-outline-primary btn-sm action-btn">

<i class="fas fa-edit"></i>
Edit

</a>

<a href="DeleteStudentServlet?id=<%=s.getStudentId()%>"
   class="btn btn-outline-danger btn-sm action-btn"
   onclick="return confirm('Delete Student Record?')">

<i class="fas fa-trash"></i>
Delete

</a>

</td>

</tr>

<%
}
}else{
%>

<tr>

<td colspan="7"
    class="text-center py-5">

<i class="fas fa-folder-open fa-3x text-secondary"></i>

<h5 class="mt-3">
No Student Records Found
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

document.getElementById("studentSearch")
.addEventListener("keyup", function(){

let value =
this.value.toLowerCase();

let rows =
document.querySelectorAll(
"#studentTable tbody tr"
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