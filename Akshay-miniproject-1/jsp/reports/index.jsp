<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Flower Mart - Reports</title>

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

                <h3 class="mb-4">Reports</h3>

                <div class="row">

                    <!-- Daily Sales -->
                    <div class="col-md-4">
                        <div class="card card-primary card-outline mb-4">

                            <div class="card-body">

                                <h5>Daily Sales Report</h5>

                                <p>View sales and bills for a selected date.</p>

                                <form action="${pageContext.request.contextPath}/reports/daily"
                                      method="get">

                                    <input type="date" name="date"
                                           class="form-control mb-3" required>

                                    <button type="submit" class="btn btn-primary">
                                        View Report
                                    </button>

                                </form>

                            </div>
                        </div>
                    </div>

                    <!-- Monthly Sales -->
                    <div class="col-md-4">
                        <div class="card card-success card-outline mb-4">

                            <div class="card-body">

                                <h5>Monthly Sales Report</h5>

                                <p>View sales for a selected month.</p>

                                <a href="#" class="btn btn-success disabled">
                                    Coming Soon
                                </a>

                            </div>
                        </div>
                    </div>

                    <!-- Stock Report -->
                    <div class="col-md-4">
                        <div class="card card-warning card-outline mb-4">

                            <div class="card-body">

                                <h5>Stock Report</h5>

                                <p>View current available flower stock.</p>

                                <a href="#" class="btn btn-warning disabled">
                                    Coming Soon
                                </a>

                            </div>
                        </div>
                    </div>

                </div>

                <div class="row">

                    <!-- Customer Report -->
                    <div class="col-md-4">
                        <div class="card card-info card-outline mb-4">

                            <div class="card-body">

                                <h5>Customer Report</h5>

                                <p>View customer information and purchases.</p>

                                <a href="#" class="btn btn-info disabled">
                                    Coming Soon
                                </a>

                            </div>
                        </div>
                    </div>

                    <!-- Payment Report -->
                    <div class="col-md-4">
                        <div class="card card-secondary card-outline mb-4">

                            <div class="card-body">

                                <h5>Payment Report</h5>

                                <p>View payment details and statuses.</p>

                                <a href="#" class="btn btn-secondary disabled">
                                    Coming Soon
                                </a>

                            </div>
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
