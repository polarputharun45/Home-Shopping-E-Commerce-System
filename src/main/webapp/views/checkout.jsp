<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <style>

        body{
            background: linear-gradient(135deg,#141e30,#243b55);
            min-height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            font-family:'Segoe UI',sans-serif;
        }

        .checkout-card{
            width:600px;
            background:white;
            padding:30px;
            border-radius:20px;
            box-shadow:0 10px 25px rgba(0,0,0,0.25);
        }

        h2{
            text-align:center;
            margin-bottom:25px;
            color:#1e293b;
        }

        .btn-pay{
            width:100%;
            padding:15px;
            font-size:20px;
            font-weight:bold;
        }

    </style>
</head>

<body>

<div class="checkout-card">

    <h2>💳 Checkout</h2>

    <form action="/processPayment" method="post">

        <div class="form-group">
            <label><b>Select Payment Method</b></label>

            <div class="form-check">
                <input class="form-check-input"
                       type="radio"
                       name="paymentMethod"
                       value="UPI" required>
                <label class="form-check-label">
                    UPI
                </label>
            </div>

            <div class="form-check">
                <input class="form-check-input"
                       type="radio"
                       name="paymentMethod"
                       value="Credit Card">
                <label class="form-check-label">
                    Credit Card
                </label>
            </div>

            <div class="form-check">
                <input class="form-check-input"
                       type="radio"
                       name="paymentMethod"
                       value="Debit Card">
                <label class="form-check-label">
                    Debit Card
                </label>
            </div>

            <div class="form-check">
                <input class="form-check-input"
                       type="radio"
                       name="paymentMethod"
                       value="Cash On Delivery">
                <label class="form-check-label">
                    Cash On Delivery
                </label>
            </div>

        </div>
        <h3 style="color:green;text-align:center;">
    Total Payable : ₹ ${totalAmount}
</h3>

<br>

        <button type="submit"
                class="btn btn-success btn-pay">
            Pay Now
        </button>

    </form>

</div>

</body>
</html>