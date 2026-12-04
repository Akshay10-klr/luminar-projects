<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customers - Flower Mart</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/adminlte/css/adminlte.css">
</head>

<body class="layout-fixed sidebar-expand-lg bg-body-tertiary">

	<div class="app-wrapper">

		<%@ include file="../common/header.jsp"%>
		<%@ include file="../common/sidebar.jsp"%>

		<main class="app-main">

			<div class="app-content-header">
				<div class="container-fluid">
					<div class="row">
						<div class="col-sm-6">
							<h3>Customer Management</h3>
						</div>

						<div class="col-sm-6 text-end">
							<a href="${pageContext.request.contextPath}/customers/add"
								class="btn btn-primary"> Add Customer </a>
						</div>
					</div>
				</div>
			</div>

			<div class="app-content">
				<div class="container-fluid">

					<div class="card">
						<div class="card-header">
							<h3 class="card-title">Customer Details</h3>
						</div>

						<div class="card-body">

							<table class="table table-bordered table-striped">

								<thead>
									<tr>
										<th>Customer ID</th>
										<th>Name</th>
										<th>Phone</th>
										<th>Email</th>
										<th>Address</th>
										<th>Actions</th>
									</tr>
								</thead>

								<tbody>

									<c:forEach var="customer" items="${customers}">
										<tr>
											<td>${customer.custId}</td>
											<td>${customer.custName}</td>
											<td>${customer.phoneNo}</td>
											<td>${customer.email}</td>
											<td>${customer.address}</td>

											<td><a
												href="${pageContext.request.contextPath}/customers/update/${customer.custId}"
												class="btn btn-warning btn-sm"> Edit </a> <a
												href="${pageContext.request.contextPath}/customers/delete/${customer.custId}"
												class="btn btn-danger btn-sm"
												onclick="return confirm('Are you sure?')"> Delete </a></td>
										</tr>
									</c:forEach>

									<c:if test="${empty customers}">
										<tr>
											<td colspan="6" class="text-center">No customers found.
											</td>
										</tr>
									</c:if>

								</tbody>
							</table>

						</div>
					</div>

				</div>
			</div>

		</main>

		<%@ include file="../common/footer.jsp"%>

	</div>

	<script
		src="${pageContext.request.contextPath}/adminlte/js/adminlte.js"></script>

</body>
</html>
