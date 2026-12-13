
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
String context = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Help & Support | Foodify</title>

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
	padding: 18px 8%;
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
	gap: 24px;
	align-items: center;
}

.nav-links a {
	text-decoration: none;
	color: #355c4e;
	font-size: 14px;
	font-weight: 650;
	transition: color 0.2s;
}

.nav-links a:hover {
	color: #729b7d;
}

/* Hero */
.hero {
	background: linear-gradient(120deg, #102f28, #245d49);
	color: white;
	text-align: center;
	padding: 72px 20px;
}

.hero h1 {
	font-size: 38px;
	margin-bottom: 13px;
}

.hero p {
	color: #dce9df;
	font-size: 15px;
	line-height: 1.7;
}

/* Main Container */
.container {
	max-width: 1050px;
	margin: 48px auto;
	padding: 0 22px;
}

.section-title {
	font-size: 25px;
	margin-bottom: 24px;
	color: #173f35;
}

/* Help Cards */
.help-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 22px;
	margin-bottom: 52px;
}

.help-card {
	background: #ffffff;
	padding: 28px 24px;
	border-radius: 14px;
	border: 1px solid #e7eee8;
	box-shadow: 0 5px 20px rgba(20, 55, 40, 0.04);
	transition: transform 0.2s, box-shadow 0.2s;
}

.help-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 10px 25px rgba(20, 55, 40, 0.09);
}

.help-card .icon {
	font-size: 31px;
	margin-bottom: 17px;
}

.help-card h3 {
	font-size: 17px;
	margin-bottom: 11px;
	color: #173f35;
}

.help-card p {
	font-size: 13px;
	color: #68796f;
	line-height: 1.8;
}

/* FAQ */
.faq-item {
	background: #ffffff;
	padding: 23px 25px;
	border-radius: 12px;
	margin-bottom: 15px;
	border: 1px solid #e7eee8;
	box-shadow: 0 3px 12px rgba(20, 55, 40, 0.03);
}

.faq-item h3 {
	font-size: 15px;
	margin-bottom: 10px;
	color: #245d49;
}

.faq-item p {
	color: #68796f;
	font-size: 14px;
	line-height: 1.8;
}

/* Contact Box */
.contact-box {
	margin-top: 42px;
	padding: 38px 25px;
	background: #eaf1eb;
	border: 1px solid #dce8dd;
	border-radius: 16px;
	text-align: center;
}

.contact-box h2 {
	color: #173f35;
	margin-bottom: 13px;
	font-size: 23px;
}

.contact-box p {
	color: #617469;
	font-size: 14px;
	line-height: 1.9;
}

.back-link {
	display: inline-block;
	margin-top: 23px;
	background: #173f35;
	color: white;
	padding: 13px 27px;
	border-radius: 7px;
	text-decoration: none;
	font-weight: 700;
	font-size: 14px;
	transition: background 0.2s;
}

.back-link:hover {
	background: #245d49;
}

/* Footer */
.footer {
	margin-top: 65px;
	background: #102f28;
	color: #e2ebe4;
	text-align: center;
	padding: 26px 15px;
	font-size: 13px;
}

/* Responsive */
@media ( max-width : 750px) {
	.navbar {
		flex-direction: column;
		gap: 17px;
		padding: 18px 5%;
	}
	.nav-links {
		flex-wrap: wrap;
		justify-content: center;
		gap: 15px;
	}
	.hero {
		padding: 55px 18px;
	}
	.hero h1 {
		font-size: 29px;
	}
	.help-grid {
		grid-template-columns: 1fr;
	}
	.container {
		margin: 35px auto;
	}
	.contact-box {
		padding: 28px 20px;
	}
}
</style>
</head>

<body>

	<!-- Navbar -->
	<nav class="navbar">

		<a href="<%= context %>/restaurants" class="logo"> Foodify </a>

		<div class="nav-links">
			<a href="<%= context %>/restaurants">Home</a> <a
				href="<%= context %>/my-orders">My Orders</a> <a
				href="<%= context %>/profile">My Profile</a> <a
				href="<%= context %>/help.jsp">Help</a>
		</div>

	</nav>

	<!-- Hero Section -->
	<section class="hero">

		<h1>How Can We Help You?</h1>

		<p>Find answers to common questions and get the support you need
			for your Foodify experience.</p>

	</section>

	<!-- Main Content -->
	<div class="container">

		<h2 class="section-title">How Can We Assist You?</h2>

		<!-- Help Cards -->
		<div class="help-grid">

			<div class="help-card">

				<div class="icon">🍽️</div>

				<h3>Placing an Order</h3>

				<p>Choose a restaurant, select your favourite food items, add
					them to your cart and proceed to checkout.</p>

			</div>

			<div class="help-card">

				<div class="icon">📦</div>

				<h3>Track Your Order</h3>

				<p>Visit My Orders to view your order details and check its
					current status.</p>

			</div>

			<div class="help-card">

				<div class="icon">💳</div>

				<h3>Payment Help</h3>

				<p>Select your preferred payment option during checkout.
					Payments are currently demonstration-only.</p>

			</div>

		</div>

		<!-- Frequently Asked Questions -->
		<h2 class="section-title">Frequently Asked Questions</h2>

		<div class="faq-item">

			<h3>1. How do I place an order?</h3>

			<p>Open Restaurants, choose a restaurant, select menu items, add
				them to your cart and complete checkout.</p>

		</div>

		<div class="faq-item">

			<h3>2. Where can I see my orders?</h3>

			<p>Log in to your account and open My Orders to see your previous
				orders and their details.</p>

		</div>

		<div class="faq-item">

			<h3>3. Can I cancel my order?</h3>

			<p>You can cancel an order when its current status permits
				cancellation. Open My Orders and use the Cancel option if available.
			</p>

		</div>

		<div class="faq-item">

			<h3>4. How can I update my profile?</h3>

			<p>Open My Profile, select Edit Profile, update your information
				and save your changes.</p>

		</div>

		<div class="faq-item">

			<h3>5. Can I save my favourite restaurants?</h3>

			<p>Yes. Use the favourite option on a restaurant card and visit
				My Favourites to see your saved restaurants.</p>

		</div>

		<div class="faq-item">

			<h3>6. Does Foodify support real online payments?</h3>

			<p>No. This project currently demonstrates checkout and payment
				method selection. It does not process real payments.</p>

		</div>

		<!-- Contact Section -->
		<div class="contact-box">

			<h2>Still Need Help? 💬</h2>

			<p>
				Thank you for using Foodify!<br> For this project
				demonstration, please contact the project administrator.
			</p>

			<a href="<%= context %>/restaurants" class="back-link"> Back to
				Home </a>

		</div>

	</div>

	<!-- Footer -->
	<footer class="footer"> © 2026 Foodify. Discover good food.
		Celebrate every bite. </footer>

</body>
</html>
