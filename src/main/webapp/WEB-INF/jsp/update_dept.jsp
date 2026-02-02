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


<div class="container d-flex justify-content-center align-items-center min-vh-100">
  <div class="card shadow-lg p-4" style="width: 100%; max-width: 450px;">

    <h3 class="text-center mb-4 text-primary">Update Department</h3>

    <form action="${pageContext.request.contextPath}/departments/${department.deptId}" method="post">

      <div class="mb-3">
        <label class="form-label">Department Name</label>
        <input type="text" name="deptName" class="form-control" required value="${department.deptName}">
      </div>

      <div class="mb-3">
        <label class="form-label">Location</label>
        <input type="text" name="location" class="form-control" required value="${department.location}">
      </div>

      <div class="d-grid">
        <button type="submit" class="btn btn-primary">Update</button>
      </div>

    </form>

  </div>
</div>

</body>
</html>