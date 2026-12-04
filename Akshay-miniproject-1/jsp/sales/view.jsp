<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sales Bill - Flower Mart</title>

<link rel="stylesheet"
 href="${pageContext.request.contextPath}/adminlte/css/adminlte.css">

<style>
@media print {
    .no-print {
        display: none !important;
    }
}
</style>

</head>

<body class="layout-fixed sidebar-expand-lg bg-body-tertiary">

<div class="app-wrapper">

    <%@ include file="../common/header.jsp" %>
    <%@ include file="../common/sidebar.jsp" %>

    <main class="app-main">

        <div class="app-content-header no-print">
            <div class="container-fluid">
                <h3>View Bill</h3>
            </div>
        </div>

        <div class="app-content">
            <div class="container-fluid">

                <div class="card">

                    <div class="card-body p-4">

                        <div class="text-center mb-4">
                            <h2>FLOWER MART</h2>
                            <h5>SALES BILL</h5>
                        </div>

                        <hr>

                        <div class="row mb-3">

                            <div class="col-6">
                                <strong>Bill No:</strong>
                                ${salesHead.billNo}
                            </div>

                            <div class="col-6 text-end">
                                <strong>Date:</strong>
                                ${salesHead.billDate}
                            </div>

                        </div>

                        <div class="mb-3">
                            <strong>Customer:</strong>
                            ${salesHead.customer.custName}
                            <br>

                            <strong>Phone:</strong>
                            ${salesHead.customer.phoneNo}
                        </div>

                        <table class="table table-bordered">

                            <thead>
                                <tr>
                                    <th>Sl No</th>
                                    <th>Flower</th>
                                    <th>Quantity (g)</th>
                                    <th>Rate / Kg</th>
                                    <th>Amount</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="item"
                                           items="${salesHead.salesItems}">

                                    <tr>
                                        <td>${item.slNo}</td>
                                        <td>${item.flower.flowerName}</td>
                                        <td>${item.qty}</td>
                                        <td>₹ ${item.rate}</td>
                                        <td>₹ ${item.amount}</td>
                                    </tr>

                                </c:forEach>

                            </tbody>

                        </table>

                        <div class="text-end mt-4">
                            <h4>
                                Grand Total: ₹ ${salesHead.totalAmount}
                            </h4>
                        </div>

                        <div class="text-center mt-5">
                            <p>Thank you! Visit Again.</p>
                        </div>

                    </div>

                </div>

                <div class="mt-3 no-print">

                    <button onclick="window.print()"
                            class="btn btn-primary">
                        Print Bill
                    </button>

                    <a href="${pageContext.request.contextPath}/sales"
                       class="btn btn-secondary">
                        Back to Bills
                    </a>

                </div>

            </div>
        </div>

    </main>

    <%@ include file="../common/footer.jsp" %>

</div>

<script src="${pageContext.request.contextPath}/adminlte/js/adminlte.js"></script>

</body>
</html>
