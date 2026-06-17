<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Notice Board Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#ff6a00,#ee0979);
    font-family:'Segoe UI',sans-serif;
}

.notice-card{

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

    padding:12px;

    border-radius:10px;

    text-align:center;

    margin-bottom:20px;
}

</style>

</head>

<body>

<div class="notice-card">

    <div class="icon">
        <i class="fas fa-bullhorn"></i>
    </div>

    <h2>Notice Board Management</h2>

    <div class="info-box">
        Publish important announcements and notices for students & faculty
    </div>

    <form action="AddNoticeServlet" method="post">

        <div class="mb-3">
            <label class="form-label">
                Notice Title
            </label>

            <input type="text"
                   name="title"
                   class="form-control"
                   placeholder="Enter Notice Title"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Notice Description
            </label>

            <textarea
                name="noticeText"
                class="form-control"
                rows="5"
                placeholder="Write Notice Details Here..."
                required></textarea>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Notice Date
            </label>

            <input type="date"
                   name="noticeDate"
                   class="form-control"
                   required>
        </div>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-paper-plane"></i>
            Publish Notice

        </button>

    </form>

</div>

</body>
</html>