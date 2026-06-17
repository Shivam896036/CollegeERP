<%@page import="java.util.List"%>
<%@page import="com.erp.model.Notice"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Notice Board Dashboard</title>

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
    background:#eef5ff;
}

.notice-badge{
    background:#0d6efd;
    color:white;
    padding:6px 12px;
    border-radius:20px;
    font-size:12px;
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
List<Notice> list =
(List<Notice>)request.getAttribute("noticeList");

int totalNotices = (list != null) ? list.size() : 0;
%>

<div class="header-card text-center">

    <h1>
        <i class="fas fa-bullhorn"></i>
        College Notice Board
    </h1>

    <p class="text-muted">
        Manage Important Announcements and Circulars
    </p>

</div>

<div class="row mb-4">

    <div class="col-md-4">

        <div class="stat-card">

            <i class="fas fa-bell fa-3x text-primary"></i>

            <h2 class="mt-3">
                <%= totalNotices %>
            </h2>

            <p>Total Notices</p>

        </div>

    </div>

</div>

<div class="table-card">

    <h3 class="mb-4">
        <i class="fas fa-clipboard-list"></i>
        Notice Records
    </h3>

    <div class="table-responsive">

        <table class="table table-bordered table-hover align-middle">

            <thead class="table-dark">

            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Notice</th>
                <th>Date</th>
                <th>Type</th>
                <th>Action</th>
            </tr>

            </thead>

            <tbody>

            <%
            if(list != null){

            for(Notice n : list){
            %>

            <tr>

                <td><%=n.getNoticeId()%></td>

                <td>
                    <strong><%=n.getTitle()%></strong>
                </td>

                <td>
                    <%=n.getNoticeText()%>
                </td>

                <td>
                    <%=n.getNoticeDate()%>
                </td>

                <td>
                    <span class="notice-badge">
                        Official Notice
                    </span>
                </td>

                <td>

                    <a class="edit-btn"
                       href="EditNoticeServlet?id=<%=n.getNoticeId()%>">

                        <i class="fas fa-pen"></i>
                        Edit

                    </a>

                    <a class="delete-btn"
                       href="DeleteNoticeServlet?id=<%=n.getNoticeId()%>"
                       onclick="return confirm('Delete Notice?')">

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