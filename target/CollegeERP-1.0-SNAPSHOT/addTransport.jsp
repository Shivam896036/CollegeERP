<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport Management</title>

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
}

.transport-card{

    width:750px;

    background:rgba(255,255,255,0.15);

    backdrop-filter:blur(15px);

    border-radius:25px;

    padding:40px;

    color:white;

    box-shadow:0 10px 35px rgba(0,0,0,0.35);

    animation:slideUp .8s ease;
}

@keyframes slideUp{
    from{
        opacity:0;
        transform:translateY(25px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

.icon{
    text-align:center;
    font-size:70px;
    margin-bottom:10px;
}

h2{
    text-align:center;
    margin-bottom:10px;
    font-weight:bold;
}

.subtitle{
    text-align:center;
    margin-bottom:25px;
    color:#f1f1f1;
}

.info-box{
    background:rgba(255,255,255,0.15);
    padding:12px;
    border-radius:12px;
    text-align:center;
    margin-bottom:20px;
}

.form-control{
    border-radius:12px;
    padding:12px;
}

.btn-save{

    width:100%;

    padding:14px;

    border:none;

    border-radius:12px;

    font-size:18px;

    font-weight:bold;

    transition:.3s;
}

.btn-save:hover{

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
        Manage Student Transportation Records
    </div>

    <div class="info-box">
        Add Bus, Route, Driver and Student Allocation Details
    </div>

    <form action="AddTransportServlet" method="post">

        <div class="mb-3">
            <label class="form-label">
                Bus Number
            </label>

            <input type="text"
                   name="busNo"
                   class="form-control"
                   placeholder="Enter Bus Number"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Route Name
            </label>

            <input type="text"
                   name="routeName"
                   class="form-control"
                   placeholder="Enter Route Name"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Driver Name
            </label>

            <input type="text"
                   name="driverName"
                   class="form-control"
                   placeholder="Enter Driver Name"
                   required>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Student Name
            </label>

            <input type="text"
                   name="studentName"
                   class="form-control"
                   placeholder="Enter Student Name"
                   required>
        </div>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-save"></i>
            Save Transport Record

        </button>

    </form>

</div>

</body>
</html>