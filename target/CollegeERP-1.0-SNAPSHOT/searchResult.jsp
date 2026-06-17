<%@page import="com.erp.model.Student"%>

<%
Student s = (Student)request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Search Result</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#11998e,#38ef7d);
    font-family:'Segoe UI',sans-serif;
    padding:30px;
}

.result-card{

    width:850px;

    background:rgba(255,255,255,0.15);

    backdrop-filter:blur(18px);

    border-radius:30px;

    padding:40px;

    color:white;

    box-shadow:0 15px 40px rgba(0,0,0,.35);
}

.icon{
    text-align:center;
    font-size:85px;
    margin-bottom:15px;
}

h2{
    text-align:center;
    font-weight:bold;
    margin-bottom:30px;
}

.info-box{
    background:rgba(255,255,255,0.15);
    border-radius:20px;
    padding:20px;
    text-align:center;
    margin-bottom:20px;
}

.student-photo{
    width:140px;
    height:140px;
    border-radius:50%;
    object-fit:cover;
    border:5px solid white;
    margin-bottom:20px;
}

.not-found{
    text-align:center;
    padding:40px;
}

</style>

</head>

<body>

<div class="result-card">

<%
if(s != null){
%>

    <div class="icon">
        <i class="fas fa-user-graduate"></i>
    </div>

    <h2>Student Details</h2>

    <div class="text-center">

        <%
        if(s.getPhoto()!=null && !s.getPhoto().isEmpty()){
        %>

        <img src="uploads/<%=s.getPhoto()%>"
             class="student-photo">

        <%
        }
        %>

    </div>

    <div class="row">

        <div class="col-md-6">
            <div class="info-box">
                <h5>Student ID</h5>
                <h3><%=s.getStudentId()%></h3>
            </div>
        </div>

        <div class="col-md-6">
            <div class="info-box">
                <h5>Name</h5>
                <h3><%=s.getName()%></h3>
            </div>
        </div>

        <div class="col-md-6">
            <div class="info-box">
                <h5>Email</h5>
                <h6><%=s.getEmail()%></h6>
            </div>
        </div>

        <div class="col-md-6">
            <div class="info-box">
                <h5>Mobile</h5>
                <h3><%=s.getMobile()%></h3>
            </div>
        </div>

        <div class="col-md-12">
            <div class="info-box">
                <h5>Course</h5>
                <h3><%=s.getCourse()%></h3>
            </div>
        </div>

    </div>

<%
}else{
%>

    <div class="not-found">

        <i class="fas fa-user-slash fa-5x"></i>

        <h2 class="mt-4">
            Student Not Found
        </h2>

        <p>
            No student record exists for the entered ID.
        </p>

    </div>

<%
}
%>

<div class="text-center mt-4">

    <a href="searchStudent.jsp"
       class="btn btn-light btn-lg">

       <i class="fas fa-magnifying-glass"></i>
       Search Again

    </a>

</div>

</div>

</body>
</html>