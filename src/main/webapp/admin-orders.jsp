
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.foodify.model.Order"%>
<%@ page import="com.foodify.model.OrderItem"%>

<%!
private String escapeHtml(String value) {
    if (value == null) {
        return "";
    }

    return value.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
}

private String getStatusClass(String status) {
    if (status == null) {
        return "pending";
    }

    switch (status.toLowerCase()) {
        case "confirmed": return "confirmed";
        case "preparing": return "preparing";
        case "out for delivery": return "delivery";
        case "delivered": return "delivered";
        case "cancelled": return "cancelled";
        default: return "pending";
    }
}
%>

<%
List<Order> orders =
    (List<Order>) request.getAttribute("orders");

String context = request.getContextPath();

String search = (String) request.getAttribute("search");
String selectedStatus =
    (String) request.getAttribute("selectedStatus");

String startDate =
    (String) request.getAttribute("startDate");

String endDate =
    (String) request.getAttribute("endDate");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Foodify | Manage Orders</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', sans-serif;
	background: #F8F5EE;
	color: #173F35;
}

.navbar {
	background: white;
	padding: 20px 7%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 1px solid #eee8dc;
}

.logo {
	font-size: 29px;
	font-weight: 800;
	color: #173F35;
	text-decoration: none;
}

.logo span {
	color: #D98B54;
}

.nav-links {
	display: flex;
	gap: 22px;
	align-items: center;
}

.nav-links a {
	color: #173F35;
	text-decoration: none;
	font-weight: 600;
	font-size: 14px;
}

.nav-links a:hover {
	color: #D98B54;
}

.hero {
	background: #173F35;
	color: white;
	padding: 48px 7%;
}

.hero small {
	color: #F4D9A2;
	letter-spacing: 3px;
	font-weight: 700;
}

.hero h1 {
	font-size: clamp(30px, 4vw, 42px);
	margin: 15px 0 10px;
}

.hero p {
	color: #D9E1DA;
	line-height: 1.7;
}

.container {
	padding: 40px 7%;
	min-height: 450px;
}

.page-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	margin-bottom: 25px;
}

.page-heading h2 {
	font-size: 25px;
}

.order-count {
	background: #F4D9A2;
	color: #173F35;
	padding: 9px 16px;
	border-radius: 25px;
	font-size: 13px;
	font-weight: 700;
}

.message, .error {
	padding: 14px 18px;
	border-radius: 10px;
	margin-bottom: 20px;
}

.message {
	background: #E6F4E8;
	color: #246B38;
	border-left: 4px solid #4C9B60;
}

.error {
	background: #FFF0ED;
	color: #B44B3E;
	border-left: 4px solid #D66B5D;
}

.filter-form {
	display: flex;
	flex-wrap: wrap;
	gap: 12px;
	margin-bottom: 25px;
	padding: 20px;
	background: white;
	border-radius: 12px;
	box-shadow: 0 5px 18px rgba(23, 63, 53, 0.06);
}

.filter-form input, .filter-form select {
	flex: 1;
	min-width: 190px;
	padding: 12px;
	border: 1px solid #ddd6c9;
	border-radius: 8px;
	font-size: 14px;
	background: white;
	color: #173F35;
}

.filter-form button {
	padding: 12px 20px;
	border: none;
	border-radius: 8px;
	background: #D98B54;
	color: white;
	font-weight: 700;
	cursor: pointer;
}

.filter-form button:hover {
	background: #173F35;
}

.filter-form a {
	padding: 12px 20px;
	border-radius: 8px;
	background: #173F35;
	color: white;
	text-decoration: none;
	font-weight: 700;
}

.table-container {
	overflow-x: auto;
	background: white;
	border-radius: 16px;
	box-shadow: 0 8px 28px rgba(23, 63, 53, 0.07);
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 1550px;
}

th {
	background: #173F35;
	color: white;
	padding: 18px 15px;
	text-align: left;
	font-size: 13px;
	white-space: nowrap;
}

td {
	padding: 17px 15px;
	border-bottom: 1px solid #eee9df;
	font-size: 13px;
	vertical-align: middle;
}

tbody tr:hover td {
	background: #FFFCF6;
}

.order-id {
	font-weight: 800;
	color: #D98B54;
	white-space: nowrap;
}

.amount {
	font-weight: 700;
	white-space: nowrap;
}

.items-list {
	min-width: 210px;
	line-height: 1.6;
}

.item-card {
	background: #F8F5EE;
	border: 1px solid #eee8dc;
	border-radius: 9px;
	padding: 9px 11px;
	margin-bottom: 7px;
}

.item-card:last-child {
	margin-bottom: 0;
}

.item-name {
	font-weight: 700;
	color: #173F35;
}

.item-quantity {
	color: #777;
	font-size: 12px;
}

.item-price {
	color: #B36D3C;
	font-weight: 700;
	font-size: 12px;
}

.no-items {
	color: #999;
	font-style: italic;
}

.status-badge {
	display: inline-block;
	padding: 7px 12px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 700;
	white-space: nowrap;
	text-transform: capitalize;
}

.confirmed {
	background: #E4F0FF;
	color: #2862A3;
}

.preparing {
	background: #FFF1D9;
	color: #A56A12;
}

.delivery {
	background: #EEE7FF;
	color: #6847A5;
}

.delivered {
	background: #E3F4E8;
	color: #287444;
}

.cancelled {
	background: #FFE7E4;
	color: #B5473D;
}

.pending {
	background: #F0F0F0;
	color: #666;
}

.status-form {
	display: flex;
	flex-direction: column;
	gap: 9px;
	min-width: 145px;
}

.status-form select {
	padding: 10px;
	border: 1px solid #ddd6c9;
	border-radius: 8px;
	background: white;
	color: #173F35;
	outline: none;
	cursor: pointer;
}

.status-form select:focus {
	border-color: #D98B54;
}

.update-btn {
	padding: 10px;
	background: #D98B54;
	color: white;
	border: none;
	border-radius: 8px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.3s;
}

.update-btn:hover {
	background: #173F35;
}

.details-btn {
	display: inline-block;
	padding: 10px 13px;
	background: #173F35;
	color: white;
	text-decoration: none;
	border-radius: 8px;
	font-weight: 700;
	white-space: nowrap;
	transition: 0.3s;
}

.details-btn:hover {
	background: #D98B54;
}

.empty {
	background: white;
	padding: 55px 20px;
	text-align: center;
	border-radius: 16px;
	box-shadow: 0 8px 28px rgba(23, 63, 53, 0.06);
}

.empty-icon {
	font-size: 45px;
	margin-bottom: 15px;
}

.empty h3 {
	margin-bottom: 10px;
}

.empty p {
	color: #888;
	font-size: 14px;
}

.back-link {
	display: inline-block;
	margin-top: 25px;
	color: #173F35;
	font-weight: 700;
	text-decoration: none;
}

.back-link:hover {
	color: #D98B54;
}

.footer {
	margin-top: 35px;
	padding: 28px;
	background: #102F28;
	color: #F8F5EE;
	text-align: center;
	font-size: 13px;
}

@media ( max-width : 650px) {
	.navbar {
		flex-direction: column;
		gap: 15px;
	}
	.nav-links {
		flex-wrap: wrap;
		justify-content: center;
	}
	.hero {
		padding: 35px 7%;
	}
	.container {
		padding: 30px 5%;
	}
	.page-heading {
		align-items: flex-start;
		flex-direction: column;
	}
}
</style>
</head>

<body>

	<nav class="navbar">

		<a href="<%= context %>/index.jsp" class="logo"> foodify<span>.</span>
		</a>

		<div class="nav-links">
			<a href="<%= context %>/admin">Admin Dashboard</a> <a
				href="<%= context %>/admin/restaurants">Restaurants</a> <a
				href="<%= context %>/admin/menu">Menu</a> <a
				href="<%= context %>/logout">Logout</a>
		</div>

	</nav>

	<section class="hero">

		<small>FOODIFY ADMINISTRATION</small>

		<h1>Order Management</h1>

		<p>Monitor customer orders, view purchased food items and manage
			every stage of delivery.</p>

	</section>

	<div class="container">

		<% if ("1".equals(request.getParameter("updated"))) { %>

		<div class="message">✓ Order status updated successfully!</div>

		<% } %>

		<% if ("1".equals(request.getParameter("error"))) { %>

		<div class="error">Unable to update order status. Please try
			again.</div>

		<% } %>

		<% if (request.getAttribute("dateError") != null) { %>

		<div class="error">
			<%= escapeHtml((String) request.getAttribute("dateError")) %>
		</div>

		<% } %>

		<!-- Search and Filter Form -->

		<form action="<%= context %>/admin/orders" method="get"
			class="filter-form">

			<input type="text" name="search"
				placeholder="Search Order ID or Customer ID"
				value="<%= escapeHtml(search) %>"> <select name="status">

				<option value="all"
					<%= selectedStatus == null
                    || "all".equalsIgnoreCase(selectedStatus)
                    ? "selected" : "" %>>
					All Orders</option>

				<option value="pending"
					<%= "pending".equalsIgnoreCase(selectedStatus)
                    ? "selected" : "" %>>
					Pending</option>

				<option value="confirmed"
					<%= "confirmed".equalsIgnoreCase(selectedStatus)
                    ? "selected" : "" %>>
					Confirmed</option>

				<option value="preparing"
					<%= "preparing".equalsIgnoreCase(selectedStatus)
                    ? "selected" : "" %>>
					Preparing</option>

				<option value="out for delivery"
					<%= "out for delivery".equalsIgnoreCase(selectedStatus)
                    ? "selected" : "" %>>
					Out for Delivery</option>

				<option value="delivered"
					<%= "delivered".equalsIgnoreCase(selectedStatus)
                    ? "selected" : "" %>>
					Delivered</option>

				<option value="cancelled"
					<%= "cancelled".equalsIgnoreCase(selectedStatus)
                    ? "selected" : "" %>>
					Cancelled</option>

			</select> <input type="date" name="startDate"
				value="<%= startDate == null ? "" : escapeHtml(startDate) %>"
				title="Start Date"> <input type="date" name="endDate"
				value="<%= endDate == null ? "" : escapeHtml(endDate) %>"
				title="End Date">

			<button type="submit">Search / Filter</button>

			<a href="<%= context %>/admin/orders"> Reset </a>

		</form>

		<div class="page-heading">

			<h2>All Customer Orders</h2>

			<span class="order-count"> Total Orders: <%= orders == null ? 0 : orders.size() %>
			</span>

		</div>

		<% if (orders != null && !orders.isEmpty()) { %>

		<div class="table-container">

			<table>

				<thead>
					<tr>
						<th>Order ID</th>
						<th>Customer ID</th>
						<th>Restaurant</th>
						<th>Food Items</th>
						<th>Amount</th>
						<th>Payment</th>
						<th>Delivery Address</th>
						<th>Current Status</th>
						<th>Update Status</th>
						<th>Order Details</th>
					</tr>
				</thead>

				<tbody>

					<% for (Order order : orders) { %>

					<tr>

						<td class="order-id">#<%= order.getOrderId() %>
						</td>

						<td><%= order.getUserId() %></td>

						<td><strong> <%= escapeHtml(order.getRestaurantName()) %>
						</strong></td>

						<td class="items-list">
							<%
                                List<OrderItem> orderItems =
                                    order.getOrderItems();
                                %> <% if (orderItems != null
                                        && !orderItems.isEmpty()) { %> <% for (OrderItem item : orderItems) { %>

							<div class="item-card">

								<div class="item-name">
									<%= escapeHtml(item.getItemName()) %>
								</div>

								<div class="item-quantity">
									Quantity:
									<%= item.getQuantity() %>
								</div>

								<div class="item-price">

									₹<%= String.format("%.2f",
                                                    item.getPrice()) %>

									×
									<%= item.getQuantity() %>

									= ₹<%= String.format("%.2f",
                                                    item.getPrice()
                                                    * item.getQuantity()) %>

								</div>

							</div> <% } %> <% } else { %> <span class="no-items"> No items
								available </span> <% } %>

						</td>

						<td class="amount">₹<%= String.format("%.2f",
                                    order.getTotalAmount()) %>
						</td>

						<td><%= escapeHtml(order.getPaymentMethod()) %></td>

						<td><%= escapeHtml(order.getDeliveryAddress()) %></td>

						<td><span
							class="status-badge <%= getStatusClass(
                                    order.getOrderStatus()) %>">

								<%= escapeHtml(order.getOrderStatus()) %>

						</span></td>

						<td>

							<form action="<%= context %>/admin/orders" method="post"
								class="status-form">

								<input type="hidden" name="orderId"
									value="<%= order.getOrderId() %>"> <select
									name="status" required>

									<option value="confirmed"
										<%= "confirmed".equalsIgnoreCase(
                                                order.getOrderStatus())
                                                ? "selected" : "" %>>
										Confirmed</option>

									<option value="preparing"
										<%= "preparing".equalsIgnoreCase(
                                                order.getOrderStatus())
                                                ? "selected" : "" %>>
										Preparing</option>

									<option value="out for delivery"
										<%= "out for delivery".equalsIgnoreCase(
                                                order.getOrderStatus())
                                                ? "selected" : "" %>>
										Out for Delivery</option>

									<option value="delivered"
										<%= "delivered".equalsIgnoreCase(
                                                order.getOrderStatus())
                                                ? "selected" : "" %>>
										Delivered</option>

									<option value="cancelled"
										<%= "cancelled".equalsIgnoreCase(
                                                order.getOrderStatus())
                                                ? "selected" : "" %>>
										Cancelled</option>

								</select>

								<button type="submit" class="update-btn">Update Status
								</button>

							</form>

						</td>

						<td><a class="details-btn"
							href="<%= context %>/admin/order-details?orderId=<%= order.getOrderId() %>">

								View Details </a></td>

					</tr>

					<% } %>

				</tbody>

			</table>

		</div>

		<% } else { %>

		<div class="empty">

			<div class="empty-icon">📦</div>

			<h3>No orders found!</h3>

			<p>No orders match your selected search or filter criteria. Try
				changing your filters.</p>

		</div>

		<% } %>

		<a href="<%= context %>/admin" class="back-link"> ← Back to Admin
			Dashboard </a>

	</div>

	<footer class="footer"> © 2026 Foodify. Discover good food.
		Celebrate every bite. </footer>

</body>
</html>
