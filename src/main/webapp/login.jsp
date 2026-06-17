<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>College ERP Login</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(-45deg,#1e3c72,#2a5298,#6a11cb,#2575fc);
    background-size:400% 400%;
    animation:bgAnimation 10s ease infinite;
}

@keyframes bgAnimation{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

.login-container{

    width:420px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(15px);

    border-radius:25px;

    padding:40px;

    text-align:center;

    box-shadow:0 10px 35px rgba(0,0,0,0.35);

    color:white;

    animation:floatCard 3s ease-in-out infinite;
}

@keyframes floatCard{
    0%{transform:translateY(0);}
    50%{transform:translateY(-8px);}
    100%{transform:translateY(0);}
}

.logo{
    font-size:65px;
    margin-bottom:10px;
}

h1{
    font-size:32px;
    margin-bottom:5px;
}

.subtitle{
    color:#e0e0e0;
    margin-bottom:30px;
}

.input-box{

    width:100%;

    padding:15px;

    margin:10px 0;

    border:none;

    border-radius:12px;

    font-size:16px;

    outline:none;
}

.login-btn{

    width:100%;

    padding:15px;

    border:none;

    border-radius:12px;

    background:white;

    color:#2575fc;

    font-size:18px;

    font-weight:bold;

    cursor:pointer;

    margin-top:15px;

    transition:.3s;
}

.login-btn:hover{

    transform:scale(1.05);

    box-shadow:0 0 20px rgba(255,255,255,.7);
}

.footer{
    margin-top:20px;
    font-size:13px;
    color:#f1f1f1;
}

</style>

</head>

<body>

<div class="login-container">

    <div class="logo">🎓</div>

    <h1>College ERP</h1>

    <div class="subtitle">
        Student Management System
    </div>

    <form action="LoginServlet" method="post">

        <input
            type="text"
            name="username"
            class="input-box"
            placeholder="👤 Enter Username"
            required>

        <input
            type="password"
            name="password"
            class="input-box"
            placeholder="🔒 Enter Password"
            required>

        <button type="submit" class="login-btn">
            Login
        </button>

    </form>

    <div class="footer">
        Developed by Shivam Yadav 🚀
    </div>

</div>

</body>
</html>