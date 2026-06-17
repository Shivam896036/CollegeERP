<%@page import="com.erp.model.Placement"%>

<%
Placement p =
(Placement)request.getAttribute("placement");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Placement Record</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#0F2027,#203A43,#2C5364);
    font-family:'Segoe UI',sans-serif;
}

.placement-card{

    width:850px;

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
    color:#f0f0f0;
}

.info-box{
    background:rgba(255,255,255,0.15);
    padding:12px;
    border-radius:12px;
    text-align:center;
    margin-bottom:25px;
}

.form-control,
.form-select{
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

</style>

</head>

<body>

<div class="placement-card">

    <div class="icon">
        <i class="fas fa-briefcase"></i>
    </div>

    <h2>Placement Management</h2>

    <div class="subtitle">
        Update Student Placement Details
    </div>

    <div class="info-box">
        Modify company, package and placement status information
    </div>

    <form action="UpdatePlacementServlet" method="post">

        <input type="hidden"
               name="id"
               value="<%=p.getPlacementId()%>">

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Student ID
                </label>

                <input type="number"
                       name="studentId"
                       class="form-control"
                       value="<%=p.getStudentId()%>"
                       required>

            </div>

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Company Name
                </label>

                <input type="text"
                       name="companyName"
                       class="form-control"
                       value="<%=p.getCompanyName()%>"
                       required>

            </div>

        </div>

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Package (LPA)
                </label>

                <input type="number"
                       step="0.01"
                       name="packageAmount"
                       class="form-control"
                       value="<%=p.getPackageAmount()%>"
                       required>

            </div>

            <div class="col-md-6 mb-4">

                <label class="form-label">
                    Placement Status
                </label>

                <select name="status" class="form-select">

                    <option value="Selected"
                    <%= "Selected".equals(p.getStatus()) ? "selected" : "" %>>
                    Selected
                    </option>

                    <option value="Pending"
                    <%= "Pending".equals(p.getStatus()) ? "selected" : "" %>>
                    Pending
                    </option>

                    <option value="Rejected"
                    <%= "Rejected".equals(p.getStatus()) ? "selected" : "" %>>
                    Rejected
                    </option>

                </select>

            </div>

        </div>

        <button type="submit"
                class="btn btn-light btn-update">

            <i class="fas fa-user-tie"></i>
            Update Placement Record

        </button>

    </form>

</div>

</body>
</html>