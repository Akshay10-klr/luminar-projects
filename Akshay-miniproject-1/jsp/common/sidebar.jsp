<aside class="app-sidebar bg-body-secondary shadow">

	<div class="sidebar-brand">
		<span class="brand-text fw-light">Flower Mart</span>
	</div>

	<div class="sidebar-wrapper">
		<nav class="mt-2">

			<ul class="nav sidebar-menu flex-column">

				<li class="nav-item"><a
					href="${pageContext.request.contextPath}/"
					class="nav-link">
						<p>Dashboard</p>
				</a></li>

				<li class="nav-item"><a
					href="${pageContext.request.contextPath}/flowers" class="nav-link">
						<p>Flowers</p>
				</a></li>



				<li class="nav-item"><a
					href="${pageContext.request.contextPath}/stocks" class="nav-link">
						<i class="nav-icon bi bi-box-seam"></i>
						<p>Stocks</p>
				</a></li>

				<li class="nav-item"><a
					href="${pageContext.request.contextPath}/customers"
					class="nav-link">
						<p>Customers</p>
				</a></li>

				<li class="nav-item"><a
					href="${pageContext.request.contextPath}/sales" class="nav-link">
						<i class="nav-icon bi bi-receipt"></i>
						<p>Billing</p>
				</a></li>

				<li class="nav-item"><a href="${pageContext.request.contextPath}/reports" class="nav-link">
						<p>Reports</p>
				</a></li>

			</ul>

		</nav>
	</div>

</aside>