<%@page import="com.erp.model.Faculty"%>

<%
Faculty f = (Faculty)request.getAttribute("faculty");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Faculty</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#141E30,#243B55);
    font-family:'Segoe UI',sans-serif;
}

.faculty-card{

    width:800px;

    background:rgba(255,255,255,0.15);

    backdrop-filter:blur(15px);

    border-radius:25px;

    padding:40px;

    color:white;

    box-shadow:0 10px 35px rgba(0,0,0,0.35);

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
    font-size:75px;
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
    color:#e5e5e5;
}

.form-control{
    border-radius:12px;
    padding:12px;
}

.btn-update{

    width:100%;

    padding:14px;

    border-radius:12px;

    font-size:18px;

    font-weight:bold;

    transition:.3s;
}

.btn-update:hover{

    transform:translateY(-3px);

    box-shadow:0 5px 15px rgba(255,255,255,.4);
}

.info-box{
    background:rgba(255,255,255,0.15);
    padding:12px;
    border-radius:12px;
    text-align:center;
    margin-bottom:20px;
}

</style>

</head>

<body>

<div class="faculty-card">

    <div class="icon">
        <i class="fas fa-chalkboard-teacher"></i>
    </div>

    <h2>Faculty Management</h2>

    <div class="subtitle">
        Update Faculty Information
    </div>

    <div class="info-box">
        Modify faculty details and department information
    </div>

    <form action="UpdateFacultyServlet" method="post">

        <input type="hidden"
               name="id"
               value="<%=f.getFacultyId()%>">

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Faculty Name
                </label>

                <input type="text"
                       name="name"
                       class="form-control"
                       value="<%=f.getName()%>"
                       required>

            </div>

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Email Address
                </label>

                <input type="email"
                       name="email"
                       class="form-control"
                       value="<%=f.getEmail()%>"
                       required>

            </div>

        </div>

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Mobile Number
                </label>

                <input type="text"
                       name="mobile"
                       class="form-control"
                       value="<%=f.getMobile()%>"
                       required>

            </div>

            <div class="col-md-6 mb-4">

                <label class="form-label">
                    Department
                </label>

                <input type="text"
                       name="department"
                       class="form-control"
                       value="<%=f.getDepartment()%>"
                       required>

            </div>

        </div>

        <button type="submit"
                class="btn btn-light btn-update">

            <i class="fas fa-user-pen"></i>
            Update Faculty

        </button>

    </form>

</div>

</body>
</html>