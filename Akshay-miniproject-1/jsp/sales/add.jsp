<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Bill - Flower Mart</title>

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
                <h3>Create New Bill</h3>
            </div>
        </div>

        <div class="app-content">
            <div class="container-fluid">

                <form action="${pageContext.request.contextPath}/sales/save"
                      method="post" id="billForm">

                    <div class="card mb-3">
                        <div class="card-header">
                            Customer Details
                        </div>

                        <div class="card-body">

                            <label>Select Customer</label>

                            <select name="customerId"
                                    class="form-select"
                                    required>

                                <option value="">Select Customer</option>

                                <c:forEach var="customer" items="${customers}">
                                    <option value="${customer.custId}">
                                        ${customer.custName}
                                    </option>
                                </c:forEach>

                            </select>

                        </div>
                    </div>


                    <div class="card">

                        <div class="card-header">
                            Flower Details
                        </div>

                        <div class="card-body">

                            <div class="table-responsive">

                                <table class="table table-bordered"
                                       id="itemsTable">

                                    <thead>
                                        <tr>
                                            <th>Flower</th>
                                            <th>Quantity (grams)</th>
                                            <th>Rate / Kg</th>
                                            <th>Amount</th>
                                            <th>Action</th>
                                        </tr>
                                    </thead>

                                    <tbody id="itemsBody">

                                        <tr>
                                            <td>
                                                <select name="flowerIds"
                                                        class="form-select flower-select"
                                                        required>

                                                    <option value="">Select Flower</option>

                                                    <c:forEach var="flower" items="${flowers}">
                                                        <option value="${flower.flowerId}">
                                                            ${flower.flowerName}
                                                        </option>
                                                    </c:forEach>

                                                </select>
                                            </td>

                                            <td>
                                                <input type="number"
                                                       name="quantities"
                                                       class="form-control qty"
                                                       min="0.01"
                                                       step="0.01"
                                                       required>
                                            </td>

                                            <td class="rate">-</td>

                                            <td class="amount">0.00</td>

                                            <td>
                                                <button type="button"
                                                        class="btn btn-danger btn-sm remove-row">
                                                    Remove
                                                </button>
                                            </td>
                                        </tr>

                                    </tbody>

                                </table>

                            </div>

                            <button type="button"
                                    class="btn btn-secondary"
                                    id="addRow">
                                + Add Flower
                            </button>

                            <hr>

                            <div class="text-end">
                                <h4>
                                    Grand Total: ₹
                                    <span id="grandTotal">0.00</span>
                                </h4>
                            </div>

                        </div>
                    </div>

                    <div class="mt-3">
                        <button type="submit" class="btn btn-success">
                            Save Bill
                        </button>

                        <a href="${pageContext.request.contextPath}/sales"
                           class="btn btn-secondary">
                            Cancel
                        </a>
                    </div>

                </form>

            </div>
        </div>

    </main>

    <%@ include file="../common/footer.jsp" %>

</div>

<script src="${pageContext.request.contextPath}/adminlte/js/adminlte.js"></script>

</body>
</html>
