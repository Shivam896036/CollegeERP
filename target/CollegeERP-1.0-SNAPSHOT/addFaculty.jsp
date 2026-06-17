<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Faculty Management</title>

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

.faculty-card{

    width:650px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(15px);

    border-radius:25px;

    padding:40px;

    color:white;

    box-shadow:0 10px 35px rgba(0,0,0,0.4);

    animation:fadeIn 0.8s ease;
}

@keyframes fadeIn{
    from{
        opacity:0;
        transform:translateY(-20px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

.icon{
    text-align:center;
    font-size:60px;
    margin-bottom:10px;
}

h2{
    text-align:center;
    margin-bottom:30px;
    font-weight:bold;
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

    box-shadow:0 5px 15px rgba(255,255,255,0.4);
}

</style>

</head>

<body>

<div class="faculty-card">

    <div class="icon">
        <i class="fas fa-chalkboard-teacher"></i>
    </div>

    <h2>Faculty Management</h2>

    <form action="AddFacultyServlet" method="post">

        <div class="mb-3">
            <label class="form-label">
                Faculty Name
            </label>

            <input type="text"
                   name="name"
                   class="form-control"
                   placeholder="Enter Faculty Name"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Email Address
            </label>

            <input type="email"
                   name="email"
                   class="form-control"
                   placeholder="Enter Email Address"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Mobile Number
            </label>

            <input type="text"
                   name="mobile"
                   class="form-control"
                   placeholder="Enter Mobile Number"
                   required>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Department
            </label>

            <input type="text"
                   name="department"
                   class="form-control"
                   placeholder="Enter Department Name"
                   required>
        </div>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-user-plus"></i>
            Save Faculty

        </button>

    </form>

</div>

</body>
</html>