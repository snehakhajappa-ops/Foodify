
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foodify.model.Cart"%>
<%@ page import="java.util.Locale"%>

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
    Cart cart = (Cart) session.getAttribute("cart");

    if (cart == null || cart.isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/cart");
        return;
    }

    double subtotal = cart.getTotalAmount();
    double deliveryCharge = 30.0;
    double gst = Math.round(subtotal * 0.05 * 100.0) / 100.0;
    double finalTotal = subtotal + deliveryCharge + gst;

    String context = request.getContextPath();

    String errorMessage = (String) request.getAttribute("errorMessage");
    String deliveryAddress = (String) request.getAttribute("deliveryAddress");
    String selectedPayment = (String) request.getAttribute("paymentMethod");

    if (deliveryAddress == null) deliveryAddress = "";
    if (selectedPayment == null) selectedPayment = "";
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Checkout | Foodify</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #F6F8F6;
	color: #193D30;
}

a {
	text-decoration: none;
	color: inherit;
}

/* NAVBAR */
.navbar {
	min-height: 76px;
	padding: 14px 8%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	background: #FFFFFF;
	border-bottom: 1px solid #E7EDE8;
}

.logo {
	font-size: 29px;
	font-weight: 800;
	letter-spacing: -1px;
	color: #174B38;
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 25px;
}

.nav-link {
	color: #40594B;
	font-weight: 600;
	font-size: 14px;
	transition: 0.2s;
}

.nav-link:hover {
	color: #174B38;
}

.cart-link {
	background: #174B38;
	color: white;
	padding: 11px 19px;
	border-radius: 25px;
}

.cart-link:hover {
	background: #103729;
	color: white;
}

/* HERO */
.hero {
	background: linear-gradient(120deg, #103729, #1D5941);
	color: white;
	padding: 55px 8%;
}

.hero small {
	color: #BFD8C7;
	letter-spacing: 3px;
	font-weight: 700;
	font-size: 12px;
}

.hero h1 {
	font-size: clamp(32px, 5vw, 46px);
	margin: 14px 0 10px;
}

.hero p {
	color: #DCE9DF;
	font-size: 15px;
}

/* MAIN CONTAINER */
.checkout-container {
	max-width: 1150px;
	margin: 45px auto 75px;
	padding: 0 22px;
	display: grid;
	grid-template-columns: 1.35fr 0.85fr;
	gap: 28px;
	align-items: start;
}

/* CARDS */
.checkout-card, .summary-card {
	background: white;
	padding: 32px;
	border-radius: 18px;
	border: 1px solid #E8EEE9;
	box-shadow: 0 6px 25px rgba(23, 75, 56, 0.06);
}

.section-tag {
	color: #527D63;
	font-size: 12px;
	font-weight: 800;
	letter-spacing: 2px;
	margin-bottom: 9px;
}

h2 {
	font-size: 25px;
	margin-bottom: 24px;
	color: #193D30;
}

/* FORM */
.field-label {
	display: block;
	margin: 21px 0 9px;
	font-weight: 700;
	font-size: 14px;
	color: #294B3A;
}

textarea, select {
	width: 100%;
	padding: 15px;
	border: 1px solid #DCE7DE;
	border-radius: 10px;
	font-family: inherit;
	font-size: 15px;
	background: #FAFCFA;
	color: #193D30;
	outline: none;
	transition: 0.2s;
}

textarea {
	resize: vertical;
	min-height: 125px;
}

textarea:focus, select:focus {
	border-color: #174B38;
	box-shadow: 0 0 0 3px rgba(23, 75, 56, 0.09);
	background: white;
}

textarea::placeholder {
	color: #9AA69C;
}

select {
	cursor: pointer;
}

/* ERROR MESSAGE */
.error {
	background: #FFF1EF;
	color: #A04444;
	border: 1px solid #F0D3CF;
	padding: 14px;
	border-radius: 10px;
	margin-bottom: 20px;
	font-size: 14px;
	line-height: 1.5;
}

/* PLACE ORDER BUTTON */
.place-order {
	width: 100%;
	padding: 16px;
	margin-top: 28px;
	background: #174B38;
	color: white;
	border: none;
	border-radius: 30px;
	font-size: 16px;
	font-weight: 750;
	cursor: pointer;
	transition: 0.25s;
}

.place-order:hover {
	background: #103729;
	transform: translateY(-2px);
}

/* BACK LINK */
.back-link {
	display: inline-block;
	margin-top: 22px;
	color: #527D63;
	font-weight: 700;
	font-size: 14px;
	transition: 0.2s;
}

.back-link:hover {
	color: #174B38;
}

/* ORDER SUMMARY */
.summary-card {
	position: sticky;
	top: 25px;
}

.summary-heading {
	display: flex;
	align-items: center;
	gap: 13px;
	margin-bottom: 25px;
}

.summary-icon {
	width: 46px;
	height: 46px;
	background: #EAF3ED;
	border-radius: 12px;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 22px;
}

.summary-heading h2 {
	margin: 0;
	font-size: 23px;
}

.summary-row {
	display: flex;
	justify-content: space-between;
	gap: 12px;
	margin: 20px 0;
	color: #758278;
	font-size: 14px;
}

.summary-row strong {
	color: #193D30;
}

.summary-total {
	display: flex;
	justify-content: space-between;
	gap: 10px;
	border-top: 1px solid #E1EAE3;
	padding-top: 22px;
	margin-top: 25px;
	font-size: 20px;
	font-weight: 800;
	color: #174B38;
}

.summary-total span:last-child {
	color: #174B38;
}

.summary-note {
	background: #EAF3ED;
	padding: 16px;
	border-radius: 11px;
	margin-top: 25px;
	color: #52705D;
	font-size: 12px;
	line-height: 1.7;
}

.summary-note strong {
	display: block;
	margin-bottom: 5px;
	color: #174B38;
	font-size: 13px;
}

/* CHECKOUT STEPS */
.checkout-steps {
	display: flex;
	align-items: center;
	gap: 10px;
	margin-bottom: 25px;
	flex-wrap: wrap;
}

.step {
	display: flex;
	align-items: center;
	gap: 7px;
	font-size: 12px;
	font-weight: 700;
	color: #8B978E;
}

.step-number {
	width: 25px;
	height: 25px;
	display: flex;
	justify-content: center;
	align-items: center;
	border-radius: 50%;
	background: #EAF3ED;
	color: #527D63;
}

.step.active {
	color: #174B38;
}

.step.active .step-number {
	background: #174B38;
	color: white;
}

.step-line {
	width: 25px;
	height: 1px;
	background: #DCE7DE;
}

/* FOOTER */
.footer {
	background: #103729;
	color: #DCE9DF;
	padding: 27px 8%;
	text-align: center;
	font-size: 13px;
}

/* RESPONSIVE */
@media ( max-width : 850px) {
	.checkout-container {
		grid-template-columns: 1fr;
		margin: 30px auto 55px;
	}
	.summary-card {
		position: static;
	}
}

@media ( max-width : 600px) {
	.navbar {
		padding: 16px 5%;
		flex-direction: column;
		gap: 16px;
	}
	.nav-links {
		flex-wrap: wrap;
		justify-content: center;
		gap: 13px;
	}
	.hero {
		padding: 40px 6%;
	}
	.checkout-container {
		padding: 0 13px;
	}
	.checkout-card, .summary-card {
		padding: 22px;
	}
	.summary-heading h2 {
		font-size: 21px;
	}
}
</style>

</head>

<body>

	<!-- NAVBAR -->

	<nav class="navbar">

		<a href="<%= context %>/index.jsp" class="logo"> Foodify </a>

		<div class="nav-links">

			<a href="<%= context %>/cart" class="nav-link cart-link"> ← My
				Cart </a> <a href="<%= context %>/restaurants" class="nav-link">
				Restaurants </a> <a href="<%= context %>/my-orders" class="nav-link">
				My Orders </a> <a href="<%= context %>/profile" class="nav-link"> My
				Profile </a> <a href="<%= context %>/help.jsp" class="nav-link">
				Help </a>

		</div>

	</nav>

	<!-- HERO -->

	<section class="hero">

		<small>FINAL STEP</small>

		<h1>Complete Your Order</h1>

		<p>Good food is on its way. Confirm your delivery details below.</p>

	</section>

	<!-- CHECKOUT CONTENT -->

	<div class="checkout-container">

		<!-- DELIVERY INFORMATION -->

		<div class="checkout-card">

			<div class="checkout-steps">

				<div class="step">
					<span class="step-number">✓</span> Cart
				</div>

				<span class="step-line"></span>

				<div class="step active">
					<span class="step-number">2</span> Delivery
				</div>

				<span class="step-line"></span>

				<div class="step">
					<span class="step-number">3</span> Confirmation
				</div>

			</div>

			<div class="section-tag">DELIVERY INFORMATION</div>

			<h2>Where should we deliver?</h2>

			<% if (errorMessage != null) { %>

			<div class="error">
				<%= escapeHtml(errorMessage) %>
			</div>

			<% } %>

			<form action="<%= context %>/checkout" method="post">

				<label class="field-label" for="deliveryAddress"> Complete
					Delivery Address </label>

				<textarea id="deliveryAddress" name="deliveryAddress" rows="5"
					maxlength="500"
					placeholder="House / Flat No., Street, Area, City, PIN Code"
					required><%= escapeHtml(deliveryAddress) %></textarea>

				<label class="field-label" for="paymentMethod"> Choose
					Payment Method </label> <select id="paymentMethod" name="paymentMethod"
					required>

					<option value="" <%= selectedPayment.isEmpty() ? "selected" : "" %>>
						Select Payment Method</option>

					<option value="COD"
						<%= "COD".equals(selectedPayment) ? "selected" : "" %>>
						Cash on Delivery</option>

					<option value="UPI"
						<%= "UPI".equals(selectedPayment) ? "selected" : "" %>>
						UPI</option>

					<option value="Card"
						<%= "Card".equals(selectedPayment) ? "selected" : "" %>>
						Debit / Credit Card</option>

				</select>

				<button type="submit" class="place-order">
					Place Order · ₹<%= String.format(Locale.US, "%.2f", finalTotal) %>
				</button>

			</form>

			<a href="<%= context %>/cart" class="back-link"> ← Back to
				Shopping Cart </a>

		</div>

		<!-- ORDER SUMMARY -->

		<div class="summary-card">

			<div class="summary-heading">

				<div class="summary-icon">🛍️</div>

				<h2>Order Summary</h2>

			</div>

			<div class="summary-row">

				<span>Food Subtotal</span> <strong> ₹<%= String.format(Locale.US, "%.2f", subtotal) %>
				</strong>

			</div>

			<div class="summary-row">

				<span>Delivery Charge</span> <strong> ₹<%= String.format(Locale.US, "%.2f", deliveryCharge) %>
				</strong>

			</div>

			<div class="summary-row">

				<span>GST (5%)</span> <strong> ₹<%= String.format(Locale.US, "%.2f", gst) %>
				</strong>

			</div>

			<div class="summary-total">

				<span>Grand Total</span> <span> ₹<%= String.format(Locale.US, "%.2f", finalTotal) %>
				</span>

			</div>

			<div class="summary-note">

				<strong>✓ Order Information</strong> Delivery and GST are
				demonstration charges. The server calculates the final order amount
				during checkout. Online UPI and card payments are demo selections
				only.

			</div>

		</div>

	</div>

	<!-- FOOTER -->

	<footer class="footer"> © 2026 Foodify. Discover good food.
		Celebrate every bite. </footer>

</body>
</html>
