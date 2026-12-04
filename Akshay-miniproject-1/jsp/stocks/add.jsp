```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Stock - Flower Mart</title>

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
                <h3>Add Stock</h3>
            </div>
        </div>

        <div class="app-content">
            <div class="container-fluid">

                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">Stock Details</h3>
                    </div>

                    <div class="card-body">

                        <form action="${pageContext.request.contextPath}/stocks/save"
                              method="post">

                            <div class="mb-3">
                                <label class="form-label">Select Flower</label>

                                <select name="flowerId" class="form-select" required>
                                    <option value="">-- Select Flower --</option>

                                    <c:forEach var="flower" items="${flowers}">
                                        <option value="${flower.flowerId}">
                                            ${flower.flowerName}
                                        </option>
                                    </c:forEach>

                                </select>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Available Quantity (grams)</label>

                                <input type="number"
                                       name="quantityAvailable"
                                       class="form-control"
                                       step="0.01"
                                       min="0.01"
                                       required>
                            </div>

                            <button type="submit" class="btn btn-primary">
                                Save Stock
                            </button>

                            <a href="${pageContext.request.contextPath}/stocks"
                               class="btn btn-secondary">
                                Cancel
                            </a>

                        </form>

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
```