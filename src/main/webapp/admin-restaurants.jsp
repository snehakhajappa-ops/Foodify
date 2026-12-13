
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.foodify.model.Restaurant"%>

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
    String context = request.getContextPath();

    List<Restaurant> restaurants =
        (List<Restaurant>) request.getAttribute("restaurants");

    int restaurantCount =
        restaurants == null ? 0 : restaurants.size();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Restaurants | Foodify Admin</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f6f8f6;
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
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.03);
}

.logo {
	font-size: 27px;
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
	text-decoration: none;
	color: #49685b;
	font-size: 14px;
	font-weight: 650;
}

.nav-links a:hover {
	color: #729b7d;
}

/* Header */
.page-header {
	background: linear-gradient(120deg, #102f28, #245d49);
	padding: 42px 7%;
	color: white;
}

.breadcrumb {
	margin-bottom: 18px;
	font-size: 13px;
	color: #d4e3d8;
}

.breadcrumb a {
	color: #d4e3d8;
	text-decoration: none;
}

.breadcrumb a:hover {
	color: white;
}

.page-header h1 {
	font-size: 31px;
	margin-bottom: 10px;
}

.page-header p {
	color: #dce9df;
	font-size: 14px;
	line-height: 1.6;
}

/* Main */
.container {
	padding: 38px 7% 55px;
}

.top-section {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 20px;
	flex-wrap: wrap;
	margin-bottom: 27px;
}

.section-title h2 {
	font-size: 23px;
	margin-bottom: 7px;
}

.section-title p {
	color: #819087;
	font-size: 13px;
}

/* Add Button */
.add-btn {
	display: inline-block;
	padding: 12px 19px;
	background: #173f35;
	color: white;
	border-radius: 8px;
	text-decoration: none;
	font-size: 13px;
	font-weight: 700;
	transition: 0.2s;
}

.add-btn:hover {
	background: #245d49;
}

/* Toolbar */
.toolbar {
	background: white;
	padding: 17px;
	border: 1px solid #e7eee8;
	border-radius: 12px;
	display: flex;
	gap: 13px;
	flex-wrap: wrap;
	margin-bottom: 25px;
}

.search-box {
	flex: 1;
	min-width: 200px;
}

.search-box input, .filter-box select {
	width: 100%;
	height: 43px;
	padding: 0 13px;
	border: 1px solid #dce6de;
	border-radius: 7px;
	outline: none;
	background: #ffffff;
	color: #355c4e;
	font-size: 13px;
}

.search-box input:focus, .filter-box select:focus {
	border-color: #39745a;
	box-shadow: 0 0 0 3px rgba(57, 116, 90, 0.08);
}

.filter-box {
	width: 190px;
}

/* Count */
.result-info {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 18px;
	color: #718076;
	font-size: 13px;
}

.result-info strong {
	color: #173f35;
}

/* Restaurant Grid */
.restaurant-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(275px, 1fr));
	gap: 22px;
}

.restaurant-card {
	background: white;
	border: 1px solid #e7eee8;
	border-radius: 13px;
	overflow: hidden;
	box-shadow: 0 5px 18px rgba(20, 55, 40, 0.04);
	transition: transform 0.2s, box-shadow 0.2s;
}

.restaurant-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 10px 24px rgba(20, 55, 40, 0.08);
}

/* Card Header */
.card-top {
	background: #edf3ee;
	padding: 23px;
	display: flex;
	align-items: center;
	gap: 16px;
	border-bottom: 1px solid #e4ece5;
}

.restaurant-icon {
	width: 57px;
	height: 57px;
	min-width: 57px;
	border-radius: 12px;
	background: #dce9df;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 29px;
}

.restaurant-heading {
	min-width: 0;
}

.restaurant-heading h3 {
	font-size: 17px;
	color: #173f35;
	margin-bottom: 6px;
	overflow-wrap: anywhere;
}

.cuisine {
	display: inline-block;
	color: #39745a;
	background: #ffffff;
	border: 1px solid #dce9df;
	padding: 4px 9px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 650;
}

/* Details */
.card-details {
	padding: 21px 23px;
}

.detail-row {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	gap: 12px;
	padding: 10px 0;
	border-bottom: 1px solid #f0f3f0;
	font-size: 13px;
}

.detail-row:last-child {
	border-bottom: none;
}

.detail-label {
	color: #819087;
	min-width: 85px;
}

.detail-value {
	color: #355c4e;
	font-weight: 600;
	text-align: right;
	overflow-wrap: anywhere;
}

.rating {
	color: #b18a38;
	font-weight: 750;
}

/* Actions */
.card-actions {
	padding: 15px 20px;
	background: #fbfcfb;
	border-top: 1px solid #edf1ed;
	display: flex;
	gap: 10px;
}

.edit-btn, .delete-btn {
	flex: 1;
	min-height: 39px;
	border-radius: 7px;
	font-size: 12px;
	font-weight: 700;
	cursor: pointer;
	text-align: center;
	display: inline-flex;
	justify-content: center;
	align-items: center;
	text-decoration: none;
	transition: 0.2s;
}

.edit-btn {
	background: #eaf1eb;
	color: #245d49;
	border: 1px solid #dce9df;
}

.edit-btn:hover {
	background: #dce9df;
}

.delete-btn {
	background: white;
	color: #a34c4c;
	border: 1px solid #eadada;
}

.delete-btn:hover {
	background: #fbefef;
}

/* Empty State */
.empty-state {
	background: white;
	padding: 55px 20px;
	text-align: center;
	border: 1px solid #e7eee8;
	border-radius: 13px;
	grid-column: 1/-1;
}

.empty-state .empty-icon {
	font-size: 43px;
	margin-bottom: 15px;
}

.empty-state h3 {
	margin-bottom: 9px;
	font-size: 19px;
}

.empty-state p {
	color: #819087;
	font-size: 13px;
	margin-bottom: 20px;
}

.no-results {
	display: none;
	background: white;
	padding: 35px 15px;
	text-align: center;
	border: 1px solid #e7eee8;
	border-radius: 12px;
	color: #819087;
	margin-top: 15px;
}

/* Footer */
.footer {
	background: #102f28;
	color: #dce9df;
	padding: 23px;
	text-align: center;
	font-size: 13px;
}

/* Responsive */
@media ( max-width : 650px) {
	.navbar {
		padding: 17px 5%;
		flex-direction: column;
		gap: 14px;
	}
	.nav-links {
		flex-wrap: wrap;
		justify-content: center;
		gap: 14px;
	}
	.page-header {
		padding: 35px 5%;
	}
	.page-header h1 {
		font-size: 26px;
	}
	.container {
		padding: 28px 5% 40px;
	}
	.top-section {
		align-items: flex-start;
		flex-direction: column;
	}
	.add-btn {
		width: 100%;
		text-align: center;
	}
	.filter-box {
		width: 100%;
	}
	.restaurant-grid {
		grid-template-columns: 1fr;
	}
}
</style>

</head>

<body>

	<!-- Navigation -->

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

	<!-- Page Header -->

	<section class="page-header">

		<div class="breadcrumb">
			<a href="<%= context %>/admin">Admin Dashboard</a> &nbsp; / &nbsp;
			Restaurants
		</div>

		<h1>Restaurant Management</h1>

		<p>Manage your restaurant partners, update their information and
			maintain your Foodify restaurant listings.</p>

	</section>

	<!-- Main Content -->

	<main class="container">

		<div class="top-section">

			<div class="section-title">

				<h2>All Restaurants</h2>

				<p>View and manage all registered restaurants.</p>

			</div>

			<a href="<%= context %>/add-restaurant.jsp" class="add-btn"> +
				Add New Restaurant </a>

		</div>

		<!-- Search and Filter -->

		<div class="toolbar">

			<div class="search-box">

				<input type="text" id="restaurantSearch"
					placeholder="Search restaurant name, address or phone...">

			</div>

			<div class="filter-box">

				<select id="cuisineFilter">

					<option value="">All Cuisines</option>
					<option value="south indian">South Indian</option>
					<option value="north indian">North Indian</option>
					<option value="italian">Italian</option>
					<option value="fast food">Fast Food</option>
					<option value="multi cuisine">Multi Cuisine</option>

				</select>

			</div>

		</div>

		<div class="result-info">

			<span> Showing <strong id="visibleCount"><%= restaurantCount %></strong>
				restaurants
			</span> <span> Total: <strong><%= restaurantCount %></strong>
			</span>

		</div>

		<!-- Restaurant Cards -->

		<div class="restaurant-grid" id="restaurantGrid">

			<% if (restaurants != null && !restaurants.isEmpty()) { %>

			<% for (Restaurant restaurant : restaurants) {

                String name = restaurant.getName() == null
                    ? "" : restaurant.getName();

                String address = restaurant.getAddress() == null
                    ? "" : restaurant.getAddress();

                String phone = restaurant.getPhone() == null
                    ? "" : restaurant.getPhone();

                String cuisine = restaurant.getCuisineType() == null
                    ? "" : restaurant.getCuisineType();

                String searchText =
                    (name + " " + address + " " + phone + " " + cuisine)
                    .toLowerCase();

            %>

			<article class="restaurant-card"
				data-search="<%= escapeHtml(searchText) %>"
				data-cuisine="<%= escapeHtml(cuisine.toLowerCase()) %>">

				<div class="card-top">

					<div class="restaurant-icon">🍽️</div>

					<div class="restaurant-heading">

						<h3><%= escapeHtml(name) %></h3>

						<span class="cuisine"> <%= escapeHtml(cuisine) %>
						</span>

					</div>

				</div>

				<div class="card-details">

					<div class="detail-row">

						<span class="detail-label">Address</span> <span
							class="detail-value"> <%= escapeHtml(address) %>
						</span>

					</div>

					<div class="detail-row">

						<span class="detail-label">Phone</span> <span class="detail-value">
							<%= escapeHtml(phone) %>
						</span>

					</div>

					<div class="detail-row">

						<span class="detail-label">Rating</span> <span
							class="detail-value rating"> ★ <%= restaurant.getRating() %>
							/ 5
						</span>

					</div>

					<div class="detail-row">

						<span class="detail-label">Restaurant ID</span> <span
							class="detail-value"> #<%= restaurant.getRestaurantId() %>
						</span>

					</div>

				</div>

				<div class="card-actions">

					<a
						href="<%= context %>/admin/edit-restaurant?id=<%= restaurant.getRestaurantId() %>"
						class="edit-btn"> Edit Restaurant </a>

					<form action="<%= context %>/admin/delete-restaurant" method="post"
						style="flex: 1;"
						onsubmit="return confirm('Are you sure you want to delete this restaurant?');">

						<input type="hidden" name="restaurantId"
							value="<%= restaurant.getRestaurantId() %>">

						<button type="submit" class="delete-btn" style="width: 100%;">
							Delete</button>

					</form>

				</div>

			</article>

			<% } %>

			<% } else { %>

			<div class="empty-state">

				<div class="empty-icon">🍽️</div>

				<h3>No Restaurants Available</h3>

				<p>Start managing your platform by adding your first restaurant.
				</p>

				<a href="<%= context %>/add-restaurant.jsp" class="add-btn"> +
					Add New Restaurant </a>

			</div>

			<% } %>

		</div>

		<div class="no-results" id="noResults">No restaurants match your
			search.</div>

	</main>

	<!-- Footer -->

	<footer class="footer"> © 2026 Foodify. Discover good food.
		Celebrate every bite. </footer>

	<!-- Search and Filter Script -->

	<script>

const searchInput = document.getElementById("restaurantSearch");
const cuisineFilter = document.getElementById("cuisineFilter");
const restaurantCards = document.querySelectorAll(".restaurant-card");
const visibleCount = document.getElementById("visibleCount");
const noResults = document.getElementById("noResults");

function filterRestaurants() {

    const searchValue = searchInput.value.toLowerCase().trim();
    const cuisineValue = cuisineFilter.value.toLowerCase();

    let count = 0;

    restaurantCards.forEach(function(card) {

        const searchText = card.dataset.search;
        const cuisine = card.dataset.cuisine;

        const matchesSearch = searchText.includes(searchValue);

        const matchesCuisine =
            cuisineValue === "" || cuisine === cuisineValue;

        if (matchesSearch && matchesCuisine) {

            card.style.display = "";
            count++;

        } else {

            card.style.display = "none";

        }

    });

    visibleCount.textContent = count;

    noResults.style.display =
        restaurantCards.length > 0 && count === 0 ? "block" : "none";
}

searchInput.addEventListener("input", filterRestaurants);
cuisineFilter.addEventListener("change", filterRestaurants);

</script>

</body>
</html>
