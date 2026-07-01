<!doctype html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Perishable Shop Admin</title>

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
    font-size:30px;
    font-weight:bold;
}

.hero{
    background:
    linear-gradient(135deg,#232f3e,#131921);

    color:white;

    padding:50px;

    border-radius:20px;

    margin:30px;
}

.card{
    border:none;
    border-radius:20px;

    transition:.3s;

    box-shadow:
    0 5px 15px rgba(0,0,0,.15);
}

.card:hover{
    transform:translateY(-8px);
}

.manage-btn{
    background:#ff9900;
    border:none;
}

.manage-btn:hover{
    background:#e68a00;
}

.footer{
    margin-top:50px;
    text-align:center;
    color:#777;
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
                   href="/admin/">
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

<div class="hero">

    <h1>
        Welcome Back Admin 
    </h1>

    <p>
        Manage Products, Categories
        and Customers from one place.
    </p>

</div>

<div class="container">

    <div class="row">

        <!-- Categories -->

        <div class="col-md-4 mb-4">

            <div class="card">

                <div class="card-body text-center">

                    <h1></h1>

                    <h4>Categories</h4>

                    <p>
                        Add, update and delete categories.
                    </p>

                    <a href="/admin/categories"
                       class="btn manage-btn text-white">

                        Manage

                    </a>

                </div>

            </div>

        </div>

        <!-- Products -->

        <div class="col-md-4 mb-4">

            <div class="card">

                <div class="card-body text-center">

                    <h1></h1>

                    <h4>Products</h4>

                    <p>
                        Manage all shop products.
                    </p>

                    <a href="/admin/products"
                       class="btn manage-btn text-white">

                        Manage

                    </a>

                </div>

            </div>

        </div>

        <!-- Customers -->

        <div class="col-md-4 mb-4">

            <div class="card">

                <div class="card-body text-center">

                    <h1></h1>

                    <h4>Customers</h4>

                    <p>
                        View registered customers.
                    </p>

                    <a href="/admin/customers"
                       class="btn manage-btn text-white">

                        Manage

                    </a>

                </div>

            </div>

        </div>

    </div>

</div>

<div class="footer">

    © 2026 Perishable Shop Admin Panel

</div>

<script src="https://code.jquery.com/jquery-3.4.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/js/bootstrap.min.js"></script>

</body>
</html>