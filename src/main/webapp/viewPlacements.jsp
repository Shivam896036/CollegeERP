<%@page import="java.util.List"%>
<%@page import="com.erp.model.Placement"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Placement Management Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#141E30,#243B55);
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
    transition:0.3s;
}

.stat-card:hover{
    transform:translateY(-5px);
}

.table-card{
    background:white;
    border-radius:25px;
    padding:25px;
    box-shadow:0 10px 25px rgba(0,0,0,.12);
}

.table tbody tr:hover{
    background:#f4f8ff;
}

.selected{
    background:#198754;
    color:white;
    padding:6px 12px;
    border-radius:20px;
    font-weight:bold;
}

.pending{
    background:#ffc107;
    color:black;
    padding:6px 12px;
    border-radius:20px;
    font-weight:bold;
}

.rejected{
    background:#dc3545;
    color:white;
    padding:6px 12px;
    border-radius:20px;
    font-weight:bold;
}

.edit-btn{
    background:#0d6efd;
    color:white;
    padding:8px 14px;
    border-radius:8px;
    text-decoration:none;
}

.delete-btn{
    background:#dc3545;
    color:white;
    padding:8px 14px;
    border-radius:8px;
    text-decoration:none;
}

</style>

</head>

<body>

<div class="container-fluid dashboard">

<%
List<Placement> list =
(List<Placement>)request.getAttribute("placementList");

int totalPlacements = (list != null) ? list.size() : 0;
%>

<div class="header-card text-center">

    <h1>
        <i class="fas fa-briefcase"></i>
        Placement Management Dashboard
    </h1>

    <p class="text-muted">
        Track Student Placements, Companies and Packages
    </p>

</div>

<div class="row mb-4">

    <div class="col-md-4">

        <div class="stat-card">

            <i class="fas fa-user-graduate fa-3x text-success"></i>

            <h2 class="mt-3">
                <%= totalPlacements %>
            </h2>

            <p>Total Placement Records</p>

        </div>

    </div>

</div>

<div class="table-card">

    <h3 class="mb-4">
        <i class="fas fa-building"></i>
        Placement Records
    </h3>

    <div class="table-responsive">

        <table class="table table-bordered table-hover align-middle">

            <thead class="table-dark">

            <tr>
                <th>ID</th>
                <th>Student ID</th>
                <th>Company</th>
                <th>Package (LPA)</th>
                <th>Status</th>
                <th>Action</th>
            </tr>

            </thead>

            <tbody>

            <%
            if(list != null){

            for(Placement p : list){
            %>

            <tr>

                <td><%=p.getPlacementId()%></td>

                <td><%=p.getStudentId()%></td>

                <td>
                    <strong><%=p.getCompanyName()%></strong>
                </td>

                <td>
                    ? <%=p.getPackageAmount()%>
                </td>

                <td>

                <%
                if("Selected".equalsIgnoreCase(p.getStatus())){
                %>

                <span class="selected">Selected</span>

                <%
                }else if("Pending".equalsIgnoreCase(p.getStatus())){
                %>

                <span class="pending">Pending</span>

                <%
                }else{
                %>

                <span class="rejected">Rejected</span>

                <%
                }
                %>

                </td>

                <td>

                    <a class="edit-btn"
                       href="EditPlacementServlet?id=<%=p.getPlacementId()%>">
                       <i class="fas fa-pen"></i> Edit
                    </a>

                    <a class="delete-btn"
                       href="DeletePlacementServlet?id=<%=p.getPlacementId()%>"
                       onclick="return confirm('Delete Placement Record?')">
                       <i class="fas fa-trash"></i> Delete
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