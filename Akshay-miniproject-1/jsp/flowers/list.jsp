
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Flower Mart - Flowers</title>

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
                <h3>Flower Management</h3>
                <p>Manage your available flowers</p>
            </div>
        </div>

        <div class="app-content">
            <div class="container-fluid">

                <div class="card">

                    <div class="card-header">
                        <h3 class="card-title">Available Flowers</h3>

                        <div class="card-tools">
                            <a href="${pageContext.request.contextPath}/flowers/add"
                               class="btn btn-primary btn-sm">
                                Add Flower
                            </a>
                        </div>
                    </div>

                    <div class="card-body">

                        <table class="table table-bordered table-hover">

                           <thead>
    <tr>
        <th>ID</th>
        <th>Flower Name</th>
        <th>Price per kg</th>
        <th>Actions</th>
    </tr>
</thead>
                           <tbody>

    <c:forEach var="row" items="${flowerRows}">

        <tr>

            <td>${row.flower.flowerId}</td>

            <td>${row.flower.flowerName}</td>

            <td>
                <c:choose>
                    <c:when test="${not empty row.flowerRate}">
                        ₹${row.flowerRate}
                    </c:when>
                    <c:otherwise>
                        Not set
                    </c:otherwise>
                </c:choose>
            </td>

            <td>

                <a href="${pageContext.request.contextPath}/flowers/update/${row.flower.flowerId}"
                   class="btn btn-warning btn-sm">
                    Edit
                </a>

                <a href="${pageContext.request.contextPath}/flowers/delete/${row.flower.flowerId}"
                   class="btn btn-danger btn-sm"
                   onclick="return confirm('Are you sure you want to delete this flower?')">
                    Delete
                </a>

            </td>

        </tr>

    </c:forEach>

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
