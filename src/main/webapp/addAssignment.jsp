<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Assignment</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    background: linear-gradient(135deg,#667eea,#764ba2);
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family:'Segoe UI',sans-serif;
}

.card-box{
    width:550px;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(15px);
    border-radius:25px;
    padding:35px;
    box-shadow:0 10px 30px rgba(0,0,0,0.3);
    color:white;
}

.card-box h2{
    text-align:center;
    margin-bottom:25px;
    font-weight:bold;
}

.form-control{
    border-radius:12px;
    padding:12px;
}

.btn-save{
    width:100%;
    padding:12px;
    border:none;
    border-radius:12px;
    font-size:18px;
    font-weight:bold;
    transition:.3s;
}

.btn-save:hover{
    transform:scale(1.03);
}

</style>

</head>
<body>

<div class="card-box">

    <h2>
        <i class="fas fa-tasks"></i>
        Add Assignment
    </h2>

    <form action="AddAssignmentServlet" method="post">

        <div class="mb-3">
            <label class="form-label">
                Assignment Title
            </label>

            <input type="text"
                   name="title"
                   class="form-control"
                   placeholder="Enter Assignment Title"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Description
            </label>

            <textarea
                name="description"
                class="form-control"
                rows="4"
                placeholder="Enter Assignment Description"
                required></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Due Date
            </label>

            <input type="date"
                   name="dueDate"
                   class="form-control"
                   required>
        </div>

        <button type="submit"
                class="btn btn-light btn-save">
            <i class="fas fa-save"></i>
            Save Assignment
        </button>

    </form>

</div>

</body>
</html>