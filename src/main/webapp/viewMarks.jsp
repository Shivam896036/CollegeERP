<%@page import="java.util.List"%>
<%@page import="com.erp.model.Marks"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Result Management Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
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
    background:#eef7ff;
}

.good{
    background:#198754;
    color:white;
    padding:6px 12px;
    border-radius:20px;
    font-weight:bold;
}

.average{
    background:#ffc107;
    color:black;
    padding:6px 12px;
    border-radius:20px;
    font-weight:bold;
}

.poor{
    background:#dc3545;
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
List<Marks> list =
(List<Marks>)request.getAttribute("marksList");

int totalResults = (list != null) ? list.size() : 0;
%>

<div class="header-card text-center">

    <h1>
        <i class="fas fa-graduation-cap"></i>
        Result Management Dashboard
    </h1>

    <p class="text-muted">
        View Student Marks, Exams and Academic Performance
    </p>

</div>

<div class="row mb-4">

    <div class="col-md-4">

        <div class="stat-card">

            <i class="fas fa-file-alt fa-3x text-primary"></i>

            <h2 class="mt-3">
                <%= totalResults %>
            </h2>

            <p>Total Result Records</p>

        </div>

    </div>

</div>

<div class="table-card">

    <h3 class="mb-4">
        <i class="fas fa-chart-line"></i>
        Student Marks Report
    </h3>

    <div class="table-responsive">

        <table class="table table-bordered table-hover align-middle">

            <thead class="table-dark">

            <tr>
                <th>Mark ID</th>
                <th>Student ID</th>
                <th>Subject ID</th>
                <th>Exam ID</th>
                <th>Marks</th>
                <th>Performance</th>
            </tr>

            </thead>

            <tbody>

            <%
            if(list != null){

            for(Marks m : list){
            %>

            <tr>

                <td><%=m.getMarkId()%></td>

                <td><%=m.getStudentId()%></td>

                <td><%=m.getSubjectId()%></td>

                <td><%=m.getExamId()%></td>

                <td>
                    <strong><%=m.getMarksObtained()%></strong>
                </td>

                <td>

                <%
                int marks = m.getMarksObtained();

                if(marks >= 75){
                %>

                <span class="good">
                    Excellent
                </span>

                <%
                }else if(marks >= 40){
                %>

                <span class="average">
                    Average
                </span>

                <%
                }else{
                %>

                <span class="poor">
                    Fail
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