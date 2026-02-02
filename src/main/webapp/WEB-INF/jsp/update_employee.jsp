<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
      rel="stylesheet">
</head>

<body class="bg-light">

<!-- Page Container -->
<div class="container d-flex justify-content-center align-items-center min-vh-100">

  <!-- Card -->
  <div class="card shadow-lg p-4" style="width: 100%; max-width: 450px;">
    
    <!-- Heading -->
    <h3 class="text-center mb-4 text-primary">
     Update Employee Details
    </h3>

   <form action="${pageContext.request.contextPath}/employees/${employee.id}" method="post">

  <div class="mb-3">
    <label class="form-label">First Name</label>
    <input type="text" name="firstName" class="form-control" required
    value="${employee.firstName}">
  </div>

  <div class="mb-3">
    <label class="form-label">Last Name</label>
    <input type="text" name="lastName" class="form-control" required
    value="${employee.lastName}">
  </div>

  <div class="mb-3">
    <label class="form-label">Email Address</label>
    <input type="email" name="email" class="form-control" required
    value="${employee.email}">
  </div>
  
  <div class="mb-3">
    <label class="form-label">Department</label>
    <select name="deptId" class="form-select" required>
      <option value="">-- Select Department --</option>

      <c:forEach var="d" items="${departments}">
        <option value="${d.deptId}"
          <c:if test="${employee.dept.deptId == d.deptId}">selected</c:if>>
          ${d.deptName} - ${d.location}
        </option>
      </c:forEach>
    </select>
  </div>

  <div class="d-grid">
    <button type="submit" class="btn btn-primary">
      Update
    </button>
  </div>

</form>


  </div>
</div>

</body>
</html>
