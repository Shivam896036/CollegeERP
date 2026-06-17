<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Subject Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#8E2DE2,#4A00E0);
    font-family:'Segoe UI',sans-serif;
}

.subject-card{

    width:600px;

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

.info-box{

    background:rgba(255,255,255,0.15);

    padding:12px;

    border-radius:10px;

    text-align:center;

    margin-bottom:20px;
}

</style>

</head>

<body>

<div class="subject-card">

    <div class="icon">
        <i class="fas fa-book-open"></i>
    </div>

    <h2>Subject Management</h2>

    <div class="subtitle">
        Add and Manage Academic Subjects
    </div>

    <div class="info-box">
        Enter subject details for the ERP academic system
    </div>

    <form action="AddSubjectServlet" method="post">

        <div class="mb-4">

            <label class="form-label">
                Subject Name
            </label>

            <input type="text"
                   name="subjectName"
                   class="form-control"
                   placeholder="Enter Subject Name"
                   required>

        </div>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-save"></i>
            Save Subject

        </button>

    </form>

</div>

</body>
</html>