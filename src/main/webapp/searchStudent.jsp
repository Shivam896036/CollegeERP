<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Student</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#4facfe,#00f2fe);
    font-family:'Segoe UI',sans-serif;
    padding:30px;
}

.search-card{

    width:700px;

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
    font-size:90px;
    margin-bottom:15px;
}

h2{
    text-align:center;
    font-weight:bold;
    margin-bottom:10px;
}

.subtitle{
    text-align:center;
    color:#f5f5f5;
    margin-bottom:25px;
}

.info-box{
    background:rgba(255,255,255,0.15);
    border-radius:15px;
    padding:15px;
    text-align:center;
    margin-bottom:25px;
}

.form-control{
    border-radius:12px;
    padding:14px;
    font-size:16px;
}

.btn-search{

    width:100%;

    padding:14px;

    border:none;

    border-radius:12px;

    font-size:18px;

    font-weight:bold;

    transition:.3s;
}

.btn-search:hover{

    transform:translateY(-3px);

    box-shadow:0 5px 15px rgba(255,255,255,.4);
}

</style>

</head>

<body>

<div class="search-card">

    <div class="icon">
        <i class="fas fa-user-graduate"></i>
    </div>

    <h2>Student Search Portal</h2>

    <div class="subtitle">
        Search Student Details Instantly
    </div>

    <div class="info-box">
        Enter Student ID to view complete profile information
    </div>

    <form action="SearchStudentServlet" method="get">

        <div class="mb-4">

            <label class="form-label">
                Student ID
            </label>

            <input type="number"
                   name="id"
                   class="form-control"
                   placeholder="Enter Student ID"
                   required>

        </div>

        <button type="submit"
                class="btn btn-light btn-search">

            <i class="fas fa-magnifying-glass"></i>
            Search Student

        </button>

    </form>

</div>

</body>
</html>