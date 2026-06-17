<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Result Generator</title>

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

.result-card{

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
    font-size:85px;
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

.form-control{
    border-radius:12px;
    padding:14px;
}

.btn-result{

    width:100%;

    padding:14px;

    border:none;

    border-radius:12px;

    font-size:18px;

    font-weight:bold;

    transition:.3s;
}

.btn-result:hover{

    transform:translateY(-3px);

    box-shadow:0 5px 15px rgba(255,255,255,.4);
}

</style>

</head>

<body>

<div class="result-card">

    <div class="icon">
        <i class="fas fa-graduation-cap"></i>
    </div>

    <h2>Student Result Generator</h2>

    <div class="subtitle">
        Generate Student Academic Result
    </div>

    <div class="info-box">
        Enter Student ID to generate complete result report
    </div>

    <form action="ResultServlet" method="get">

        <div class="mb-4">

            <label class="form-label">
                Student ID
            </label>

            <input type="number"
                   name="studentId"
                   class="form-control"
                   placeholder="Enter Student ID"
                   required>

        </div>

        <button type="submit"
                class="btn btn-light btn-result">

            <i class="fas fa-chart-line"></i>
            Generate Result

        </button>

    </form>

</div>

</body>
</html>