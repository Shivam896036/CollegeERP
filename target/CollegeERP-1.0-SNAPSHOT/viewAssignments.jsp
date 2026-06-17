<%@page import="java.util.List"%>
<%@page import="com.erp.model.Assignment"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Assignments Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#1e3c72,#2a5298);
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
    padding:20px;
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
    background:#f5f9ff;
}

.action-btn{
    text-decoration:none;
    padding:8px 12px;
    border-radius:8px;
    color:white;
}

.edit-btn{
    background:#0d6efd;
}

.delete-btn{
    background:#dc3545;
}

</style>

</head>

<body>

<div class="container-fluid dashboard">

    <div class="header-card text-center">

        <h1>
            <i class="fas fa-tasks"></i>
            Assignment Management
        </h1>

        <p class="text-muted">
            View, Update and Manage Student Assignments
        </p>

    </div>

    <%
    List<Assignment> list =
    (List<Assignment>)request.getAttribute("assignmentList");

    int totalAssignments = (list != null) ? list.size() : 0;
    %>

    <div class="row mb-4">

        <div class="col-md-4">

            <div class="stat-card">

                <i class="fas fa-book fa-3x text-primary"></i>

                <h3 class="mt-3">
                    <%= totalAssignments %>
                </h3>

                <p>Total Assignments</p>

            </div>

        </div>

    </div>

    <div class="table-card">

        <h3 class="mb-4">
            Assignment Records
        </h3>

        <div class="table-responsive">

            <table class="table table-hover table-bordered align-middle">

                <thead class="table-dark">

                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Due Date</th>
                    <th>Action</th>
                </tr>

                </thead>

                <tbody>

                <%
                if(list != null){

                for(Assignment a : list){
                %>

                <tr>

                    <td>
                        <%=a.getAssignmentId()%>
                    </td>

                    <td>
                        <%=a.getTitle()%>
                    </td>

                    <td>
                        <%=a.getDescription()%>
                    </td>

                    <td>
                        <%=a.getDueDate()%>
                    </td>

                    <td>

                        <a class="action-btn edit-btn"
                           href="EditAssignmentServlet?id=<%=a.getAssignmentId()%>">

                           <i class="fas fa-pen"></i>
                           Edit

                        </a>

                        <a class="action-btn delete-btn"
                           href="DeleteAssignmentServlet?id=<%=a.getAssignmentId()%>"
                           onclick="return confirm('Delete this assignment?');">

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