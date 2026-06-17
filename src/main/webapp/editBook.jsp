<%@page import="com.erp.model.Book"%>

<%
Book b = (Book)request.getAttribute("book");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Library Book</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#1e3c72,#2a5298);
    font-family:'Segoe UI',sans-serif;
}

.book-card{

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
    color:#f1f1f1;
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

.info-box{
    background:rgba(255,255,255,0.15);
    padding:12px;
    border-radius:12px;
    text-align:center;
    margin-bottom:20px;
}

</style>

</head>

<body>

<div class="book-card">

    <div class="icon">
        <i class="fas fa-book-open-reader"></i>
    </div>

    <h2>Edit Library Book</h2>

    <div class="subtitle">
        Update Library Inventory Information
    </div>

    <div class="info-box">
        Modify book details and available quantity
    </div>

    <form action="UpdateBookServlet" method="post">

        <input type="hidden"
               name="id"
               value="<%=b.getBookId()%>">

        <div class="mb-3">

            <label class="form-label">
                Book Name
            </label>

            <input type="text"
                   name="bookName"
                   class="form-control"
                   value="<%=b.getBookName()%>"
                   required>

        </div>

        <div class="mb-3">

            <label class="form-label">
                Author Name
            </label>

            <input type="text"
                   name="authorName"
                   class="form-control"
                   value="<%=b.getAuthorName()%>"
                   required>

        </div>

        <div class="mb-4">

            <label class="form-label">
                Quantity
            </label>

            <input type="number"
                   name="quantity"
                   class="form-control"
                   value="<%=b.getQuantity()%>"
                   required>

        </div>

        <button type="submit"
                class="btn btn-light btn-update">

            <i class="fas fa-pen-to-square"></i>
            Update Book

        </button>

    </form>

</div>

</body>
</html>