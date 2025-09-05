<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <title>Orders</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
  <div class="container-fluid">
    <a class="navbar-brand" href="index.jsp">E-Commerce</a>
    <ul class="navbar-nav me-auto">
      <li class="nav-item"><a class="nav-link" href="customers">Customers</a></li>
      <li class="nav-item"><a class="nav-link" href="products">Products</a></li>
      <li class="nav-item"><a class="nav-link" href="orders">Orders</a></li>
    </ul>
  </div>
</nav>

<div class="container">
  <h2>Orders</h2>
  <form method="post" action="orders" class="row g-3 mb-4">
    <div class="col-md-5">
      <select name="customerId" class="form-select">
        <c:forEach var="cst" items="${customers}">
          <option value="${cst.id}">${cst.name}</option>
        </c:forEach>
      </select>
    </div>
    <div class="col-md-5">
      <select name="productId" class="form-select">
        <c:forEach var="p" items="${products}">
          <option value="${p.id}">${p.name}</option>
        </c:forEach>
      </select>
    </div>
    <div class="col-md-2">
      <button class="btn btn-success" type="submit">Place Order</button>
    </div>
  </form>

  <table class="table table-striped table-bordered">
    <thead class="table-dark"><tr><th>ID</th><th>Customer</th><th>Product</th><th>Order Date</th></tr></thead>
    <tbody>
      <c:forEach var="o" items="${orders}">
        <tr>
          <td>${o.id}</td>
          <td>${o.customer.name}</td>
          <td>${o.product.name}</td>
          <td>${o.orderDate}</td>
        </tr>
      </c:forEach>
    </tbody>
  </table>
</div>
</body>
</html>
