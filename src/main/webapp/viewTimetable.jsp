<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List"%>
<%@ page import="com.erp.model.Timetable"%>

<%
List<Timetable> list =
(List<Timetable>)request.getAttribute("timetables");

int totalTimetables =
(list != null) ? list.size() : 0;
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Timetable Management</title>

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
    background:linear-gradient(135deg,#f59e0b,#ef4444);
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

.search-box{
    border-radius:12px;
    padding:12px;
}

.day-badge{
    background:#0d6efd;
    color:white;
    padding:8px 14px;
    border-radius:20px;
    font-size:13px;
}

.table tbody tr:hover{
    background:#f8f9ff;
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
        📅 Timetable Management
    </h1>

    <p class="mb-0">
        Manage College Schedule, Faculty & Subjects
    </p>

</div>

<div class="row mb-4">

    <div class="col-md-3">

        <div class="stats-card">

            <i class="fas fa-calendar-days fa-3x text-warning"></i>

            <h2 class="mt-3 fw-bold">
                <%= totalTimetables %>
            </h2>

            <p class="text-muted mb-0">
                Total Timetable Entries
            </p>

        </div>

    </div>

</div>

<div class="row mb-4">

    <div class="col-md-4">

        <input type="text"
               id="timetableSearch"
               class="form-control search-box"
               placeholder="🔍 Search Timetable">

    </div>

    <div class="col-md-8 text-end">

        <a href="dashboard.jsp"
           class="btn btn-light">

            <i class="fas fa-home"></i>
            Dashboard

        </a>

        <a href="addTimetable.jsp"
           class="btn btn-success">

            <i class="fas fa-plus"></i>
            Add Timetable

        </a>

    </div>

</div>

<div class="table-container">

<div class="table-responsive">

<table id="timetableTable"
       class="table table-hover align-middle mb-0">

<thead class="table-dark">

<tr>

<th>ID</th>
<th>Subject</th>
<th>Faculty</th>
<th>Day</th>
<th>Time Slot</th>
<th>Action</th>

</tr>

</thead>

<tbody>

<%
if(list != null && !list.isEmpty()){

for(Timetable t : list){
%>

<tr>

<td>
<strong><%=t.getTimetableId()%></strong>
</td>

<td>
<i class="fas fa-book text-primary"></i>
<%=t.getSubjectName()%>
</td>

<td>
<i class="fas fa-user-tie text-success"></i>
<%=t.getFacultyName()%>
</td>

<td>
<span class="day-badge">
<%=t.getDayName()%>
</span>
</td>

<td>
<i class="fas fa-clock text-danger"></i>
<%=t.getTimeSlot()%>
</td>

<td>

<a href="EditTimetableServlet?id=<%=t.getTimetableId()%>"
   class="btn btn-outline-primary btn-sm action-btn">

<i class="fas fa-edit"></i>
Edit

</a>

<a href="DeleteTimetableServlet?id=<%=t.getTimetableId()%>"
   class="btn btn-outline-danger btn-sm action-btn"
   onclick="return confirm('Delete Timetable Record?')">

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

<td colspan="6"
    class="text-center py-5">

<i class="fas fa-calendar-xmark fa-3x text-secondary"></i>

<h5 class="mt-3">
No Timetable Records Found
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

document.getElementById("timetableSearch")
.addEventListener("keyup", function(){

let value =
this.value.toLowerCase();

let rows =
document.querySelectorAll(
"#timetableTable tbody tr"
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