<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>Order Success</title>

<style>

body{
    background:#0f172a;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
    font-family:Segoe UI;
}

.card{
    background:white;
    padding:50px;
    border-radius:20px;
    text-align:center;
    width:500px;
}

.success{
    font-size:70px;
}

h1{
    color:#16a34a;
}

.btn{
    display:inline-block;
    margin-top:20px;
    background:#2563eb;
    color:white;
    padding:12px 25px;
    text-decoration:none;
    border-radius:10px;
}

</style>

</head>

<body>

<div class="card">

    <div class="success">✅</div>

    <h1>Payment Successful</h1>

    <p>Your order has been placed successfully.</p>

    <a href="/" class="btn">
        Continue Shopping
    </a>

</div>

</body>
</html>