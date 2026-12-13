
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.Set"%>
<%@ page import="java.util.Locale"%>
<%@ page import="com.foodify.model.Order"%>
<%@ page import="com.foodify.model.OrderItem"%>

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
List<Order> orders =
    (List<Order>) request.getAttribute("orders");

Set<Integer> reviewedOrderIds =
    (Set<Integer>) request.getAttribute("reviewedOrderIds");

String context = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Foodify - My Orders</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f5f8f5;
	color: #26372d;
}

/* Navbar */
.navbar {
	background: white;
	padding: 18px 8%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 1px solid #e8eee8;
}

.logo {
	font-size: 29px;
	font-weight: 800;
	color: #173f2b;
	text-decoration: none;
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 25px;
}

.nav-link {
	color: #405b49;
	text-decoration: none;
	font-weight: 600;
	font-size: 14px;
}

.nav-link:hover {
	color: #267346;
}

/* Hero */
.hero {
	background: linear-gradient(120deg, #173f2b, #285e40);
	color: white;
	padding: 48px 8%;
}

.hero small {
	color: #c6dfc9;
	font-weight: 750;
	letter-spacing: 3px;
	font-size: 11px;
}

.hero h1 {
	font-size: 38px;
	margin: 12px 0;
}

.hero p {
	color: #dce9de;
	font-size: 15px;
	line-height: 1.6;
}

/* Main */
.container {
	max-width: 1150px;
	margin: 40px auto;
	padding: 0 20px;
}

.page-heading {
	margin-bottom: 25px;
}

.page-heading h2 {
	font-size: 24px;
	color: #173f2b;
}

.page-heading p {
	margin-top: 7px;
	color: #7c8980;
	font-size: 14px;
}

/* Order card */
.order-card {
	background: white;
	padding: 28px;
	margin-bottom: 25px;
	border-radius: 16px;
	box-shadow: 0 6px 25px rgba(23, 63, 43, 0.06);
	border: 1px solid #e8eee8;
}

.order-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	padding-bottom: 20px;
	border-bottom: 1px solid #edf1ed;
}

.order-number {
	font-size: 21px;
	font-weight: 800;
	color: #173f2b;
}

.order-caption {
	color: #89958c;
	font-size: 12px;
	margin-top: 5px;
}

.header-actions {
	display: flex;
	align-items: center;
	flex-wrap: wrap;
	gap: 10px;
}

/* Status */
.status {
	display: inline-block;
	padding: 8px 15px;
	border-radius: 20px;
	background: #e8f3e9;
	color: #267044;
	font-size: 12px;
	font-weight: 750;
	text-transform: capitalize;
}

.status.pending {
	background: #f3f0df;
	color: #85702e;
}

.status.preparing {
	background: #eaf0f5;
	color: #42617c;
}

.status.cancelled {
	background: #f9eaea;
	color: #a74444;
}

.status.delivered {
	background: #e3f2e7;
	color: #267044;
}

.status.out-for-delivery {
	background: #e8f0e9;
	color: #315e40;
}

/* Buttons */
.details-button {
	display: inline-block;
	background: #205b39;
	color: white;
	text-decoration: none;
	padding: 10px 17px;
	border-radius: 8px;
	font-size: 13px;
	font-weight: 700;
}

.details-button:hover {
	background: #143e27;
}

/* Order information */
.order-details {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
	gap: 23px;
	padding: 25px 0;
}

.detail label {
	display: block;
	color: #89958c;
	font-size: 12px;
	margin-bottom: 8px;
}

.detail p {
	font-weight: 650;
	font-size: 14px;
	color: #344c3b;
	overflow-wrap: anywhere;
	line-height: 1.5;
}

/* Sections */
.tracking, .review-section {
	margin-top: 16px;
	padding: 23px;
	background: #f8faf8;
	border: 1px solid #e8eee8;
	border-radius: 12px;
}

.section-heading {
	font-size: 17px;
	color: #173f2b;
	margin-bottom: 19px;
}

/* Food table */
.food-table-wrapper {
	overflow-x: auto;
}

.food-table {
	width: 100%;
	border-collapse: collapse;
	min-width: 480px;
}

.food-table th {
	background: #edf4ee;
	color: #244c32;
	text-align: left;
	padding: 13px;
	font-size: 13px;
}

.food-table td {
	padding: 14px 13px;
	border-bottom: 1px solid #e8eee8;
	font-size: 13px;
	color: #46564b;
}

.food-table .item-total {
	font-weight: 750;
	color: #205b39;
}

/* Progress */
.progress {
	display: flex;
	justify-content: space-between;
	position: relative;
	gap: 5px;
}

.progress::before {
	content: "";
	position: absolute;
	height: 4px;
	background: #dce6dd;
	top: 13px;
	left: 8%;
	right: 8%;
}

.step {
	position: relative;
	z-index: 1;
	text-align: center;
	flex: 1;
	font-size: 11px;
	color: #89958c;
}

.circle {
	width: 28px;
	height: 28px;
	margin: 0 auto 10px;
	border-radius: 50%;
	background: #dce6dd;
	border: 4px solid #f8faf8;
}

.step.completed {
	color: #205b39;
	font-weight: 750;
}

.step.completed .circle {
	background: #2d8050;
}

/* Cancellation */
.cancel-section {
	margin-top: 20px;
	text-align: right;
}

.cancel-btn {
	background: #a94444;
	color: white;
	border: none;
	padding: 11px 20px;
	border-radius: 8px;
	cursor: pointer;
	font-weight: 700;
	font-size: 13px;
}

.cancel-btn:hover {
	background: #873535;
}

.cancelled-message {
	margin-top: 18px;
	padding: 15px;
	background: #f9eaea;
	color: #a74444;
	border-radius: 9px;
	font-weight: 650;
	font-size: 14px;
}

/* Review */
.review-section h3 {
	margin-bottom: 9px;
	font-size: 18px;
	color: #173f2b;
}

.review-section p {
	margin-bottom: 18px;
	color: #7c8980;
	font-size: 13px;
}

.review-section label {
	display: block;
	margin: 14px 0 8px;
	font-weight: 650;
	font-size: 13px;
	color: #344c3b;
}

.review-section select, .review-section textarea {
	width: 100%;
	padding: 13px;
	border: 1px solid #dce5dd;
	border-radius: 8px;
	font-family: inherit;
	font-size: 14px;
	background: white;
	color: #26372d;
}

.review-section textarea {
	resize: vertical;
}

.review-section select:focus, .review-section textarea:focus {
	outline: none;
	border-color: #397b50;
}

.review-section button {
	margin-top: 16px;
	padding: 12px 22px;
	background: #205b39;
	color: white;
	border: none;
	border-radius: 8px;
	cursor: pointer;
	font-weight: 700;
}

.review-section button:hover {
	background: #143e27;
}

.reviewed-message {
	margin-top: 20px;
	padding: 15px;
	background: #e8f3e9;
	color: #267044;
	border-radius: 9px;
	font-weight: 650;
	font-size: 14px;
}

/* Empty state */
.empty {
	background: white;
	text-align: center;
	padding: 65px 20px;
	border-radius: 16px;
	box-shadow: 0 6px 25px rgba(23, 63, 43, 0.05);
	border: 1px solid #e8eee8;
}

.empty-icon {
	font-size: 45px;
	margin-bottom: 16px;
}

.empty h2 {
	font-size: 24px;
	margin-bottom: 10px;
	color: #173f2b;
}

.empty p {
	color: #7c8980;
	font-size: 14px;
}

.shop-btn {
	display: inline-block;
	margin-top: 22px;
	background: #205b39;
	color: white;
	padding: 13px 24px;
	border-radius: 8px;
	text-decoration: none;
	font-weight: 700;
	font-size: 14px;
}

.shop-btn:hover {
	background: #143e27;
}

/* Footer */
.footer {
	margin-top: 45px;
	background: #173f2b;
	color: #dce9de;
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
	.order-card {
		padding: 18px;
	}
	.tracking, .review-section {
		padding: 15px;
	}
	.header-actions {
		width: 100%;
	}
	.progress {
		gap: 0;
	}
	.step {
		font-size: 9px;
	}
	.circle {
		width: 24px;
		height: 24px;
	}
	.progress::before {
		top: 11px;
	}
}
</style>
</head>

<body>

	<nav class="navbar">

		<a href="<%= context %>/restaurants" class="logo"> Foodify </a>

		<div class="nav-links">

			<a href="<%= context %>/restaurants" class="nav-link">
				Restaurants </a> <a href="<%= context %>/my-favorites" class="nav-link">
				My Favourites </a> <a href="<%= context %>/profile" class="nav-link">
				My Profile </a> <a href="<%= context %>/help.jsp" class="nav-link">
				Help </a>

		</div>

	</nav>

	<section class="hero">
		<small>YOUR FOOD JOURNEY</small>
		<h1>My Orders</h1>
		<p>Track your orders and follow every step until delivery.</p>
	</section>

	<div class="container">

		<% if (orders != null && !orders.isEmpty()) { %>

		<div class="page-heading">
			<h2>Your Order History</h2>
			<p>View your purchases, track deliveries and share your
				experience.</p>
		</div>

		<% for (Order order : orders) {

        String status = order.getOrderStatus();
        if (status == null) status = "pending";

        int progress = 0;

        if ("confirmed".equalsIgnoreCase(status)) {
            progress = 1;
        } else if ("preparing".equalsIgnoreCase(status)) {
            progress = 2;
        } else if ("out for delivery".equalsIgnoreCase(status)) {
            progress = 3;
        } else if ("delivered".equalsIgnoreCase(status)) {
            progress = 4;
        }

        boolean cancelled =
            "cancelled".equalsIgnoreCase(status);

        boolean canCancel =
            "pending".equalsIgnoreCase(status) ||
            "confirmed".equalsIgnoreCase(status);

        boolean alreadyReviewed =
            reviewedOrderIds != null &&
            reviewedOrderIds.contains(order.getOrderId());

        String statusClass = status.toLowerCase(Locale.ROOT)
            .replace(" ", "-");
    %>

		<div class="order-card">

			<div class="order-header">

				<div>
					<div class="order-number">
						Order #<%= order.getOrderId() %>
					</div>
					<div class="order-caption">Foodify order summary</div>
				</div>

				<div class="header-actions">

					<span class="status <%= escapeHtml(statusClass) %>"> <%= escapeHtml(status) %>
					</span> <a class="details-button"
						href="<%= context %>/order-details?orderId=<%= order.getOrderId() %>">
						View Details </a>

				</div>
			</div>

			<div class="order-details">

				<div class="detail">
					<label>Restaurant</label>
					<p><%= escapeHtml(order.getRestaurantName()) %></p>
				</div>

				<div class="detail">
					<label>Total Amount</label>
					<p>
						₹<%= String.format(Locale.US, "%.2f", order.getTotalAmount()) %></p>
				</div>

				<div class="detail">
					<label>Payment Method</label>
					<p><%= escapeHtml(order.getPaymentMethod()) %></p>
				</div>

				<div class="detail">
					<label>Order Date</label>
					<p><%= order.getOrderDate() %></p>
				</div>

				<div class="detail">
					<label>Delivery Address</label>
					<p><%= escapeHtml(order.getDeliveryAddress()) %></p>
				</div>

			</div>

			<div class="tracking">

				<h3 class="section-heading">🍽️ Your Food Items</h3>

				<%
            List<OrderItem> orderItems = order.getOrderItems();

            if (orderItems != null && !orderItems.isEmpty()) {
            %>

				<div class="food-table-wrapper">

					<table class="food-table">

						<thead>
							<tr>
								<th>Food Item</th>
								<th>Quantity</th>
								<th>Unit Price</th>
								<th>Item Total</th>
							</tr>
						</thead>

						<tbody>

							<% for (OrderItem item : orderItems) { %>

							<tr>
								<td><%= escapeHtml(item.getItemName()) %></td>
								<td><%= item.getQuantity() %></td>
								<td>₹<%= String.format(Locale.US, "%.2f", item.getPrice()) %></td>
								<td class="item-total">₹<%= String.format(Locale.US, "%.2f",
                                        item.getPrice() * item.getQuantity()) %>
								</td>
							</tr>

							<% } %>

						</tbody>

					</table>

				</div>

				<% } else { %>

				<p>No food item details available for this order.</p>

				<% } %>

			</div>

			<% if (cancelled) { %>

			<div class="cancelled-message">This order has been cancelled.</div>

			<% } else { %>

			<div class="tracking">

				<h3 class="section-heading">Delivery Progress</h3>

				<div class="progress">

					<div class="step completed">
						<div class="circle"></div>
						Order Placed
					</div>

					<div class="step <%= progress >= 1 ? "completed" : "" %>">
						<div class="circle"></div>
						Confirmed
					</div>

					<div class="step <%= progress >= 2 ? "completed" : "" %>">
						<div class="circle"></div>
						Preparing
					</div>

					<div class="step <%= progress >= 3 ? "completed" : "" %>">
						<div class="circle"></div>
						Out for Delivery
					</div>

					<div class="step <%= progress >= 4 ? "completed" : "" %>">
						<div class="circle"></div>
						Delivered
					</div>

				</div>

			</div>

			<% } %>

			<% if (canCancel) { %>

			<div class="cancel-section">

				<form action="<%= context %>/cancel-order" method="post"
					onsubmit="return confirm('Are you sure you want to cancel this order?');">

					<input type="hidden" name="orderId"
						value="<%= order.getOrderId() %>">

					<button type="submit" class="cancel-btn">Cancel Order</button>

				</form>

			</div>

			<% } %>

			<% if ("delivered".equalsIgnoreCase(status)) { %>

			<% if (!alreadyReviewed) { %>

			<div class="review-section">

				<h3>⭐ Rate Your Experience</h3>

				<p>How was your food and delivery experience?</p>

				<form action="<%= context %>/submit-review" method="post">

					<input type="hidden" name="orderId"
						value="<%= order.getOrderId() %>"> <label>Your
						Rating</label> <select name="rating" required>
						<option value="">Select Rating</option>
						<option value="5">⭐⭐⭐⭐⭐ Excellent</option>
						<option value="4">⭐⭐⭐⭐ Very Good</option>
						<option value="3">⭐⭐⭐ Good</option>
						<option value="2">⭐⭐ Fair</option>
						<option value="1">⭐ Poor</option>
					</select> <label>Write Your Review</label>

					<textarea name="reviewText" maxlength="500" rows="4"
						placeholder="Share your experience..." required></textarea>

					<button type="submit">Submit Review</button>

				</form>

			</div>

			<% } else { %>

			<div class="reviewed-message">✓ You have already reviewed this
				order. Thank you!</div>

			<% } %>

			<% } %>

		</div>

		<% } %>

		<% } else { %>

		<div class="empty">

			<div class="empty-icon">🛍️</div>

			<h2>No orders yet!</h2>

			<p>Your delicious food orders will appear here.</p>

			<a href="<%= context %>/restaurants" class="shop-btn"> Explore
				Restaurants </a>

		</div>

		<% } %>

	</div>

	<footer class="footer"> © 2026 Foodify. Discover good food.
		Celebrate every bite. </footer>

</body>
</html>
