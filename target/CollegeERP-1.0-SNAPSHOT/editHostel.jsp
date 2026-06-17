<%@page import="com.erp.model.Hostel"%>

<%
Hostel h = (Hostel)request.getAttribute("hostel");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Hostel Record</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#ff9966,#ff5e62);
    font-family:'Segoe UI',sans-serif;
}

.hostel-card{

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
    color:#f5f5f5;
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

<div class="hostel-card">

    <div class="icon">
        <i class="fas fa-building"></i>
    </div>

    <h2>Hostel Management</h2>

    <div class="subtitle">
        Update Hostel Student Information
    </div>

    <div class="info-box">
        Edit hostel details, room allocation and fee status
    </div>

    <form action="UpdateHostelServlet" method="post">

        <input type="hidden"
               name="id"
               value="<%=h.getHostelId()%>">

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Student Name
                </label>

                <input type="text"
                       name="studentName"
                       class="form-control"
                       value="<%=h.getStudentName()%>"
                       required>

            </div>

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Hostel Name
                </label>

                <input type="text"
                       name="hostelName"
                       class="form-control"
                       value="<%=h.getHostelName()%>"
                       required>

            </div>

        </div>

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Room Number
                </label>

                <input type="text"
                       name="roomNo"
                       class="form-control"
                       value="<%=h.getRoomNo()%>"
                       required>

            </div>

            <div class="col-md-6 mb-4">

                <label class="form-label">
                    Fee Status
                </label>

                <select name="feeStatus"
                        class="form-select">

                    <option value="Paid"
                    <%= "Paid".equals(h.getFeeStatus()) ? "selected" : "" %>>
                    Paid
                    </option>

                    <option value="Pending"
                    <%= "Pending".equals(h.getFeeStatus()) ? "selected" : "" %>>
                    Pending
                    </option>

                </select>

            </div>

        </div>

        <button type="submit"
                class="btn btn-light btn-update">

            <i class="fas fa-pen-to-square"></i>
            Update Hostel Record

        </button>

    </form>

</div>

</body>
</html>