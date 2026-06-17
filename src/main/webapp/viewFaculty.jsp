<%@page import="java.util.List"%>
<%@page import="com.erp.model.Faculty"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Faculty Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#0f172a,#1e293b);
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
    transition:.3s;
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
    background:#f4f9ff;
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

.add-btn{
    background:#198754;
    color:white;
    padding:12px 20px;
    border-radius:10px;
    text-decoration:none;
    font-weight:bold;
}

.faculty-badge{
    background:#0dcaf0;
    color:white;
    padding:6px 12px;
    border-radius:20px;
}

</style>

</head>

<body>

<div class="container-fluid dashboard">

<%
List<Faculty> list =
(List<Faculty>)request.getAttribute("facultyList");

int totalFaculty = (list != null) ? list.size() : 0;
%>

<div class="header-card text-center">

    <h1>
        <i class="fas fa-chalkboard-teacher"></i>
        Faculty Management Dashboard
    </h1>

    <p class="text-muted">
        Manage Faculty Records, Departments and Contact Details
    </p>

</div>

<div class="row mb-4">

    <div class="col-md-4">

        <div class="stat-card">

            <i class="fas fa-user-tie fa-3x text-primary"></i>

            <h2 class="mt-3">
                <%= totalFaculty %>
            </h2>

            <p>Total Faculty Members</p>

        </div>

    </div>

</div>

<div class="table-card">

    <div class="d-flex justify-content-between align-items-center mb-4">

        <h3>
            <i class="fas fa-users"></i>
            Faculty Records
        </h3>

        <a href="addFaculty.jsp" class="add-btn">
            <i class="fas fa-plus"></i>
            Add Faculty
        </a>

    </div>

    <div class="table-responsive">

        <table class="table table-bordered table-hover align-middle">

            <thead class="table-dark">

            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Mobile</th>
                <th>Department</th>
                <th>Action</th>
            </tr>

            </thead>

            <tbody>

            <%
            if(list != null){

            for(Faculty f : list){
            %>

            <tr>

                <td>
                    <%=f.getFacultyId()%>
                </td>

                <td>
                    <strong><%=f.getName()%></strong>
                </td>

                <td>
                    <%=f.getEmail()%>
                </td>

                <td>
                    <%=f.getMobile()%>
                </td>

                <td>
                    <span class="faculty-badge">
                        <%=f.getDepartment()%>
                    </span>
                </td>

                <td>

                    <a class="edit-btn"
                       href="EditFacultyServlet?id=<%=f.getFacultyId()%>">

                        <i class="fas fa-pen"></i>
                        Edit

                    </a>

                    <a class="delete-btn"
                       href="DeleteFacultyServlet?id=<%=f.getFacultyId()%>"
                       onclick="return confirm('Delete Faculty?')">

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