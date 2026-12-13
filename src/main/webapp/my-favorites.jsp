
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.foodify.model.Restaurant"%>

<%
    List<Restaurant> favoriteRestaurants =
        (List<Restaurant>) request.getAttribute("favoriteRestaurants");

    String context = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Favourites | Foodify</title>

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
	color: #173f35;
	font-size: 29px;
	font-weight: 800;
	text-decoration: none;
}

.nav-links {
	display: flex;
	gap: 24px;
	align-items: center;
}

.nav-links a {
	color: #355c4e;
	text-decoration: none;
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
	padding: 65px 20px;
}

.hero h1 {
	font-size: 36px;
	margin-bottom: 13px;
}

.hero p {
	color: #dce9df;
	font-size: 15px;
	line-height: 1.7;
}

/* Container */
.container {
	max-width: 1150px;
	margin: 45px auto;
	padding: 0 25px 45px;
}

/* Restaurant Grid */
.restaurant-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
	gap: 24px;
}

/* Restaurant Card */
.card {
	background: #ffffff;
	border: 1px solid #e7eee8;
	border-radius: 15px;
	padding: 27px;
	box-shadow: 0 5px 20px rgba(20, 55, 40, 0.04);
	transition: transform 0.2s, box-shadow 0.2s;
}

.card:hover {
	transform: translateY(-4px);
	box-shadow: 0 10px 25px rgba(20, 55, 40, 0.09);
}

.card h2 {
	color: #173f35;
	font-size: 21px;
	margin-bottom: 14px;
}

.card p {
	color: #68796f;
	font-size: 14px;
	margin-bottom: 10px;
	line-height: 1.6;
}

.rating {
	color: #a47b36;
	font-weight: 700;
	margin: 16px 0 20px;
	font-size: 15px;
}

/* Buttons */
.menu-button, .remove-button {
	display: block;
	width: 100%;
	padding: 13px;
	border-radius: 7px;
	text-align: center;
	text-decoration: none;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	transition: background 0.2s;
}

.menu-button {
	background: #173f35;
	color: white;
	border: none;
	margin-bottom: 12px;
}

.menu-button:hover {
	background: #245d49;
}

.remove-button {
	background: #ffffff;
	color: #526c5c;
	border: 1px solid #cbd9ce;
}

.remove-button:hover {
	background: #eaf1eb;
	color: #173f35;
}

/* Empty State */
.empty {
	text-align: center;
	background: #ffffff;
	border: 1px solid #e7eee8;
	padding: 55px 25px;
	border-radius: 15px;
	box-shadow: 0 5px 20px rgba(20, 55, 40, 0.04);
}

.empty h2 {
	color: #173f35;
	font-size: 24px;
	margin-bottom: 14px;
}

.empty p {
	color: #68796f;
	margin-bottom: 25px;
	font-size: 14px;
}

.empty .menu-button {
	display: inline-block;
	width: auto;
	padding: 13px 28px;
}

/* Footer */
.footer {
	background: #102f28;
	color: #e2ebe4;
	text-align: center;
	padding: 26px 15px;
	margin-top: 45px;
	font-size: 13px;
}

/* Responsive */
@media ( max-width : 700px) {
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
	.hero h1 {
		font-size: 29px;
	}
	.container {
		margin: 30px auto;
		padding-left: 18px;
		padding-right: 18px;
	}
	.restaurant-grid {
		grid-template-columns: 1fr;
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
				href="<%= context %>/help.jsp">Help</a> <a
				href="<%= context %>/logout">Logout</a>

		</div>

	</nav>

	<!-- Hero Section -->

	<section class="hero">

		<h1>My Favourites ♡</h1>

		<p>Your favourite restaurants, all in one place.</p>

	</section>

	<!-- Main Content -->

	<div class="container">

		<% if (favoriteRestaurants == null || favoriteRestaurants.isEmpty()) { %>

		<!-- Empty Favourites -->

		<div class="empty">

			<h2>No Favourites Yet ♡</h2>

			<p>Explore restaurants and save the ones you love!</p>

			<a class="menu-button" href="<%= context %>/restaurants"> Explore
				Restaurants </a>

		</div>

		<% } else { %>

		<!-- Favourite Restaurant Cards -->

		<div class="restaurant-grid">

			<% for (Restaurant restaurant : favoriteRestaurants) { %>

			<div class="card">

				<h2>
					<%= restaurant.getName() %>
				</h2>

				<p>
					<%= restaurant.getCuisineType() %>
				</p>

				<p>
					<%= restaurant.getAddress() %>
				</p>

				<div class="rating">
					★
					<%= restaurant.getRating() %>
					/ 5
				</div>

				<a class="menu-button"
					href="<%= context %>/menu?restaurantId=<%= restaurant.getRestaurantId() %>">

					Explore Menu </a>

				<form action="<%= context %>/favorite" method="post">

					<input type="hidden" name="restaurantId"
						value="<%= restaurant.getRestaurantId() %>"> <input
						type="hidden" name="action" value="remove">

					<button type="submit" class="remove-button">♡ Remove from
						Favourites</button>

				</form>

			</div>

			<% } %>

		</div>

		<% } %>

	</div>

	<!-- Footer -->

	<footer class="footer"> © 2026 Foodify. Made with care for
		food lovers. </footer>

</body>
</html>
