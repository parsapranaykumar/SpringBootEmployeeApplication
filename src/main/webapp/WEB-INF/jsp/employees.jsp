<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>APP</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
<nav class="navbar navbar-dark py-3"
     style="background: linear-gradient(90deg, #6f42c1, #0d6efd);">
  <div class="container-fluid text-center">

    <!-- Title -->
    <span class="navbar-brand h1 fw-bold mb-3 d-block w-100">
      EMPLOYEE APPLICATION MANAGEMENT
    </span>

    <!-- Buttons side by side -->
    <div class="d-flex justify-content-center gap-3">
      <a href="${pageContext.request.contextPath}/employees/new"
         class="btn btn-warning fw-semibold px-4">
        Add Employee
      </a>

      <a href="${pageContext.request.contextPath}/departments"
         class="btn btn-warning fw-semibold px-4">
        Department
      </a>
    </div>

  </div>
</nav>

<table class="table table-hover">
  <thead>
    <tr>
      <th scope="col">First Name</th>
      <th scope="col">Last Name</th>
      <th scope="col">Email</th>
      <th scope="col">Department</th>
      <th scope="col">Location</th>
      <th scope="col">Actions</th>
    </tr>
  </thead>
  <tbody>
     <c:forEach var="employee" items="${employees}">
       
       <tr>
       <td>${employee.firstName}</td>
       <td>${employee.lastName}</td>
       <td>${employee.email}</td>
       <td>${employee.dept.deptName}</td>
       <td>${employee.dept.location}</td>
       
       <td>
  <a href="${pageContext.request.contextPath}/employees/update/${employee.id}"
     class="btn btn-sm btn-primary me-2">
    Update
  </a>

  <a href="${pageContext.request.contextPath}/employee/delete/${employee.id}"
     class="btn btn-sm btn-danger"
     onclick="return confirm('Are you sure you want to delete this employee?');">
    Delete
  </a>
</td>

       </tr> 
    </c:forEach>
  </tbody>
</table>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>