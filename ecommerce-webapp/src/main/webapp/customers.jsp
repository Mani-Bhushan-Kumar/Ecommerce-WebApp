<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <title>Customers</title>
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
  <h2>Customers</h2>
  <form method="post" action="customers" class="row g-3 mb-4">
    <div class="col-md-4"><input class="form-control" type="text" name="name" placeholder="Name" required></div>
    <div class="col-md-4"><input class="form-control" type="email" name="email" placeholder="Email" required></div>
    <div class="col-md-4"><button class="btn btn-success" type="submit">Add Customer</button></div>
  </form>

  <table class="table table-striped table-bordered">
    <thead class="table-dark"><tr><th>ID</th><th>Name</th><th>Email</th></tr></thead>
    <tbody>
      <c:forEach var="cst" items="${customers}">
        <tr>
          <td>${cst.id}</td>
          <td>${cst.name}</td>
          <td>${cst.email}</td>
        </tr>
      </c:forEach>
    </tbody>
  </table>
</div>
</body>
</html>
