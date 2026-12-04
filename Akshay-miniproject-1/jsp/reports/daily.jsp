
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Flower Mart - Daily Sales Report</title>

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

                <div class="d-flex justify-content-between align-items-center mb-3">

                    <h3>Daily Sales Report</h3>

                    <button onclick="window.print()" class="btn btn-primary">
                        Print Report
                    </button>

                </div>

                <p>
                    Selected Date:
                    <strong>${selectedDate}</strong>
                </p>

                <div class="card">

                    <div class="card-body">

                        <table class="table table-bordered table-striped">

                            <thead>
                                <tr>
                                    <th>Bill No</th>
                                    <th>Customer</th>
                                    <th>Bill Date</th>
                                    <th>Total Amount</th>
                                    <th>Action</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:set var="grandTotal" value="0" />

                                <c:forEach var="bill" items="${bills}">

                                    <tr>
                                        <td>${bill.billNo}</td>

                                        <td>${bill.customer.custName}</td>

                                        <td>${bill.billDate}</td>

                                        <td>₹ ${bill.totalAmount}</td>

                                        <td>
                                            <a href="${pageContext.request.contextPath}/sales/view/${bill.billNo}"
                                               class="btn btn-sm btn-info">
                                                View
                                            </a>
                                        </td>
                                    </tr>

                                    <c:set var="grandTotal"
                                           value="${grandTotal + bill.totalAmount}" />

                                </c:forEach>

                                <c:if test="${empty bills}">

                                    <tr>
                                        <td colspan="5" class="text-center">
                                            No sales found for this date.
                                        </td>
                                    </tr>

                                </c:if>

                            </tbody>

                            <tfoot>
                                <tr>
                                    <th colspan="3" class="text-end">
                                        Total Sales
                                    </th>

                                    <th colspan="2">
                                        ₹ ${grandTotal}
                                    </th>
                                </tr>
                            </tfoot>

                        </table>

                    </div>

                </div>

                <a href="${pageContext.request.contextPath}/reports"
                   class="btn btn-secondary mt-3">
                    Back to Reports
                </a>

            </div>

        </div>

    </main>

    <%@ include file="../common/footer.jsp" %>

</div>

<script src="${pageContext.request.contextPath}/adminlte/js/adminlte.js"></script>

</body>
</html>
