<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Library Management</title>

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

.library-card{

    width:600px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(15px);

    border-radius:25px;

    padding:40px;

    color:white;

    box-shadow:0 10px 35px rgba(0,0,0,0.4);
}

.library-card h2{
    text-align:center;
    margin-bottom:30px;
    font-weight:bold;
}

.icon{
    text-align:center;
    font-size:55px;
    margin-bottom:10px;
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

    box-shadow:0 5px 15px rgba(255,255,255,0.4);
}

</style>

</head>

<body>

<div class="library-card">

    <div class="icon">
        <i class="fas fa-book-open"></i>
    </div>

    <h2>Library Management</h2>

    <form action="AddBookServlet" method="post">

        <div class="mb-3">
            <label class="form-label">
                Book Name
            </label>

            <input type="text"
                   name="bookName"
                   class="form-control"
                   placeholder="Enter Book Name"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">
                Author Name
            </label>

            <input type="text"
                   name="authorName"
                   class="form-control"
                   placeholder="Enter Author Name"
                   required>
        </div>

        <div class="mb-4">
            <label class="form-label">
                Quantity
            </label>

            <input type="number"
                   name="quantity"
                   class="form-control"
                   placeholder="Enter Quantity"
                   required>
        </div>

        <button type="submit"
                class="btn btn-light btn-save">

            <i class="fas fa-save"></i>
            Save Book

        </button>

    </form>

</div>

</body>
</html>