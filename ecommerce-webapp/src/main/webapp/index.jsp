<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>E-Commerce Admin</title>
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
  <div class="row">
    <div class="col-md-4">
      <div class="card shadow-sm">
        <div class="card-body">
          <h5 class="card-title">Manage Customers</h5>
          <p class="card-text">Create and view customers.</p>
          <a href="customers" class="btn btn-primary">Go</a>
        </div>
      </div>
    </div>
    <div class="col-md-4">
      <div class="card shadow-sm">
        <div class="card-body">
          <h5 class="card-title">Manage Products</h5>
          <p class="card-text">Create and view products.</p>
          <a href="products" class="btn btn-primary">Go</a>
        </div>
      </div>
    </div>
    <div class="col-md-4">
      <div class="card shadow-sm">
        <div class="card-body">
          <h5 class="card-title">Manage Orders</h5>
          <p class="card-text">Place and view orders.</p>
          <a href="orders" class="btn btn-primary">Go</a>
        </div>
      </div>
    </div>
  </div>
</div>
</body>
</html>
