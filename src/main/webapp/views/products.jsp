<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!doctype html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Products Management</title>

<link rel="stylesheet"
href="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/css/bootstrap.min.css">

<style>

body{
    background:#f4f6f9;
    font-family:'Segoe UI',sans-serif;
}

.navbar{
    background:#131921 !important;
}

.brand{
    color:#ff9900 !important;
    font-size:28px;
    font-weight:bold;
}

.page-header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin:25px 0;
}

.add-btn{
    background:#28a745;
    border:none;
}

.add-btn:hover{
    background:#218838;
}

.table-container{
    background:white;
    border-radius:15px;
    padding:20px;
    box-shadow:0 5px 20px rgba(0,0,0,.1);
}

.table thead{
    background:#232f3e;
    color:white;
}

.product-img{
    width:80px;
    height:80px;
    object-fit:cover;
    border-radius:10px;
}

.btn-warning{
    color:white;
}

.search-box{
    margin-bottom:15px;
}

</style>

</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark">


<div class="container">

    <a class="navbar-brand brand"
       href="/admin/Dashboard">

        Perishable Admin

    </a>

    <ul class="navbar-nav ml-auto">

        <li class="nav-item">
            <a class="nav-link"
               href="/admin/Dashboard">
                Dashboard
            </a>
        </li>

        <li class="nav-item">
            <a class="nav-link"
               href="/admin/logout">
                Logout
            </a>
        </li>

    </ul>

</div>


</nav>

<div class="container">


<div class="page-header">

    <h2> Product Management</h2>

    <a href="/admin/products/add"
       class="btn add-btn text-white">

        + Add Product

    </a>

</div>

<input type="text"
       id="searchInput"
       class="form-control search-box"
       placeholder="Search Product...">

<div class="table-container">

    <table class="table table-bordered table-hover">

        <thead>

        <tr>

            <th>ID</th>
            <th>Name</th>
            <th>Category</th>
            <th>Image</th>
            <th>Qty</th>
            <th>Price</th>
            <th>Weight</th>
            <th>Description</th>
            <th>Delete</th>
            <th>Update</th>

        </tr>

        </thead>

        <tbody>

        <c:forEach var="product" items="${products}">

            <tr>

                <td>${product.id}</td>

                <td>${product.name}</td>

                <td>${product.category.name}</td>

                <td>
                    <img src="${product.image}"
                         class="product-img">
                </td>

                <td>${product.quantity}</td>

                <td>₹ ${product.price}</td>

                <td>${product.weight}</td>

                <td>${product.description}</td>

                <td>

                    <form action="products/delete"
                          method="post">

                        <input type="hidden"
                               name="${_csrf.parameterName}"
                               value="${_csrf.token}"/>

                        <input type="hidden"
                               name="id"
                               value="${product.id}">

                        <input type="submit"
                               value="Delete"
                               class="btn btn-danger btn-sm">

                    </form>

                </td>

                <td>

                    <form action="products/update/${product.id}"
                          method="get">

                        <input type="submit"
                               value="Update"
                               class="btn btn-warning btn-sm">

                    </form>

                </td>

            </tr>

        </c:forEach>

        </tbody>

    </table>

</div>


</div>

<script>

document.getElementById("searchInput")
.addEventListener("keyup", function() {

    let value =
    this.value.toLowerCase();

    let rows =
    document.querySelectorAll("tbody tr");

    rows.forEach(row => {

        row.style.display =
        row.innerText
           .toLowerCase()
           .includes(value)
           ? ""
           : "none";

    });

});

</script>

<script src="https://code.jquery.com/jquery-3.4.1.slim.min.js"></script>

<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js"></script>

<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/js/bootstrap.min.js"></script>

</body>
</html>
