<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Shopping Cart</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        body{
            background: linear-gradient(135deg,#141e30,#243b55);
            min-height:100vh;
            font-family:'Segoe UI',sans-serif;
            padding:40px;
        }

        .cart-title{
            text-align:center;
            color:white;
            font-size:55px;
            font-weight:bold;
            margin-bottom:40px;
        }

        .cart-item{
            background:white;
            border-radius:20px;
            padding:25px;
            margin-bottom:25px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            box-shadow:0 10px 25px rgba(0,0,0,0.25);
            transition:.3s;
        }

        .cart-item:hover{
            transform:translateY(-5px);
        }

        .left-section{
            display:flex;
            align-items:center;
            gap:30px;
        }

        .product-img{
            width:140px;
            height:140px;
            object-fit:contain;
            background:#f8f9fa;
            border-radius:15px;
            padding:10px;
        }

        .product-name{
            font-size:30px;
            font-weight:bold;
            color:#1e293b;
        }

        .product-desc{
            font-size:16px;
            color:#6b7280;
            margin-top:8px;
        }

        .price{
            font-size:30px;
            font-weight:bold;
            color:#16a34a;
            margin-bottom:15px;
        }

        .summary{
            background:white;
            border-radius:20px;
            padding:25px;
            margin-top:30px;
            box-shadow:0 10px 25px rgba(0,0,0,0.25);
            text-align:center;
        }

        .summary h2{
            color:#1e293b;
            margin-bottom:15px;
        }

        .checkout-btn{
            background:#ff9800;
            color:white;
            border:none;
            padding:15px 35px;
            border-radius:12px;
            font-size:20px;
            font-weight:bold;
            text-decoration:none;
        }

        .checkout-btn:hover{
            background:#e68900;
            color:white;
            text-decoration:none;
        }

        .home-btn{
            display:inline-block;
            margin-top:20px;
            background:#2563eb;
            color:white;
            padding:12px 25px;
            border-radius:10px;
            text-decoration:none;
        }

        .home-btn:hover{
            background:#1d4ed8;
            color:white;
            text-decoration:none;
        }

        .empty-cart{
            text-align:center;
            color:white;
            font-size:28px;
            margin-top:100px;
        }

    </style>

</head>

<body>

<h1 class="cart-title">🛒 My Shopping Cart</h1>

<c:choose>

    <c:when test="${not empty cartProducts}">

        <c:forEach items="${cartProducts}" var="cp">

            <div class="cart-item">

                <div class="left-section">

                    <img src="${cp.product.image}"
                         class="product-img"
                         alt="${cp.product.name}">

                    <div>

                        <div class="product-name">
                            ${cp.product.name}
                        </div>

                        <div class="product-desc">
                            ${cp.product.description}
                        </div>

                    </div>

                </div>

                <div>

                    <div class="price">
                        ₹ ${cp.product.price}
                    </div>

                    <a href="/removeFromCart?cartId=${cp.cart.id}&productId=${cp.product.id}"
                       class="btn btn-danger btn-lg">
                        🗑 Remove
                    </a>

                </div>

            </div>

        </c:forEach>

        <div class="summary">

            <h2>🛍 Cart Summary</h2>

            <p style="font-size:22px;font-weight:bold;">
                Total Items : ${cartProducts.size()}
            </p>
            <p style="font-size:28px;
          font-weight:bold;
          color:green;">
    Total Amount : ₹ ${totalAmount}
</p>

            <br>

            <a href="/checkout" class="checkout-btn">
                Proceed To Checkout
            </a>

            <br><br>

            <a href="/" class="home-btn">
                Continue Shopping
            </a>

        </div>

    </c:when>

    <c:otherwise>

        <div class="empty-cart">

            🛒 Your Cart Is Empty

            <br><br>

            <a href="/" class="home-btn">
                Start Shopping
            </a>

        </div>

    </c:otherwise>

</c:choose>

</body>
</html>