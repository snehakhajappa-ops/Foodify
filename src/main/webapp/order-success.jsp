
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Foodify - Order Successful</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Arial, sans-serif;
}

body {
	background: #F6F8F6;
	color: #26372D;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
}

a {
	text-decoration: none;
}

/* NAVBAR */
.navbar {
	background: #FFFFFF;
	padding: 18px 8%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 1px solid #E7EDE8;
	box-shadow: 0 3px 15px rgba(20, 55, 37, 0.04);
}

.logo {
	color: #174B38;
	font-size: 29px;
	font-weight: 850;
	letter-spacing: -1px;
}

.logo span {
	color: #72977D;
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 28px;
}

.nav-links a {
	color: #40594B;
	font-size: 14px;
	font-weight: 600;
	transition: 0.2s;
}

.nav-links a:hover {
	color: #174B38;
}

/* SUCCESS CONTAINER */
.success-container {
	flex: 1;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 55px 20px;
}

.success-card {
	background: #FFFFFF;
	width: 100%;
	max-width: 650px;
	text-align: center;
	padding: 55px 40px;
	border-radius: 18px;
	border: 1px solid #E7EDE8;
	box-shadow: 0 8px 35px rgba(25, 65, 42, 0.07);
}

/* SUCCESS ICON */
.success-icon {
	width: 90px;
	height: 90px;
	margin: 0 auto 25px;
	background: #EAF3ED;
	color: #174B38;
	border-radius: 50%;
	display: flex;
	justify-content: center;
	align-items: center;
	font-size: 48px;
	font-weight: bold;
}

/* CONTENT */
.success-card h1 {
	color: #103729;
	font-size: 30px;
	margin-bottom: 15px;
}

.success-card h2 {
	color: #38754E;
	font-size: 19px;
	font-weight: 600;
	margin-bottom: 15px;
}

.success-card p {
	color: #718078;
	font-size: 15px;
	line-height: 1.7;
	margin-bottom: 25px;
}

/* SUCCESS NOTE */
.success-note {
	background: #F1F7F1;
	border: 1px solid #DCE9DF;
	padding: 17px;
	border-radius: 10px;
	color: #42664D;
	font-size: 14px;
	line-height: 1.7;
	margin-bottom: 30px;
}

/* BUTTONS */
.actions {
	display: flex;
	justify-content: center;
	gap: 14px;
	flex-wrap: wrap;
}

.btn {
	display: inline-block;
	padding: 14px 25px;
	border-radius: 8px;
	font-size: 14px;
	font-weight: 700;
	transition: 0.2s;
}

.primary-btn {
	background: #174B38;
	color: #FFFFFF;
}

.primary-btn:hover {
	background: #103729;
	transform: translateY(-2px);
}

.secondary-btn {
	background: #FFFFFF;
	color: #174B38;
	border: 1px solid #174B38;
}

.secondary-btn:hover {
	background: #EAF3ED;
}

/* FOOTER */
.footer {
	background: #103729;
	text-align: center;
	padding: 23px;
	color: #C5D8CB;
	font-size: 13px;
}

/* RESPONSIVE */
@media ( max-width : 600px) {
	.navbar {
		padding: 18px 5%;
		flex-direction: column;
		gap: 16px;
	}
	.nav-links {
		gap: 18px;
		flex-wrap: wrap;
		justify-content: center;
	}
	.success-card {
		padding: 40px 22px;
	}
	.success-card h1 {
		font-size: 25px;
	}
	.actions {
		flex-direction: column;
	}
	.btn {
		width: 100%;
	}
}
</style>
</head>

<body>

	<%
    String contextPath = request.getContextPath();
%>

	<!-- NAVBAR -->

	<nav class="navbar">

		<a href="<%= contextPath %>/restaurants" class="logo"> Food<span>ify</span>
		</a>

		<div class="nav-links">

			<a href="<%= contextPath %>/restaurants"> Home </a> <a
				href="<%= contextPath %>/my-orders"> My Orders </a>

		</div>

	</nav>

	<!-- SUCCESS CONTENT -->

	<main class="success-container">

		<div class="success-card">

			<div class="success-icon">&#10003;</div>

			<h1>Thank You for Ordering!</h1>

			<h2>Your order has been placed successfully.</h2>

			<p>Your delicious food is now on its way to being prepared. Thank
				you