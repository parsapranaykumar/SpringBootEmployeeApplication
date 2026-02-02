<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dept</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">
</head>
<body>
	<nav class="navbar navbar-dark py-3"
		style="background: linear-gradient(90deg, #6f42c1, #0d6efd);">
		<div class="container-fluid flex-column text-center">
			<!-- Title -->
			<span class="navbar-brand h1 fw-bold mb-3"> EMPLOYEE
				APPLICATION MANAGEMENT </span> 
				<a href="${pageContext.request.contextPath}/departments/newdept"
				class="btn btn-warning fw-semibold px-4"> Add Department </a>
		</div>
	</nav>

	<table class="table table-hover">
		<thead>
			<tr>
			    <th scope="col">Dept Id</th>
				<th scope="col">Department</th>
				<th scope="col">Location</th>
				<th scope="col">Actions</th>
				
			</tr>
		</thead>
		<tbody>
			<c:forEach var="d" items="${departments}">

				<tr>
					<td>${d.deptId}</td>
					<td>${d.deptName}</td>
					<td>${d.location}</td>
					<td><a
						href="${pageContext.request.contextPath}/departments/edit/${d.deptId}"
						class="btn btn-sm btn-primary me-2"> Update </a> <a
						href="${pageContext.request.contextPath}/departments/delete/${d.deptId}"
						class="btn btn-sm btn-danger"
						onclick="return confirm('Are you sure you want to delete this Department?');">
							Delete </a></td>

				</tr>
			</c:forEach>
		</tbody>
	</table>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous"></script>
</body>
</html>