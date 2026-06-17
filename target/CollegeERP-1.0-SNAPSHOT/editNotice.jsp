<%@page import="com.erp.model.Notice"%>

<%
Notice n =
(Notice)request.getAttribute("notice");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Notice</title>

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

.notice-card{

    width:800px;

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
    font-size:75px;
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
    padding:12px;
}

.btn-update{

    width:100%;

    padding:14px;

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

<div class="notice-card">

    <div class="icon">
        <i class="fas fa-bullhorn"></i>
    </div>

    <h2>Notice Management</h2>

    <div class="subtitle">
        Update College Notice Information
    </div>

    <div class="info-box">
        Modify notice title, content and publication date
    </div>

    <form action="UpdateNoticeServlet" method="post">

        <input type="hidden"
               name="id"
               value="<%=n.getNoticeId()%>">

        <div class="mb-3">

            <label class="form-label">
                Notice Title
            </label>

            <input type="text"
                   name="title"
                   class="form-control"
                   value="<%=n.getTitle()%>"
                   required>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Notice Content
            </label>

            <textarea
                name="noticeText"
                class="form-control"
                rows="5"
                required><%=n.getNoticeText()%></textarea>

        </div>

        <div class="mb-4">

            <label class="form-label">
                Notice Date
            </label>

            <input type="date"
                   name="noticeDate"
                   class="form-control"
                   value="<%=n.getNoticeDate()%>"
                   required>

        </div>

        <button type="submit"
                class="btn btn-light btn-update">

            <i class="fas fa-pen-to-square"></i>
            Update Notice

        </button>

    </form>

</div>

</body>
</html>