<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Issue Library Book</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#4b6cb7,#182848);
    font-family:'Segoe UI',sans-serif;
    padding:30px;
}

.issue-card{

    width:750px;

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
    color:#f1f1f1;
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

.btn-issue{

    width:100%;

    padding:14px;

    border:none;

    border-radius:12px;

    font-size:18px;

    font-weight:bold;

    transition:.3s;
}

.btn-issue:hover{

    transform:translateY(-3px);

    box-shadow:0 5px 15px rgba(255,255,255,.4);
}

</style>

</head>

<body>

<div class="issue-card">

    <div class="icon">
        <i class="fas fa-book-open"></i>
    </div>

    <h2>Library Book Issue</h2>

    <div class="subtitle">
        Issue Books to Students
    </div>

    <div class="info-box">
        Enter Student ID and Book ID to issue a library book
    </div>

    <form action="IssueBookServlet" method="post">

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
                Book ID
            </label>

            <input type="number"
                   name="bookId"
                   class="form-control"
                   placeholder="Enter Book ID"
                   required>

        </div>

        <div class="mb-4">

            <label class="form-label">
                Issue Date
            </label>

            <input type="date"
                   name="issueDate"
                   class="form-control"
                   required>

        </div>

        <button type="submit"
                class="btn btn-light btn-issue">

            <i class="fas fa-book-reader"></i>
            Issue Book

        </button>

    </form>

</div>

</body>
</html>