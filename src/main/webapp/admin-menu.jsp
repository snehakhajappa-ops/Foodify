
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.foodify.model.Menu"%>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }

    private String getFoodImage(String name) {

        if (name == null) return "default-food.jpg";

        switch (name.trim().toLowerCase()) {

            case "masala dosa": return "masala-dosa.jpg";
            case "idli vada": return "idli-vada.jpg";
            case "veg meals": return "veg-meals.jpg";
            case "margherita pizza": return "margherita-pizza.jpg";
            case "farmhouse pizza": return "farmhouse-pizza.jpg";
            case "paneer butter masala": return "paneer-butter-masala.jpg";
            case "butter naan": return "butter-naan.jpg";
            case "veg burger": return "veg-burger.jpg";
            case "french fries": return "french-fries.jpg";
            case "veg biryani": return "veg-biryani.jpg";
            case "gobi manchurian": return "gobi-manchurian.jpg";
            case "chicken dum biryani": return "chicken-dum-biryani.jpg";
            case "veg dum biryani": return "veg-dum-biryani.jpg";
            case "paneer biryani": return "paneer-biryani.jpg";
            case "mutton biryani": return "mutton-biryani.jpg";
            case "chicken 65": return "chicken-65.jpg";
            case "chicken tikka": return "chicken-tikka.jpg";
            case "egg biryani": return "egg-biryani.jpg";
            case "chicken fried rice": return "chicken-fried-rice.jpg";
            case "raita": return "raita.jpg";
            case "double ka meetha": return "double-ka-meetha.jpg";

            default: return "default-food.jpg";
        }
    }
%>

<%
    String context = request.getContextPath();

    List<Menu> menuList =
        (List<Menu>) request.getAttribute("menuList");

    int menuCount = menuList == null ? 0 : menuList.size();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Menu Management | Foodify Admin</title>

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

/* Page Header */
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

/* Search Toolbar */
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

/* Result Information */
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

/* Menu Grid */
.menu-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(255px, 1fr));
	gap: 23px;
}

/* Menu Card */
.menu-card {
	background: white;
	border: 1px solid #e7eee8;
	border-radius: 13px;
	overflow: hidden;
	box-shadow: 0 5px 18px rgba(20, 55, 40, 0.04);
	transition: transform 0.2s, box-shadow 0.2s;
}

.menu-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 10px 24px rgba(20, 55, 40, 0.08);
}

/* Food Image */
.food-image {
	width: 100%;
	height: 185px;
	object-fit: cover;
	display: block;
	background: #edf3ee;
}

/* Card Content */
.menu-content {
	padding: 19px 20px 15px;
}

.menu-heading {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	gap: 10px;
	margin-bottom: 11px;
}

.menu-heading h3 {
	font-size: 17px;
	line-height: 1.4;
	color: #173f35;
	overflow-wrap: anywhere;
}

.price {
	color: #245d49;
	font-size: 17px;
	font-weight: 800;
	white-space: nowrap;
}

.category {
	display: inline-block;
	padding: 5px 10px;
	background: #eaf1eb;
	color: #39745a;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 700;
	margin-bottom: 12px;
}

.description {
	color: #718076;
	font-size: 13px;
	line-height: 1.6;
	min-height: 42px;
	margin-bottom: 15px;
	overflow-wrap: anywhere;
}

/* Details */
.menu-details {
	border-top: 1px solid #edf1ed;
	padding-top: 12px;
}

.detail-row {
	display: flex;
	justify-content: space-between;
	gap: 10px;
	padding: 6px 0;
	font-size: 12px;
}

.detail-label {
	color: #879188;
}

.detail-value {
	color: #355c4e;
	font-weight: 650;
	text-align: right;
}

/* Availability */
.availability {
	display: inline-block;
	padding: 5px 9px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 700;
}

.available {
	background: #e7f3e9;
	color: #267143;
}

.unavailable {
	background: #f9eaea;
	color: #a34c4c;
}

/* Actions */
.card-actions {
	padding: 14px 18px;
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

.empty-icon {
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
	.menu-grid {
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
			Menu Items
		</div>

		<h1>Menu Management</h1>

		<p>Manage your food items, prices, categories and availability
			across all Foodify restaurants.</p>

	</section>

	<!-- Main Content -->

	<main class="container">

		<div class="top-section">

			<div class="section-title">

				<h2>All Food Items</h2>

				<p>View and manage food items listed on your platform.</p>

			</div>

			<a href="<%= context %>/admin/add-menu" class="add-btn"> + Add
				New Menu Item </a>

		</div>

		<!-- Search and Category Filter -->

		<div class="toolbar">

			<div class="search-box">

				<input type="text" id="menuSearch"
					placeholder="Search food name, description or restaurant ID...">

			</div>

			<div class="filter-box">

				<select id="categoryFilter">
					<option value="">All Categories</option>
				</select>

			</div>

		</div>

		<!-- Count -->

		<div class="result-info">

			<span> Showing <strong id="visibleCount"><%= menuCount %></strong>
				food items
			</span> <span> Total: <strong><%= menuCount %></strong>
			</span>

		</div>

		<!-- Menu Cards -->

		<div class="menu-grid" id="menuGrid">

			<% if (menuList != null && !menuList.isEmpty()) { %>

			<% for (Menu menu : menuList) {

                String name = menu.getName() == null
                    ? "" : menu.getName();

                String description = menu.getDescription() == null
                    ? "" : menu.getDescription();

                String category = menu.getCategory() == null
                    ? "" : menu.getCategory();

                String searchText =
                    (name + " " + description + " " +
                    category + " " + menu.getRestaurantId()).toLowerCase();

                String image = getFoodImage(name);

            %>

			<article class="menu-card"
				data-search="<%= escapeHtml(searchText) %>"
				data-category="<%= escapeHtml(category.toLowerCase()) %>">

				<img class="food-image"
					src="<%= context %>/images/food/<%= image %>"
					alt="<%= escapeHtml(name) %>"
					onerror="this.onerror=null;this.src='<%= context %>/images/food/default-food.jpg';">

				<div class="menu-content">

					<div class="menu-heading">

						<h3><%= escapeHtml(name) %></h3>

						<span class="price"> ₹<%= menu.getPrice() %>
						</span>

					</div>

					<span class="category"> <%= escapeHtml(category) %>
					</span>

					<p class="description">
						<%= escapeHtml(description) %>
					</p>

					<div class="menu-details">

						<div class="detail-row">

							<span class="detail-label"> Menu ID </span> <span
								class="detail-value"> #<%= menu.getMenuId() %>
							</span>

						</div>

						<div class="detail-row">

							<span class="detail-label"> Restaurant ID </span> <span
								class="detail-value"> #<%= menu.getRestaurantId() %>
							</span>

						</div>

						<div class="detail-row">

							<span class="detail-label"> Availability </span> <span
								class="detail-value"> <% if (menu.isAvailable()) { %> <span
								class="availability available"> ● Available </span> <% } else { %>

								<span class="availability unavailable"> ● Unavailable </span> <% } %>

							</span>

						</div>

					</div>

				</div>

				<div class="card-actions">

					<a href="<%= context %>/admin/edit-menu?id=<%= menu.getMenuId() %>"
						class="edit-btn"> Edit Item </a>

					<form action="<%= context %>/admin/delete-menu" method="post"
						style="flex: 1;"
						onsubmit="return confirm('Are you sure you want to delete this food item?');">

						<input type="hidden" name="menuId" value="<%= menu.getMenuId() %>">

						<button type="submit" class="delete-btn" style="width: 100%;">
							Delete</button>

					</form>

				</div>

			</article>

			<% } %>

			<% } else { %>

			<div class="empty-state">

				<div class="empty-icon">🥘</div>

				<h3>No Menu Items Found</h3>

				<p>Add your first food item to start building your menu.</p>

				<a href="<%= context %>/admin/add-menu" class="add-btn"> + Add
					New Menu Item </a>

			</div>

			<% } %>

		</div>

		<div class="no-results" id="noResults">No food items match your
			search.</div>

	</main>

	<!-- Footer -->

	<footer class="footer"> © 2026 Foodify. Discover good food.
		Celebrate every bite. </footer>

	<!-- Search and Filter -->

	<script>

const searchInput = document.getElementById("menuSearch");
const categoryFilter = document.getElementById("categoryFilter");
const menuCards = document.querySelectorAll(".menu-card");
const visibleCount = document.getElementById("visibleCount");
const noResults = document.getElementById("noResults");

// Build category options from the actual menu items.

const categories = new Set();

menuCards.forEach(function(card) {

    const category = card.dataset.category;

    if (category) {
        categories.add(category);
    }

});

Array.from(categories).sort().forEach(function(category) {

    const option = document.createElement("option");

    option.value = category;
    option.textContent =
        category.charAt(0).toUpperCase() + category.slice(1);

    categoryFilter.appendChild(option);

});

// Search and category filtering.

function filterMenu() {

    const searchValue = searchInput.value.toLowerCase().trim();
    const categoryValue = categoryFilter.value;

    let count = 0;

    menuCards.forEach(function(card) {

        const searchText = card.dataset.search;
        const category = card.dataset.category;

        const matchesSearch = searchText.includes(searchValue);

        const matchesCategory =
            categoryValue === "" || category === categoryValue;

        if (matchesSearch && matchesCategory) {

            card.style.display = "";
            count++;

        } else {

            card.style.display = "none";

        }

    });

    visibleCount.textContent = count;

    noResults.style.display =
        menuCards.length > 0 && count === 0 ? "block" : "none";

}

searchInput.addEventListener("input", filterMenu);
categoryFilter.addEventListener("change", filterMenu);

</script>

</body>
</html>
