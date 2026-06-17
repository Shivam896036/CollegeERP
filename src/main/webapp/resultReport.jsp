<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Result Report</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#1d2671,#c33764);
    font-family:'Segoe UI',sans-serif;
}

.result-card{

    width:850px;

    background:rgba(255,255,255,0.15);

    backdrop-filter:blur(18px);

    border-radius:30px;

    padding:40px;

    color:white;

    box-shadow:0 15px 40px rgba(0,0,0,.35);

    animation:fadeIn .8s ease;
}

@keyframes fadeIn{
    from{
        opacity:0;
        transform:translateY(20px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

.icon{
    text-align:center;
    font-size:90px;
    margin-bottom:10px;
}

h2{
    text-align:center;
    font-weight:bold;
    margin-bottom:30px;
}

.stat-box{

    background:rgba(255,255,255,0.15);

    border-radius:20px;

    padding:20px;

    text-align:center;

    margin-bottom:20px;
}

.stat-box h5{
    margin-bottom:10px;
}

.stat-box h3{
    font-weight:bold;
}

.status-pass{
    background:#198754;
    padding:10px 20px;
    border-radius:30px;
    display:inline-block;
}

.status-fail{
    background:#dc3545;
    padding:10px 20px;
    border-radius:30px;
    display:inline-block;
}

</style>

</head>

<body>

<div class="result-card">

    <div class="icon">
        <i class="fas fa-award"></i>
    </div>

    <h2>Student Result Report</h2>

    <div class="row">

        <div class="col-md-4">
            <div class="stat-box">
                <h5>Student ID</h5>
                <h3><%=request.getAttribute("studentId")%></h3>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-box">
                <h5>Total Marks</h5>
                <h3><%=request.getAttribute("totalMarks")%></h3>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-box">
                <h5>Percentage</h5>
                <h3><%=request.getAttribute("percentage")%>%</h3>
            </div>
        </div>

    </div>

    <div class="text-center mt-4">

        <%
        String status = String.valueOf(request.getAttribute("status"));

        if("PASS".equalsIgnoreCase(status)){
        %>

        <h3 class="status-pass">
            <i class="fas fa-check-circle"></i>
            PASS
        </h3>

        <%
        }else{
        %>

        <h3 class="status-fail">
            <i class="fas fa-times-circle"></i>
            FAIL
        </h3>

        <%
        }
        %>

    </div>

    <div class="text-center mt-4">

        <a href="dashboard.jsp"
           class="btn btn-light btn-lg">

            <i class="fas fa-house"></i>
            Back To Dashboard

        </a>

    </div>

</div>

</body>
</html>