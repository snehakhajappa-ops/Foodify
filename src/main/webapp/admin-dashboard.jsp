
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    Integer customersValue = (Integer) request.getAttribute("totalCustomers");
    Integer restaurantsValue = (Integer) request.getAttribute("totalRestaurants");
    Integer ordersValue = (Integer) request.getAttribute("totalOrders");
    Double revenueValue = (Double) request.getAttribute("totalRevenue");

    int totalCustomers = customersValue == null ? 0 : customersValue;
    int totalRestaurants = restaurantsValue == null ? 0 : restaurantsValue;
    int totalOrders = ordersValue == null ? 0 : ordersValue;
    double totalRevenue = revenueValue == null ? 0.0 : revenueValue;

    List<Map<String, Object>> monthlyRevenue =
        (List<Map<String, Object>>) request.getAttribute("monthlyRevenue");

    List<Map<String, Object>> orderStatusSummary =
        (List<Map<String, Object>>) request.getAttribute("orderStatusSummary");

    List<Map<String, Object>> topRestaurants =
        (List<Map<String, Object>>) request.getAttribute("topRestaurants");

    String context = request.getContextPath();

    double maxMonthlyRevenue = 0;

    if (monthlyRevenue != null) {
        for (Map<String, Object> item : monthlyRevenue) {

            double revenue =
                ((Number) item.get("revenue")).doubleValue();

            if (revenue > maxMonthlyRevenue) {
                maxMonthlyRevenue = revenue;
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard | Foodify</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f7f9f7;
	color: #173f35;
}

/* Navbar */
.navbar {
	background: #ffffff;
	padding: 18px 7%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 1px solid #e5ebe6;
	box-shadow: 0 2px 12px rgba(0, 0, 0, 0.03);
}

.logo {
	font-size: 29px;
	font-weight: 800;
	color: #173f35;
	text-decoration: none;
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 22px;
}

.nav-links a {
	color: #355c4e;
	text-decoration: none;
	font-size: 14px;
	font-weight: 650;
}

.nav-links a:hover {
	color: #729b7d;
}

/* Hero */
.hero {
	background: linear-gradient(120deg, #102f28, #245d49);
	color: white;
	padding: 55px 7%;
}

.hero h1 {
	font-size: 35px;
	margin-bottom: 12px;
}

.hero p {
	color: #dce9df;
	font-size: 15px;
	line-height: 1.7;
}

/* Main Container */
.container {
	padding: 45px 7%;
}

.section-heading {
	font-size: 23px;
	margin-bottom: 10px;
	color: #173f35;
}

.subtitle {
	color: #718076;
	font-size: 14px;
	margin-bottom: 27px;
	line-height: 1.7;
}

/* Statistics */
.stats-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
	gap: 22px;
	margin-bottom: 50px;
}

.stat-card {
	background: #ffffff;
	padding: 25px;
	border-radius: 13px;
	border: 1px solid #e7eee8;
	border-left: 5px solid #39745a;
	box-shadow: 0 5px 20px rgba(20, 55, 40, 0.04);
	transition: transform 0.2s;
}

.stat-card:hover {
	transform: translateY(-4px);
}

.stat-icon {
	font-size: 30px;
	margin-bottom: 14px;
}

.stat-card h3 {
	color: #718076;
	font-size: 14px;
	font-weight: 600;
	margin-bottom: 12px;
}

.stat-value {
	font-size: 29px;
	font-weight: 800;
	color: #173f35;
	overflow-wrap: anywhere;
}

/* Analytics */
.analytics-section {
	margin-bottom: 50px;
}

.analytics-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
	gap: 24px;
	margin-bottom: 25px;
}

.analytics-card {
	background: #ffffff;
	padding: 27px;
	border-radius: 14px;
	border: 1px solid #e7eee8;
	box-shadow: 0 5px 20px rgba(20, 55, 40, 0.04);
	min-width: 0;
}

.analytics-card h3 {
	margin-bottom: 9px;
	color: #173f35;
	font-size: 17px;
}

.analytics-description {
	color: #879188;
	font-size: 13px;
	margin-bottom: 25px;
	line-height: 1.6;
}

/* Monthly Revenue */
.revenue-item {
	margin-bottom: 23px;
}

.revenue-info {
	display: flex;
	justify-content: space-between;
	gap: 10px;
	margin-bottom: 9px;
	font-size: 13px;
	font-weight: 650;
	color: #355c4e;
}

.revenue-track {
	width: 100%;
	height: 12px;
	background: #eaf0eb;
	border-radius: 20px;
	overflow: hidden;
}

.revenue-fill {
	height: 100%;
	background: linear-gradient(90deg, #245d49, #729b7d);
	border-radius: 20px;
	min-width: 2px;
}

/* Analytics Tables */
.table-wrapper {
	width: 100%;
	overflow-x: auto;
}

.analytics-table {
	width: 100%;
	border-collapse: collapse;
}

.analytics-table th, .analytics-table td {
	padding: 14px 9px;
	text-align: left;
	border-bottom: 1px solid #edf1ed;
	font-size: 14px;
}

.analytics-table th {
	color: #718076;
	font-size: 12px;
	font-weight: 700;
}

.analytics-table td {
	color: #355c4e;
}

.analytics-table td:last-child, .analytics-table th:last-child {
	text-align: right;
}

.status-label {
	display: inline-block;
	padding: 6px 11px;
	border-radius: 20px;
	background: #eaf1eb;
	color: #245d49;
	font-size: 12px;
	font-weight: 650;
}

.empty-message {
	color: #879188;
	text-align: center;
	padding: 22px 5px;
	font-size: 14px;
}

/* Management Center */
.dashboard-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
	gap: 24px;
}

.card {
	background: #ffffff;
	padding: 29px;
	border-radius: 14px;
	border: 1px solid #e7eee8;
	box-shadow: 0 5px 20px rgba(20, 55, 40, 0.04);
	transition: transform 0.2s, box-shadow 0.2s;
}

.card:hover {
	transform: translateY(-4px);
	box-shadow: 0 10px 25px rgba(20, 55, 40, 0.08);
}

.card .icon {
	font-size: 36px;
	margin-bottom: 17px;
}

.card h3 {
	margin-bottom: 12px;
	color: #173f35;
	font-size: 18px;
}

.card p {
	color: #718076;
	font-size: 14px;
	line-height: 1.7;
	margin-bottom: 23px;
}

.btn {
	display: inline-block;
	background: #173f35;
	color: white;
	padding: 12px 19px;
	border-radius: 7px;
	text-decoration: none;
	font-size: 13px;
	font-weight: 700;
	transition: background 0.2s;
}

.btn:hover {
	background: #245d49;
}

/* Footer */
.footer {
	margin-top: 45px;
	padding: 25px;
	background: #102f28;
	color: #e2ebe4;
	text-align: center;
	font-size: 13px;
}

/* Responsive */
@media ( max-width : 650px) {
	.navbar {
		flex-direction: column;
		gap: 16px;
		padding: 18px 5%;
	}
	.nav-links {
		flex-wrap: wrap;
		justify-content: center;
		gap: 14px;
	}
	.hero {
		padding: 40px 5%;
	}
	.hero h1 {
		font-size: 27px;
	}
	.container {
		padding: 30px 5%;
	}
	.analytics-card {
		padding: 20px;
	}
	.analytics-table th, .analytics-table td {
		font-size: 12px;
		padding: 11px 6px;
	}
}
</style>
</head>

<body>

	<!-- Navbar -->

	<nav class="navbar">

		<a href="<%= context %>/restaurants" class="logo"> Foodify </a>

		<div class="nav-links">

			<a href="<%= context %>/admin">Dashboard</a> <a
				href="<%= context %>/admin/restaurants">Restaurants</a> <a
				href="<%= context %>/admin/menu">Menu</a> <a
				href="<%= context %>/admin/orders">Orders</a> <a
				href="<%= context %>/logout">Logout</a>

		</div>

	</nav>

	<!-- Hero -->

	<section class="hero">

		<h1>Welcome to Foodify Admin Dashboard</h1>

		<p>Manage your restaurants, menus and customer orders in one
			place.</p>

	</section>

	<!-- Main Container -->

	<div class="container">

		<!-- Platform Statistics -->

		<h2 class="section-heading">Platform Statistics</h2>

		<p class="subtitle">Overview of your Foodify platform.</p>

		<div class="stats-grid">

			<div class="stat-card">

				<div class="stat-icon">👥</div>

				<h3>Total Customers</h3>

				<div class="stat-value">
					<%= totalCustomers %>
				</div>

			</div>

			<div class="stat-card">

				<div class="stat-icon">🍽️</div>

				<h3>Total Restaurants</h3>

				<div class="stat-value">
					<%= totalRestaurants %>
				</div>

			</div>

			<div class="stat-card">

				<div class="stat-icon">📦</div>

				<h3>Total Orders</h3>

				<div class="stat-value">
					<%= totalOrders %>
				</div>

			</div>

			<div class="stat-card">

				<div class="stat-icon">💰</div>

				<h3>Total Revenue</h3>

				<div class="stat-value">
					₹<%= String.format("%.2f", totalRevenue) %>
				</div>

			</div>

		</div>

		<!-- Sales Analytics -->

		<section class="analytics-section">

			<h2 class="section-heading">Sales Reports & Analytics</h2>

			<p class="subtitle">Understand revenue trends, order performance
				and restaurant sales.</p>

			<div class="analytics-grid">

				<!-- Monthly Revenue -->

				<div class="analytics-card">

					<h3>📈 Monthly Revenue</h3>

					<p class="analytics-description">Revenue generated during the
						last six months.</p>

					<% if (monthlyRevenue != null && !monthlyRevenue.isEmpty()) { %>

					<% for (Map<String, Object> item : monthlyRevenue) {

                        String month = String.valueOf(item.get("month"));

                        double revenue =
                            ((Number) item.get("revenue")).doubleValue();

                        double percentage = maxMonthlyRevenue > 0
                            ? (revenue / maxMonthlyRevenue) * 100
                            : 0;

                    %>

					<div class="revenue-item">

						<div class="revenue-info">

							<span><%= escapeHtml(month) %></span> <span> ₹<%= String.format("%.2f", revenue) %>
							</span>

						</div>

						<div class="revenue-track">

							<div class="revenue-fill" style="width: <%= percentage %>%;">
							</div>

						</div>

					</div>

					<% } %>

					<% } else { %>

					<p class="empty-message">No monthly revenue data available yet.
					</p>

					<% } %>

				</div>

				<!-- Order Status Summary -->

				<div class="analytics-card">

					<h3>📦 Order Status Summary</h3>

					<p class="analytics-description">Total orders grouped by their
						current status.</p>

					<% if (orderStatusSummary != null
                      && !orderStatusSummary.isEmpty()) { %>

					<div class="table-wrapper">

						<table class="analytics-table">

							<thead>
								<tr>
									<th>Order Status</th>
									<th>Total Orders</th>
								</tr>
							</thead>

							<tbody>

								<% for (Map<String, Object> item : orderStatusSummary) { %>

								<tr>

									<td><span class="status-label"> <%= escapeHtml(
                                                    String.valueOf(item.get("status"))) %>
									</span></td>

									<td><strong><%= item.get("total") %></strong></td>

								</tr>

								<% } %>

							</tbody>

						</table>

					</div>

					<% } else { %>

					<p class="empty-message">No order status data available yet.</p>

					<% } %>

				</div>

			</div>

			<!-- Top Restaurants -->

			<div class="analytics-card">

				<h3>🏆 Top 5 Restaurants by Revenue</h3>

				<p class="analytics-description">Restaurants ranked according to
					their total non-cancelled order revenue.</p>

				<% if (topRestaurants != null && !topRestaurants.isEmpty()) { %>

				<div class="table-wrapper">

					<table class="analytics-table">

						<thead>
							<tr>
								<th>Rank</th>
								<th>Restaurant</th>
								<th>Revenue</th>
							</tr>
						</thead>

						<tbody>

							<% int rank = 1;

                               for (Map<String, Object> item : topRestaurants) {

                                   String restaurantName =
                                       String.valueOf(item.get("restaurantName"));

                                   double revenue =
                                       ((Number) item.get("revenue")).doubleValue();

                            %>

							<tr>

								<td><strong>#<%= rank++ %></strong></td>

								<td><%= escapeHtml(restaurantName) %></td>

								<td><strong> ₹<%= String.format("%.2f", revenue) %>
								</strong></td>

							</tr>

							<% } %>

						</tbody>

					</table>

				</div>

				<% } else { %>

				<p class="empty-message">No restaurant sales data available yet.
				</p>

				<% } %>

			</div>

		</section>

		<!-- Management Center -->

		<h2 class="section-heading">Management Center</h2>

		<p class="subtitle">Select a section to manage your Foodify
			platform.</p>

		<div class="dashboard-grid">

			<!-- Restaurant Management -->

			<div class="card">

				<div class="icon">🍽️</div>

				<h3>Restaurant Management</h3>

				<p>Add restaurants, update details and manage your restaurant
					listings.</p>

				<a href="<%= context %>/admin/restaurants" class="btn"> Manage
					Restaurants </a>

			</div>

			<!-- Menu Management -->

			<div class="card">

				<div class="icon">🥘</div>

				<h3>Menu Management</h3>

				<p>Add food items, update prices and manage food availability.</p>

				<a href="<%= context %>/admin/menu" class="btn"> Manage Menu
					Items </a>

			</div>

			<!-- Order Management -->

			<div class="card">

				<div class="icon">📦</div>

				<h3>Order Management</h3>

				<p>View customer orders, check payment details and update
					delivery progress.</p>

				<a href="<%= context %>/admin/orders" class="btn"> Manage
					Customer Orders </a>

			</div>

		</div>

	</div>

	<!-- Footer -->

	<footer class="footer"> © 2026 Foodify. Discover good food.
		Celebrate every bite. </footer>

</body>
</html>
