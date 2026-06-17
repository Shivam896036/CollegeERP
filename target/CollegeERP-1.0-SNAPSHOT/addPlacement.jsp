<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Placement Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
    font-family:'Segoe UI',sans-serif;
}

.placement-card{

    width:700px;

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
    font-size:65px;
    margin-bottom:10px;
}

h2{
    text-align:center;
    margin-bottom:30px;
    font-weight:bold;
}

.form-control,
.form-select{
    border-radius:12px;
    padding:12px;
}

.info-box{

    background:rgba(255,255,255,0.15);

    padding:12px;

    border-radius:12px;

    text-align:center;

    margin-bottom:20px;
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

<div class="placement-card">

    <div class="icon">
        <i class="fas fa-briefcase"></i>
    </div>

    <h2>Placement Management</h2>

    <div class="info-box">
        Manage campus placement records and student selections
    </div>

    <form action="AddPlacementServlet" method="post">

        <div class="mb-3">
            <label class="form-label">
                Student ID
            </label>

            <input type="number"
                   name="studentId"
                   class="form-control"
                   placeholder="Enter Student ID"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Company Name
            </label>

            <input type="text"
                   name="companyName"
                   class="form-control"
                   placeholder="Enter Company Name"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Package (LPA)
            </label>

            <input type="number"
                   step="0.01"
                   name="packageAmount"
                   class="form-control"
                   placeholder="Enter Package Amount"
                   required>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Placement Status
            </label>

            <select name="status" class="form-select">

                <option value="Selected">
                    ? Selected
                </option>

                <option value="Pending">
                    ? Pending
                </option>

                <option value="Rejected">
                    ? Rejected
                </option>

            </select>
        </div>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-save"></i>
            Save Placement Record

        </button>

    </form>

</div>

</body>
</html>