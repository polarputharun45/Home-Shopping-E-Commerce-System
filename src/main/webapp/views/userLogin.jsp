<!doctype html>
<html lang="en" xmlns:th="http://www.thymeleaf.org">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/css/bootstrap.min.css"
          integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous">
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.7.0/css/all.css"
          integrity="sha384-lZN37f5QGtY3VHgisS14W3ExzMWZxybE1SJSEsQp9S+oqd12jhcu+A56Ebc1zFSJ" crossorigin="anonymous">
    <title>User Login</title>
    <style>
        body{
    margin:0;
    padding:0;
    height:100vh;

    display:flex;
    justify-content:center;
    align-items:center;

    background:
    linear-gradient(
    135deg,
    #0f172a,
    #1e293b,
    #334155);

    font-family:'Segoe UI',sans-serif;
}

.login-container{
    width:520px;
}

.jumbotron{
    background:white;
    margin:0;
}

.shop-title{

    text-align:center;

    color:#f59e0b;

    font-size:38px;

    font-weight:bold;

    margin-bottom:10px;
}

.shop-sub{

    text-align:center;

    color:#64748b;

    margin-bottom:25px;
}

.input-group-text{

    background:#f59e0b;

    color:white;

    border:none;
}

.form-control{
    height:60px;
    font-size:18px;
}

.login-btn{
    height:60px;
    font-size:20px;
    font-weight:bold;
}

.login-btn:hover{

    background:#e68a00;
}
    </style>
</head>
<body>

<div class="login-container p-4">
    <div class="jumbotron border p-4">
        <h1 class="shop-title">
HOME SHOPPING
</h1>

<p class="shop-sub">
Fresh Groceries Delivered Fast
</p>

<h3 class="text-center mb-4">
User Login
</h3>
        <form action="/userloginvalidate" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <div class="form-group">
                <label for="username">Username</label>
                <div class="input-group">
                    <div class="input-group-prepend">
                        <span class="input-group-text"><i class="fas fa-user"></i></span>
                    </div>
                    <input type="text" name="username" id="username" placeholder="Username*" required class="form-control form-control-lg">
                </div>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <div class="input-group">
                    <div class="input-group-prepend">
                        <span class="input-group-text"><i class="fas fa-lock"></i></span>
                    </div>
                    <input type="password" class="form-control form-control-lg" placeholder="Password*" required name="password" id="password">
                </div>
            </div>
            <span>Don't have an account? <a class="linkControl" href="/register">Register here</a></span> <br><br>
            <input type="submit"
       value="Login"
       class="btn login-btn btn-block">
            <h3 class="text-center text-danger mt-3">${msg}</h3>
        </form>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.4.1.slim.min.js" integrity="sha384-J6qa4849blE2+poT4WnyKhv5vZF5SrPo0iEjwBvKU7imGFAV0wwj1yYfoRSJoZ+n" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js" integrity="sha384-Q6E9RHvbIyZFJoft+2mJbHaEWldlvI9IOYy5n3zV9zzTtmI3UksdQRVvoxMfooAo" crossorigin="anonymous"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/js/bootstrap.min.js" integrity="sha384-wfSDF2E50Y2D1uUdj0O3uMBJnjuUD4Ih7YwaYd1iqfktj0Uod8GCExl3Og8ifwB6" crossorigin="anonymous"></script>
</body>
</html>
