<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Stock Management - Flower Mart</title>

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/adminlte/css/adminlte.css">
</head>

<body class="layout-fixed sidebar-expand-lg bg-body-tertiary">

<div class="app-wrapper">

    <%@ include file="../common/header.jsp" %>
    <%@ include file="../common/sidebar.jsp" %>

    <main class="app-main">

        <div class="app-content-header">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-sm-6">
                        <h3 class="mb-0">Stock Management</h3>
                    </div>

                    <div class="col-sm-6 text-end">
                        <a href="${pageContext.request.contextPath}/stocks/add"
                           class="btn btn-primary">
                            Add Stock
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <div class="app-content">
            <div class="container-fluid">

                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">Available Stock</h3>
                    </div>

                    <div class="card-body">

                        <table class="table table-bordered table-striped">

                            <thead>
                                <tr>
                                    <th>Stock ID</th>
                                    <th>Flower Name</th>
                                    <th>Available Quantity</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="stock" items="${stocks}">
                                    <tr>
                                        <td>${stock.stockId}</td>

                                        <td>${stock.flower.flowerName}</td>

                                        <td>${stock.quantityAvailable} g</td>

                                        <td>
                                            <a href="${pageContext.request.contextPath}/stocks/update/${stock.stockId}"
                                               class="btn btn-warning btn-sm">
                                                Edit
                                            </a>

                                            <a href="${pageContext.request.contextPath}/stocks/delete/${stock.stockId}"
                                               class="btn btn-danger btn-sm"
                                               onclick="return confirm('Are you sure you want to delete this stock record?')">
                                                Delete
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty stocks}">
                                    <tr>
                                        <td colspan="4" class="text-center">
                                            No stock records found.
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

    <%@ include file="../common/footer.jsp" %>

</div>

<script src="${pageContext.request.contextPath}/adminlte/js/adminlte.js"></script>

</body>
</html>
