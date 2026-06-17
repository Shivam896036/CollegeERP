<%@page import="com.erp.model.Assignment"%>

<%
Assignment a =
(Assignment)request.getAttribute("assignment");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Assignment</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#11998e,#38ef7d);
    font-family:'Segoe UI',sans-serif;
}

.assignment-card{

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
}

.form-control{
    border-radius:12px;
    padding:12px;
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

</style>

</head>

<body>

<div class="assignment-card">

    <div class="icon">
        <i class="fas fa-tasks"></i>
    </div>

    <h2>Edit Assignment</h2>

    <div class="subtitle">
        Update Assignment Details
    </div>

    <form action="UpdateAssignmentServlet" method="post">

        <input type="hidden"
               name="id"
               value="<%=a.getAssignmentId()%>">

        <div class="mb-3">
            <label class="form-label">
                Assignment Title
            </label>

            <input type="text"
                   name="title"
                   class="form-control"
                   value="<%=a.getTitle()%>"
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
                required><%=a.getDescription()%></textarea>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Due Date
            </label>

            <input type="date"
                   name="dueDate"
                   class="form-control"
                   value="<%=a.getDueDate()%>"
                   required>
        </div>

        <button type="submit"
                class="btn btn-light btn-update">

            <i class="fas fa-pen-to-square"></i>
            Update Assignment

        </button>

    </form>

</div>

</body>
</html>