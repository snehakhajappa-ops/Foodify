
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foodify.model.Order"%>
<%@ page import="com.foodify.model.OrderItem"%>
<%@ page import="java.util.List"%>
<%@ page import="java.text.SimpleDateFormat"%>

<%!
private String escapeHtml(String value) {
    if (value == null) {
        return "";
    }

    return value.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#x27;");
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
Order order = (Order) request.getAttribute("order");

if (order == null) {
    response.sendError(404, "Order not found");
    return;
}

List<OrderItem> items = order.getOrderItems();

double subtotal = 0;

if (items != null) {
    for (OrderItem item : items) {
        subtotal += item.getPrice() * item.getQuantity();
    }
}

double deliveryCharge = 30.0;
double gst = subtotal * 0.05;
double calculatedTotal = subtotal + deliveryCharge + gst;

String context = request.getContextPath();

String orderDate = "Not available";

if (order.getOrderDate() != null) {
    orderDate = new SimpleDateFormat("dd MMM yyyy, hh:mm a")
            .format(order.getOrderDate());
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Foodify | Admin Order Details</title>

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
	padding: 45px 7%;
}

.hero small {
	color: #F4D9A2;
	letter-spacing: 3px;
	font-weight: 700;
}

.hero h1 {
	font-size: 38px;
	margin: 14px 0 10px;
}

.hero p {
	color: #D9E1DA;
	line-height: 1.7;
}

.container {
	max-width: 1100px;
	margin: auto;
	padding: 40px 25px;
}

.order-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	margin-bottom: 25px;
}

.order-heading h2 {
	font-size: 25px;
}

.order-id {
	color: #D98B54;
	font-weight: 800;
}

.status-badge {
	display: inline-block;
	padding: 9px 16px;
	border-radius: 25px;
	font-size: 12px;
	font-weight: 700;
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

.details-grid {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 22px;
}

.card {
	background: white;
	padding: 25px;
	border-radius: 15px;
	box-shadow: 0 6px 22px rgba(23, 63, 53, 0.06);
}

.card h3 {
	font-size: 18px;
	margin-bottom: 20px;
	padding-bottom: 13px;
	border-bottom: 1px solid #eee8dc;
}

.info-row {
	display: flex;
	justify-content: space-between;
	gap: 15px;
	padding: 11px 0;
	border-bottom: 1px solid #f1eee8;
	font-size: 14px;
}

.info-row:last-child {
	border-bottom: none;
}

.info-label {
	color: #777;
}

.info-value {
	font-weight: 700;
	text-align: right;
	overflow-wrap: anywhere;
}

.full-width {
	grid-column: 1/-1;
}

.food-item {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 15px;
	padding: 16px 0;
	border-bottom: 1px solid #eee8dc;
}

.food-item:last-child {
	border-bottom: none;
}

.food-name {
	font-weight: 700;
	margin-bottom: 5px;
}

.food-quantity {
	color: #888;
	font-size: 13px;
}

.food-price {
	color: #B36D3C;
	font-weight: 700;
	white-space: nowrap;
}

.bill-row {
	display: flex;
	justify-content: space-between;
	padding: 12px 0;
	font-size: 14px;
}

.bill-total {
	border-top: 2px solid #eee8dc;
	margin-top: 12px;
	padding-top: 18px;
	font-size: 19px;
	font-weight: 800;
	color: #173F35;
}

.address {
	line-height: 1.8;
	color: #555;
	overflow-wrap: anywhere;
}

.back-btn {
	display: inline-block;
	margin-top: 28px;
	padding: 12px 20px;
	background: #173F35;
	color: white;
	text-decoration: none;
	border-radius: 9px;
	font-weight: 700;
	transition: 0.3s;
}

.back-btn:hover {
	background: #D98B54;
}

.footer {
	margin-top: 35px;
	padding: 28px;
	background: #102F28;
	color: #F8F5EE;
	text-align: center;
	font-size: 13px;
}

@media ( max-width : 700px) {
	.navbar {
		flex-direction: column;
		gap: 15px;
	}
	.nav-links {
		flex-wrap: wrap;
		justify-content: center;
	}
	.details-grid {
		grid-template-columns: 1fr;
	}
	.full-width {
		grid-column: auto;
	}
	.hero h1 {
		font-size: 30px;
	}
	.container {
		padding: 30px 5%;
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
				href="<%= context %>/admin/orders">Manage Orders</a> <a
				href="<%= context %>/logout">Logout</a>
		</div>

	</nav>

	<section class="hero">

		<small>FOODIFY ADMINISTRATION</small>

		<h1>Order Details</h1>

		<p>Review customer information, purchased food items and complete
			order information.</p>

	</section>

	<div class="container">

		<div class="order-heading">

			<h2>
				Order <span class="order-id">#<%= order.getOrderId() %></span>
			</h2>

			<span
				class="status-badge <%= getStatusClass(order.getOrderStatus()) %>">
				<%= escapeHtml(order.getOrderStatus()) %>
			</span>

		</div>

		<div class="details-grid">

			<!-- CUSTOMER INFORMATION -->

			<div class="card">

				<h3>Customer Information</h3>

				<div class="info-row">
					<span class="info-label">Customer ID</span> <span
						class="info-value"><%= order.getUserId() %></span>
				</div>

				<div class="info-row">
					<span class="info-label">Order ID</span> <span class="info-value">#<%= order.getOrderId() %></span>
				</div>

				<div class="info-row">
					<span class="info-label">Restaurant</span> <span class="info-value">
						<%= escapeHtml(order.getRestaurantName()) %>
					</span>
				</div>

				<div class="info-row">
					<span class="info-label">Order Date</span> <span class="info-value"><%= orderDate %></span>
				</div>

			</div>

			<!-- PAYMENT INFORMATION -->

			<div class="card">

				<h3>Payment Information</h3>

				<div class="info-row">
					<span class="info-label">Payment Method</span> <span
						class="info-value"> <%= escapeHtml(order.getPaymentMethod()) %>
					</span>
				</div>

				<div class="info-row">
					<span class="info-label">Order Amount</span> <span
						class="info-value"> ₹<%= String.format("%.2f", order.getTotalAmount()) %>
					</span>
				</div>

				<div class="info-row">
					<span class="info-label">Order Status</span> <span
						class="info-value"> <%= escapeHtml(order.getOrderStatus()) %>
					</span>
				</div>

			</div>

			<!-- DELIVERY INFORMATION -->

			<div class="card full-width">

				<h3>Delivery Information</h3>

				<p class="address">
					<%= escapeHtml(order.getDeliveryAddress()) %>
				</p>

			</div>

			<!-- ORDERED FOOD ITEMS -->

			<div class="card full-width">

				<h3>Ordered Food Items</h3>

				<% if (items != null && !items.isEmpty()) { %>

				<% for (OrderItem item : items) { %>

				<div class="food-item">

					<div>
						<div class="food-name">
							<%= escapeHtml(item.getItemName()) %>
						</div>

						<div class="food-quantity">
							Quantity:
							<%= item.getQuantity() %>
						</div>
					</div>

					<div class="food-price">
						₹<%= String.format("%.2f",
                                item.getPrice() * item.getQuantity()) %>
					</div>

				</div>

				<% } %>

				<% } else { %>

				<p class="address">No food items found for this order.</p>

				<% } %>

			</div>

			<!-- BILL SUMMARY -->

			<div class="card full-width">

				<h3>Bill Summary</h3>

				<div class="bill-row">
					<span>Food Subtotal</span> <span>₹<%= String.format("%.2f", subtotal) %></span>
				</div>

				<div class="bill-row">
					<span>Delivery Charge</span> <span>₹<%= String.format("%.2f", deliveryCharge) %></span>
				</div>

				<div class="bill-row">
					<span>GST (5%)</span> <span>₹<%= String.format("%.2f", gst) %></span>
				</div>

				<div class="bill-row bill-total">
					<span>Calculated Total</span> <span>₹<%= String.format("%.2f", calculatedTotal) %></span>
				</div>

				<div class="bill-row">
					<strong>Stored Order Total</strong> <strong>₹<%= String.format("%.2f", order.getTotalAmount()) %></strong>
				</div>

			</div>

		</div>

		<a href="<%= context %>/admin/orders" class="back-btn"> ← Back to
			Manage Orders </a>

	</div>

	<footer class="footer"> © 2026 Foodify. Discover good food.
		Celebrate every bite. </footer>

</body>
</html>
