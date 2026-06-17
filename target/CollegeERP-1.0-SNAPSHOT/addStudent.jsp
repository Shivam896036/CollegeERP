<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Registration</title>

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
}

.student-card{

    width:750px;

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
    color:#f5f5f5;
}

.form-control{
    border-radius:12px;
    padding:12px;
}

.photo-preview{
    width:120px;
    height:120px;
    border-radius:50%;
    border:3px solid white;
    object-fit:cover;
    display:block;
    margin:10px auto;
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

<script>

function previewImage(event){

    const image =
        document.getElementById("preview");

    image.src =
        URL.createObjectURL(event.target.files[0]);
}

</script>

</head>

<body>

<div class="student-card">

    <div class="icon">
        <i class="fas fa-user-graduate"></i>
    </div>

    <h2>Student Registration</h2>

    <div class="subtitle">
        College ERP Student Management System
    </div>

    <form action="AddStudentServlet"
          method="post"
          enctype="multipart/form-data">

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Student Name
                </label>

                <input type="text"
                       name="name"
                       class="form-control"
                       placeholder="Enter Student Name"
                       required>

            </div>

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Email Address
                </label>

                <input type="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter Email"
                       required>

            </div>

        </div>

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Mobile Number
                </label>

                <input type="text"
                       name="mobile"
                       class="form-control"
                       placeholder="Enter Mobile Number"
                       required>

            </div>

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Course
                </label>

                <input type="text"
                       name="course"
                       class="form-control"
                       placeholder="Enter Course Name"
                       required>

            </div>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Student Photo
            </label>

            <input type="file"
                   name="photo"
                   class="form-control"
                   accept="image/*"
                   onchange="previewImage(event)"
                   required>

        </div>

        <img id="preview"
             src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
             class="photo-preview">

        <br>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-user-plus"></i>
            Register Student

        </button>

    </form>

</div>

</body>
</html>