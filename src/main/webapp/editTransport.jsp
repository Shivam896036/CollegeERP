<%@page import="com.erp.model.Transport"%>

<%
Transport t = (Transport)request.getAttribute("transport");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Transport Record</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#00c6ff,#0072ff);
    font-family:'Segoe UI',sans-serif;
    padding:30px;
}

.transport-card{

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
    font-size:80px;
    margin-bottom:10px;
}

h2{
    text-align:center;
    font-weight:bold;
    margin-bottom:10px;
}

.subtitle{
    text-align:center;
    margin-bottom:25px;
    color:#f5f5f5;
}

.info-box{
    background:rgba(255,255,255,0.15);
    padding:12px;
    border-radius:12px;
    text-align:center;
    margin-bottom:25px;
}

.form-control{
    border-radius:12px;
    padding:12px;
}

.btn-update{

    width:100%;

    padding:14px;

    border:none;

    border-radius:12px;

    font-size:18px;

    font-weight:bold;

    transition:.3s;
}

.btn-update:hover{

    transform:translateY(-3px);

    box-shadow:0 5px 15px rgba(255,255,255,.4);
}

</style>

</head>

<body>

<div class="transport-card">

    <div class="icon">
        <i class="fas fa-bus"></i>
    </div>

    <h2>Transport Management</h2>

    <div class="subtitle">
        Update Student Transportation Information
    </div>

    <div class="info-box">
        Modify bus allocation, route details and driver information
    </div>

    <form action="UpdateTransportServlet" method="post">

        <input type="hidden"
               name="id"
               value="<%=t.getTransportId()%>">

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Bus Number
                </label>

                <input type="text"
                       name="busNo"
                       class="form-control"
                       value="<%=t.getBusNo()%>"
                       required>

            </div>

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Route Name
                </label>

                <input type="text"
                       name="routeName"
                       class="form-control"
                       value="<%=t.getRouteName()%>"
                       required>

            </div>

        </div>

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Driver Name
                </label>

                <input type="text"
                       name="driverName"
                       class="form-control"
                       value="<%=t.getDriverName()%>"
                       required>

            </div>

            <div class="col-md-6 mb-4">

                <label class="form-label">
                    Student Name
                </label>

                <input type="text"
                       name="studentName"
                       class="form-control"
                       value="<%=t.getStudentName()%>"
                       required>

            </div>

        </div>

        <button type="submit"
                class="btn btn-light btn-update">

            <i class="fas fa-route"></i>
            Update Transport Record

        </button>

    </form>

</div>

</body>
</html>