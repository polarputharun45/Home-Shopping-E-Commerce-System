<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Manage Orders</title>

<link rel="stylesheet"
href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

</head>

<body style="background:#f4f6f9;">

<nav class="navbar navbar-dark"
style="background:#131921;">

<a class="navbar-brand"
href="/admin/Dashboard">

 Admin Dashboard

</a>

<a href="/logout"
class="btn btn-danger">

Logout

</a>

</nav>

<div class="container mt-5">

<h2 class="mb-4">

Manage Orders

</h2>

<table class="table table-bordered table-hover bg-white">

<thead class="thead-dark">

<tr>

<th>Order ID</th>

<th>Customer</th>

<th>Total Amount</th>

<th>Status</th>

<th>Update</th>

</tr>

</thead>

<tbody>

<c:forEach items="${orders}" var="order">

<tr>

<td>${order.orderId}</td>

<td>${order.customer.username}</td>

<td>₹${order.totalAmount}</td>

<td>

<span class="badge badge-info">

${order.status}

</span>

</td>

<td>

<form action="/admin/order/update"
method="post">

<input type="hidden"
name="orderId"
value="${order.orderId}">

<select
name="status"
class="form-control">

<option>Pending</option>

<option>Packed</option>

<option>Shipped</option>

<option>Delivered</option>

</select>

<br>

<input
type="submit"
value="Update"

class="btn btn-success btn-block">

</form>

</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>

</body>
</html>