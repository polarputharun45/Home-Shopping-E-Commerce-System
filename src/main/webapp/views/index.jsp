
<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%@page import="java.text.*"%>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>HOME SHOPPING</title>

<link rel="stylesheet"
href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.0/css/bootstrap.min.css">

<style>

body{
    background:#eaeded;
    font-family:'Segoe UI',sans-serif;
}

/* NAVBAR */

.navbar-custom{
    background:#131921;
}

.brand-name{
    color:#ff9900 !important;
    font-size:30px;
    font-weight:bold;
}

.search-box{
    width:700px;
    height:45px;
    border-radius:8px;
}

/* HERO */

.hero{
    background:linear-gradient(135deg,#232f3e,#131921);
    color:white;
    padding:70px 20px;
    margin-bottom:40px;
    border-radius:15px;
}

.hero h1{
    font-size:55px;
    font-weight:700;
    color:white;
}

.hero p{
    color:#d1d5db;
    font-size:20px;
}

/* PRODUCT CARD */

.card{
    border:none;
    border-radius:20px;
    overflow:hidden;
    transition:.3s;
    box-shadow:0 10px 25px rgba(0,0,0,.12);
}



.card:hover{
    transform:translateY(-8px);
    box-shadow:0 10px 25px rgba(0,0,0,.15);
}

.card-img-top{
    height:220px;
    object-fit:contain;
    padding:15px;
    background:white;
}

.card-body{
    min-height:260px;
}

.card-title{
    font-weight:bold;
}

.price{
    color:#198754;
    font-size:22px;
    font-weight:bold;
}

.btn-cart{
    background:#ff9900;
    border:none;
    color:white;
}

.btn-cart:hover{
    background:#e68a00;
    color:white;
}

.footer{
    margin-top:40px;
    background:#131921;
    color:white;
    text-align:center;
    padding:20px;
}

</style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">

    <a class="navbar-brand brand-name" href="/">
    🛒 HOME SHOP
</a>

    <form class="form-inline mx-auto">
       <input
id="searchInput"
class="form-control search-box"
type="search"
placeholder="🔍 Search Fruits, Dairy, Vegetables...">
    </form>

    <ul class="navbar-nav">

        <li class="nav-item">
            <a class="nav-link text-white" href="cart">
                🛒 Cart
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link text-white" href="profileDisplay">
                 Profile
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link text-white" href="logout">
                Logout
            </a>
        </li>

    </ul>

</nav>

<!-- HERO -->

<div class="hero">

    <h1>HOME SHOPPING</h1>

    <p>
        Fresh Fruits, Dairy & Daily Essentials Delivered Fast 
    </p>

</div>

<!-- PRODUCTS -->

<div class="container">

    <div class="row">

        <c:forEach var="product" items="${products}">

            <div class="col-lg-3 col-md-4 col-sm-6 mb-4 product-card">

                <div class="card h-100">

                    <img class="card-img-top"
                         src="${product.image}"
                         alt="${product.name}">

                    <div class="card-body">

                        <h4 class="card-title">
                            ${product.name}
                        </h4>

                        <p>
                            <b>Category:</b>
                            ${product.category.name}
                        </p>

                        <div class="price">
    ₹${product.price}
</div>

                        <p>
                            ${product.description}
                        </p>

                        <a href="addToCart?id=${product.id}"
                           class="btn btn-cart btn-block">

                            Add To Cart

                        </a>

                    </div>

                </div>

            </div>

        </c:forEach>

    </div>

</div>

<!-- FOOTER -->

<div class="footer">
    © 2026 Home Shopping | Fresh Groceries Online
</div>

<script>

document.getElementById("searchInput")
.addEventListener("keyup", function(){

    let value =
    this.value.toLowerCase();

    let cards =
    document.querySelectorAll(".product-card");

    cards.forEach(card => {

        let text =
        card.innerText.toLowerCase();

        card.style.display =
        text.includes(value)
        ? "block"
        : "none";

    });

});

</script>

</body>
</html>

