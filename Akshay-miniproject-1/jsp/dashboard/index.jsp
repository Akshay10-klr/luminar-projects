<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Flower Mart Dashboard</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/adminlte/css/adminlte.css">
</head>

<body class="layout-fixed sidebar-expand-lg bg-body-tertiary">

    <div class="app-wrapper">

        <nav class="app-header navbar navbar-expand bg-body">
            <div class="container-fluid">
                <span class="navbar-brand">Flower Mart</span>
                <span class="ms-auto">Admin Dashboard</span>
            </div>
        </nav>

        <aside class="app-sidebar bg-body-secondary shadow">
            <div class="sidebar-brand">
                <span class="brand-text fw-light">Flower Mart</span>
            </div>

            <div class="sidebar-wrapper">
                <nav class="mt-2">
                    <ul class="nav sidebar-menu flex-column">

                        <li class="nav-item">
                            <a href="${pageContext.request.contextPath}/dashboard"
                               class="nav-link active">
                                <p>Dashboard</p>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a href="${pageContext.request.contextPath}/flowers"
                               class="nav-link">
                                <p>Flowers</p>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a href="#" class="nav-link">
                                <p>Stock</p>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a href="#" class="nav-link">
                                <p>Customers</p>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a href="#" class="nav-link">
                                <p>Billing</p>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a href="#" class="nav-link">
                                <p>Reports</p>
                            </a>
                        </li>

                    </ul>
                </nav>
            </div>
        </aside>

        <main class="app-main">

            <div class="app-content-header">
                <div class="container-fluid">
                    <h3>Dashboard</h3>
                    <p>Welcome to Flower Mart Management System</p>
                </div>
            </div>

            <div class="app-content">
                <div class="container-fluid">

                    <div class="row">

                        <div class="col-lg-3 col-6">
                            <div class="small-box text-bg-primary">
                                <div class="inner">
                                    <h3>${totalFlowers}</h3>
                                    <p>Total Flowers</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-3 col-6">
                            <div class="small-box text-bg-success">
                                <div class="inner">
                                    <h3>${totalCustomers}</h3>
                                    <p>Total Customers</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-3 col-6">
                            <div class="small-box text-bg-warning">
                                <div class="inner">
                                    <h3>${todayBills}</h3>
                                    <p>Today's Bills</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-3 col-6">
                            <div class="small-box text-bg-danger">
                                <div class="inner">
                                    <h3>${lowStockItems}</h3>
                                    <p>Low Stock Items</p>
                                </div>
                            </div>
                        </div>

                    </div>

                </div>
            </div>

        </main>

    </div>

    <script src="${pageContext.request.contextPath}/adminlte/js/adminlte.js"></script>

</body>
</html>
