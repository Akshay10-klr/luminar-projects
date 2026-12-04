
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Flower</title>

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/adminlte/css/adminlte.css">
</head>

<body class="layout-fixed sidebar-expand-lg bg-body-tertiary">

<div class="app-wrapper">

    <%@ include file="../common/header.jsp" %>
    <%@ include file="../common/sidebar.jsp" %>

    <main class="app-main">

        <div class="app-content">
            <div class="container-fluid">

                <div class="row">
                    <div class="col-md-6">

                        <div class="card card-warning">

                            <div class="card-header">
                                <h3 class="card-title">Edit Flower</h3>
                            </div>

                            <form action="${pageContext.request.contextPath}/flowers/update"
                                  method="post">

                                <div class="card-body">

                                    <input type="hidden"
                                           name="flowerId"
                                           value="${flower.flowerId}">

                                    <div class="mb-3">
                                        <label class="form-label">Flower Name</label>
                                        <input type="text"
                                               name="flowerName"
                                               class="form-control"
                                               value="${flower.flowerName}"
                                               required>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">Price per kg (₹)</label>
                                        <input type="number"
                                               name="flowerRate"
                                               class="form-control"
                                               value="${flowerRate}"
                                               min="0.01"
                                               step="0.01"
                                               required>
                                    </div>

                                </div>

                                <div class="card-footer">
                                    <button type="submit" class="btn btn-warning">
                                        Update Flower
                                    </button>

                                    <a href="${pageContext.request.contextPath}/flowers"
                                       class="btn btn-secondary">
                                        Cancel
                                    </a>
                                </div>

                            </form>

                        </div>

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
