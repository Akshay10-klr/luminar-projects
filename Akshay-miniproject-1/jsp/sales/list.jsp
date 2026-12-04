<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sales Bills - Flower Mart</title>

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
                        <h3>Sales Bills</h3>
                    </div>
                    <div class="col-sm-6 text-end">
                        <a href="${pageContext.request.contextPath}/sales/add"
                           class="btn btn-primary">
                            Create New Bill
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <div class="app-content">
            <div class="container-fluid">

                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">All Bills</h3>
                    </div>

                    <div class="card-body table-responsive">

                        <table class="table table-bordered table-striped">

                            <thead>
                                <tr>
                                    <th>Bill No</th>
                                    <th>Date</th>
                                    <th>Customer</th>
                                    <th>Total Amount</th>
                                    <th>Action</th>
                                </tr>
                            </thead>

                            <tbody>
                                <c:forEach var="bill" items="${bills}">
                                    <tr>
                                        <td>${bill.billNo}</td>
                                        <td>${bill.billDate}</td>
                                        <td>${bill.customer.custName}</td>
                                        <td>₹ ${bill.totalAmount}</td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/sales/view/${bill.billNo}"
                                               class="btn btn-sm btn-info">
                                                View
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty bills}">
                                    <tr>
                                        <td colspan="5" class="text-center">
                                            No bills available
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
