
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foodify.model.Order"%>
<%@ page import="com.foodify.model.OrderItem"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.Locale"%>
<%@ page import="java.text.SimpleDateFormat"%>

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
Order order = (Order) request.getAttribute("order");

if (order == null) {
    response.sendRedirect(request.getContextPath() + "/my-orders");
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
double gst = Math.round(subtotal * 0.05 * 100.0) / 100.0;
double total = subtotal + deliveryCharge + gst;

String context = request.getContextPath();

String status = order.getOrderStatus() == null
        ? "Pending" : order.getOrderStatus();

String statusClass = status.toLowerCase().replace(" ", "-");

String orderDate = order.getOrderDate() == null
        ? "Not available"
        : new SimpleDateFormat("dd MMM yyyy, hh:mm a")
                .format(order.getOrderDate());
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Order Details | Foodify</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #F8F5EE;
	color: #173F35;
}

/* Navbar */
.navbar {
	background: white;
	padding: 18px 8%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 1px solid #eee7dc;
}

.logo {
	font-size: 30px;
	font-weight: 800;
	color: #173F35;
	text-decoration: none;
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 25px;
}

.navbar a.nav-link {
	color: #173F35;
	text-decoration: none;
	font-size: 14px;
	font-weight: 650;
}

.navbar a.nav-link:hover {
	color: #D98B54;
}

/* Hero */
.hero {
	background: linear-gradient(120deg, #102F28, #245D49);
	color: white;
	padding: 45px 8%;
}

.hero small {
	color: #F4D9A2;
	font-weight: 750;
	letter-spacing: 3px;
}

.hero h1 {
	font-size: 36px;
	margin: 12px 0;
}

.hero p {
	color: #D9E1DA;
	font-size: 15px;
}

/* Main container */
.container {
	max-width: 1050px;
	margin: 38px auto;
	padding: 0 20px;
}

.card {
	background: white;
	padding: 28px;
	margin-bottom: 23px;
	border-radius: 17px;
	box-shadow: 0 8px 28px rgba(23, 63, 53, 0.06);
	border: 1px solid #f0ece4;
}

.card h2 {
	margin-bottom: 24px;
	color: #173F35;
	font-size: 21px;
}

/* Information grid */
.info-grid {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 25px;
}

.info-label {
	color: #92948d;
	font-size: 12px;
	margin-bottom: 8px;
}

.info-value {
	font-weight: 650;
	font-size: 14px;
	overflow-wrap: anywhere;
	line-height: 1.6;
}

/* Status */
.status {
	display: inline-block;
	padding: 8px 15px;
	border-radius: 20px;
	background: #fff4dc;
	color: #946416;
	font-weight: 750;
	font-size: 12px;
	text-transform: capitalize;
}

.status.delivered {
	background: #e3f4e9;
	color: #246b38;
}

.status.cancelled {
	background: #fff0ed;
	color: #b44b3e;
}

.status.preparing {
	background: #eaf0ff;
	color: #36599b;
}

.status.out-for-delivery {
	background: #eaf0ff;
	color: #36599b;
}

/* Food table */
.table-wrapper {
	overflow-x: auto;
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 480px;
}

th {
	background: #f1f3ed;
	color: #173F35;
	font-size: 13px;
	text-align: left;
	padding: 14px 12px;
}

td {
	padding: 15px 12px;
	border-bottom: 1px solid #eee9df;
	font-size: 13px;
}

.right {
	text-align: right;
}

.item-total {
	font-weight: 750;
	color: #173F35;
}

/* Bill summary */
.bill-row {
	display: flex;
	justify-content: space-between;
	gap: 15px;
	padding: 13px 0;
	color: #747b73;
	font-size: 14px;
}

.bill-row strong {
	color: #173F35;
}

.grand-total {
	border-top: 1px dashed #dedbd2;
	margin-top: 12px;
	padding-top: 22px;
	font-size: 20px;
	font-weight: 800;
	color: #173F35;
}

.grand-total span:last-child {
	color: #D98B54;
}

/* Back button */
.back-button {
	display: inline-block;
	background: #173F35;
	color: white;
	padding: 13px 23px;
	border-radius: 25px;
	text-decoration: none;
	margin: 5px 0 35px;
	font-weight: 700;
	font-size: 14px;
	transition: 0.2s;
}

.back-button:hover {
	background: #D98B54;
}

/* Footer */
.footer {
	background: #102F28;
	color: #F8F5EE;
	padding: 27px;
	text-align: center;
	font-size: 13px;
}

/* Responsive */
@media ( max-width : 650px) {
	.navbar {
		padding: 16px 5%;
		flex-direction: column;
		gap: 16px;
	}
	.nav-links {
		flex-wrap: wrap;
		justify-content: center;
		gap: 15px;
	}
	.hero {
		padding: 35px 6%;
	}
	.hero h1 {
		font-size: 29px;
	}
	.container {
		padding: 0 13px;
		margin: 25px auto;
	}
	.info-grid {
		grid-template-columns: 1fr;
		gap: 20px;
	}
	.card {
		padding: 19px;
	}
}
</style>

</head>

<body>

	<!-- NAVBAR -->

	<nav class="navbar">

		<a href="<%= context %>/index.jsp" class="logo"> Foodify </a>

		<div class="nav-links">

			<a href="<%= context %>/restaurants" class="nav-link">
				Restaurants </a> <a href="<%= context %>/my-orders" class="nav-link">
				My Orders </a> <a href="<%= context %>/profile" class="nav-link"> My
				Profile </a> <a href="<%= context %>/help.jsp" class="nav-link">
				Help </a>

		</div>

	</nav>


	<!-- HERO -->

	<section class="hero">

		<small>YOUR FOOD JOURNEY</small>

		<h1>Order Details</h1>

		<p>Here is the complete summary of your order.</p>

	</section>


	<div class="container">

		<!-- ORDER INFORMATION -->

		<div class="card">

			<h2>Order Information</h2>

			<div class="info-grid">

				<div>
					<div class="info-label">Order ID</div>

					<div class="info-value">
						#<%= order.getOrderId() %>
					</div>
				</div>

				<div>
					<div class="info-label">Order Date</div>

					<div class="info-value">
						<%= escapeHtml(orderDate) %>
					</div>
				</div>

				<div>
					<div class="info-label">Restaurant</div>

					<div class="info-value">
						<%= escapeHtml(order.getRestaurantName()) %>
					</div>
				</div>

				<div>
					<div class="info-label">Order Status</div>

					<span class="status <%= escapeHtml(statusClass) %>"> <%= escapeHtml(status) %>
					</span>
				</div>

			</div>

		</div>


		<!-- FOOD ITEMS -->

		<div class="card">

			<h2>Food Items</h2>

			<div class="table-wrapper">

				<table>

					<thead>

						<tr>
							<th>Food Item</th>
							<th>Quantity</th>
							<th>Unit Price</th>
							<th class="right">Total</th>
						</tr>

					</thead>

					<tbody>

						<% if (items != null && !items.isEmpty()) {

                    for (OrderItem item : items) { %>

						<tr>

							<td><%= escapeHtml(item.getItemName()) %></td>

							<td><%= item.getQuantity() %></td>

							<td>₹<%= String.format(Locale.US, "%.2f", item.getPrice()) %>
							</td>

							<td class="right item-total">₹<%= String.format(Locale.US, "%.2f",
                                item.getPrice() * item.getQuantity()) %>

							</td>

						</tr>

						<%  }

                } else { %>

						<tr>
							<td colspan="4">No food items available.</td>
						</tr>

						<% } %>

					</tbody>

				</table>

			</div>

		</div>


		<!-- DELIVERY INFORMATION -->

		<div class="card">

			<h2>Delivery Information</h2>

			<div class="info-grid">

				<div>

					<div class="info-label">Delivery Address</div>

					<div class="info-value">
						<%= escapeHtml(order.getDeliveryAddress()) %>
					</div>

				</div>

				<div>

					<div class="info-label">Payment Method</div>

					<div class="info-value">
						<%= escapeHtml(order.getPaymentMethod()) %>
					</div>

				</div>

			</div>

		</div>


		<!-- BILL SUMMARY -->

		<div class="card">

			<h2>Bill Summary</h2>

			<div class="bill-row">

				<span>Item Subtotal</span> <strong> ₹<%= String.format(Locale.US, "%.2f", subtotal) %>
				</strong>

			</div>

			<div class="bill-row">

				<span>Delivery Charge</span> <strong> ₹<%= String.format(Locale.US, "%.2f", deliveryCharge) %>
				</strong>

			</div>

			<div class="bill-row">

				<span>GST (5%)</span> <strong> ₹<%= String.format(Locale.US, "%.2f", gst) %>
				</strong>

			</div>

			<div class="bill-row grand-total">

				<span>Grand Total</span> <span> ₹<%= String.format(Locale.US, "%.2f", total) %>
				</span>

			</div>

		</div>


		<a class="back-button" href="<%= context %>/my-orders"> ← Back to
			My Orders </a>

	</div>


	<!-- FOOTER -->

	<footer class="footer"> © 2026 Foodify. Discover good food.
		Celebrate every bite. </footer>

</body>
</html>
