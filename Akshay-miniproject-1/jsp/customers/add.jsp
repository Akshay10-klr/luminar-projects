<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Customer - Flower Mart</title>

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
                <h3>Add Customer</h3>
            </div>
        </div>

        <div class="app-content">
            <div class="container-fluid">

                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">Customer Details</h3>
                    </div>

                    <div class="card-body">

                        <form action="${pageContext.request.contextPath}/customers/save"
                              method="post">

                           <div class="mb-3">
    <label class="form-label">Customer Name</label>
    <input type="text" name="custName"
           class="form-control" required>
</div>

<div class="mb-3">
    <label class="form-label">Phone</label>
    <input type="tel" name="phoneNo"
           class="form-control" required>
</div>

<div class="mb-3">
    <label class="form-label">Email</label>
    <input type="email" name="email"
           class="form-control">
</div>

<div class="mb-3">
    <label class="form-label">Address</label>
    <textarea name="address"
              class="form-control" rows="3"></textarea>
</div>

                            <button type="submit" class="btn btn-primary">
                                Save Customer
                            </button>

                            <a href="${pageContext.request.contextPath}/customers"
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
