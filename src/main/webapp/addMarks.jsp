<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Marks Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#4e54c8,#8f94fb);
    font-family:'Segoe UI',sans-serif;
}

.marks-card{

    width:700px;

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
    font-size:65px;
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

    box-shadow:0 5px 15px rgba(255,255,255,.4);
}

.info-box{
    background:rgba(255,255,255,0.15);
    padding:10px;
    border-radius:10px;
    text-align:center;
    margin-bottom:20px;
}

</style>

</head>

<body>

<div class="marks-card">

    <div class="icon">
        <i class="fas fa-graduation-cap"></i>
    </div>

    <h2>Marks Entry System</h2>

    <div class="info-box">
        Enter student examination marks details
    </div>

    <form action="AddMarksServlet" method="post">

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
                Subject ID
            </label>

            <input type="number"
                   name="subjectId"
                   class="form-control"
                   placeholder="Enter Subject ID"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Exam ID
            </label>

            <input type="number"
                   name="examId"
                   class="form-control"
                   placeholder="Enter Exam ID"
                   required>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Marks Obtained
            </label>

            <input type="number"
                   name="marksObtained"
                   class="form-control"
                   placeholder="Enter Marks"
                   min="0"
                   max="100"
                   required>
        </div>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-save"></i>
            Save Marks

        </button>

    </form>

</div>

</body>
</html>