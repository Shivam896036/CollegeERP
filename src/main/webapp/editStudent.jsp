<%@page import="com.erp.model.Student"%>

<%
Student s = (Student)request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student Profile</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    background:linear-gradient(135deg,#667eea,#764ba2);
    display:flex;
    justify-content:center;
    align-items:center;
    font-family:'Segoe UI',sans-serif;
    padding:30px;
}

.student-card{

    width:950px;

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

.profile-icon{

    text-align:center;

    font-size:80px;

    margin-bottom:15px;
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

.form-control{

    border-radius:12px;

    padding:12px;
}

.photo-box{

    text-align:center;

    margin-top:10px;
}

.student-photo{

    width:150px;

    height:150px;

    border-radius:50%;

    object-fit:cover;

    border:5px solid white;

    box-shadow:0 5px 20px rgba(0,0,0,.3);
}

.no-photo{

    padding:40px;

    background:rgba(255,255,255,0.15);

    border-radius:20px;
}

.btn-update{

    width:100%;

    padding:14px;

    border:none;

    border-radius:12px;

    font-size:18px;

    font-weight:bold;

    transition:.3s;
}

.btn-update:hover{

    transform:translateY(-3px);

    box-shadow:0 5px 15px rgba(255,255,255,.4);
}

.info-box{

    background:rgba(255,255,255,0.15);

    padding:12px;

    border-radius:12px;

    text-align:center;

    margin-bottom:25px;
}

</style>

</head>

<body>

<div class="student-card">

    <div class="profile-icon">
        <i class="fas fa-user-graduate"></i>
    </div>

    <h2>Student Profile Management</h2>

    <div class="subtitle">
        Update Student Information & Photo
    </div>

    <div class="info-box">
        Manage personal details, course information and profile picture
    </div>

    <form action="UpdateStudentServlet"
          method="post"
          enctype="multipart/form-data">

        <input type="hidden"
               name="id"
               value="<%=s.getStudentId()%>">

        <input type="hidden"
               name="oldPhoto"
               value="<%=s.getPhoto()%>">

        <div class="row">

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Student Name
                </label>

                <input type="text"
                       name="name"
                       class="form-control"
                       value="<%=s.getName()%>"
                       required>

            </div>

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Email Address
                </label>

                <input type="email"
                       name="email"
                       class="form-control"
                       value="<%=s.getEmail()%>"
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
                       value="<%=s.getMobile()%>"
                       required>

            </div>

            <div class="col-md-6 mb-3">

                <label class="form-label">
                    Course
                </label>

                <input type="text"
                       name="course"
                       class="form-control"
                       value="<%=s.getCourse()%>"
                       required>

            </div>

        </div>

        <hr class="border-light">

        <div class="photo-box">

            <h5>Current Profile Photo</h5>

            <br>

            <%
            if(s.getPhoto()!=null && !s.getPhoto().isEmpty()){
            %>

            <img src="uploads/<%=s.getPhoto()%>"
                 class="student-photo">

            <%
            }else{
            %>

            <div class="no-photo">
                <i class="fas fa-user-circle fa-5x"></i>
                <br><br>
                No Photo Available
            </div>

            <%
            }
            %>

        </div>

        <br>

        <div class="mb-4">

            <label class="form-label">
                Upload New Photo
            </label>

            <input type="file"
                   name="photo"
                   class="form-control">

        </div>

        <button type="submit"
                class="btn btn-light btn-update">

            <i class="fas fa-user-pen"></i>
            Update Student Profile

        </button>

    </form>

</div>

</body>
</html>