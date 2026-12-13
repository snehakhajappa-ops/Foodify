
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="java.util.Locale"%>
<%@ page import="com.foodify.model.Menu"%>
<%@ page import="com.foodify.model.User"%>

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

        if (name == null) return "/images/food/default-food.jpg";

        String food = name.toLowerCase().trim();

        if (food.equals("masala dosa")) return "/images/food/masala-dosa.jpg";
        if (food.equals("idli vada")) return "/images/food/idli-vada.jpg";
        if (food.equals("veg meals")) return "/images/food/veg-meals.jpg";
        if (food.equals("margherita pizza")) return "/images/food/margherita-pizza.jpg";
        if (food.equals("farmhouse pizza")) return "/images/food/farmhouse-pizza.jpg";
        if (food.equals("paneer butter masala")) return "/images/food/paneer-butter-masala.jpg";
        if (food.equals("butter naan")) return "/images/food/butter-naan.jpg";
        if (food.equals("veg burger")) return "/images/food/veg-burger.jpg";
        if (food.equals("french fries")) return "/images/food/french-fries.jpg";
        if (food.equals("veg biryani")) return "/images/food/veg-biryani.jpg";
        if (food.equals("gobi manchurian")) return "/images/food/gobi-manchurian.jpg";
        if (food.equals("chicken dum biryani")) return "/images/food/chicken-dum-biryani.jpg";
        if (food.equals("veg dum biryani")) return "/images/food/veg-dum-biryani.jpg";
        if (food.equals("paneer biryani")) return "/images/food/paneer-biryani.jpg";
        if (food.equals("mutton biryani")) return "/images/food/mutton-biryani.jpg";
        if (food.equals("chicken 65")) return "/images/food/chicken-65.jpg";
        if (food.equals("chicken tikka")) return "/images/food/chicken-tikka.jpg";
        if (food.equals("egg biryani")) return "/images/food/egg-biryani.jpg";
        if (food.equals("chicken fried rice")) return "/images/food/chicken-fried-rice.jpg";
        if (food.equals("raita")) return "/images/food/raita.jpg";
        if (food.equals("double ka meetha")) return "/images/food/double-ka-meetha.jpg";

        return "/images/food/default-food.jpg";
    }
%>

<%
    String contextPath = request.getContextPath();

    List<Menu> menuItems =
        (List<Menu>) request.getAttribute("menuItems");

    if (menuItems == null) {
        menuItems = (List<Menu>) request.getAttribute("menuList");
    }

    String restaurantName =
        (String) request.getAttribute("restaurantName");

    String restaurantId = request.getParameter("restaurantId");

    if (restaurantId == null || restaurantId.trim().isEmpty()) {
        Object idObject = request.getAttribute("restaurantId");

        if (idObject != null) {
            restaurantId = String.valueOf(idObject);
        }
    }

    if (restaurantId == null) {
        restaurantId = "";
    }

    User loggedInUser = (User) session.getAttribute("user");

    String customerName = "";

    if (loggedInUser != null) {
        customerName = loggedInUser.getName();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Foodify | Explore Menu</title>

<style>
:root {
	--green: #174B38;
	--green-dark: #103729;
	--green-light: #EAF3ED;
	--sage: #DCE9DF;
	--text: #263B30;
	--muted: #77867C;
	--border: #E7ECE8;
	--white: #FFFFFF;
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Arial, sans-serif;
}

body {
	background: #F8FAF8;
	color: var(--text);
}

a {
	text-decoration: none;
	color: inherit;
}

/* NAVBAR */
.navbar {
	min-height: 76px;
	padding: 14px 7%;
	background: white;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 20px;
	position: sticky;
	top: 0;
	z-index: 100;
	border-bottom: 1px solid var(--border);
	box-shadow: 0 3px 15px rgba(20, 55, 37, 0.04);
}

.logo {
	color: var(--green);
	font-size: 29px;
	font-weight: 850;
	letter-spacing: -1.2px;
}

.logo span {
	color: #72977D;
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 23px;
	flex-wrap: wrap;
}

.nav-links a {
	color: #52645A;
	font-size: 14px;
	font-weight: 600;
	transition: 0.2s;
}

.nav-links a:hover {
	color: var(--green);
}

.nav-links .cart-link {
	background: var(--green);
	color: white;
	padding: 10px 17px;
	border-radius: 8px;
}

.nav-links .cart-link:hover {
	background: var(--green-dark);
	color: white;
}

.welcome {
	color: var(--muted);
	font-size: 13px;
}

/* HERO */
.hero {
	background: linear-gradient(120deg, #EAF3ED, #DCE9DF);
	padding: 55px 7%;
	text-align: center;
}

.hero-label {
	display: inline-block;
	color: var(--green);
	background: white;
	padding: 8px 15px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 750;
	letter-spacing: 1px;
	margin-bottom: 17px;
}

.hero h1 {
	font-size: clamp(30px, 4vw, 43px);
	color: var(--green-dark);
	margin-bottom: 13px;
	letter-spacing: -1px;
}

.hero h1 span {
	color: #72977D;
}

.hero p {
	color: #586B60;
	font-size: 15px;
	line-height: 1.7;
}

.restaurant-name {
	margin-top: 15px;
	color: var(--green);
	font-size: 15px;
}

/* MAIN CONTAINER */
.container {
	max-width: 1250px;
	margin: auto;
	padding: 48px 25px 75px;
}

.section-heading {
	display: flex;
	justify-content: space-between;
	align-items: end;
	gap: 15px;
	margin-bottom: 27px;
	flex-wrap: wrap;
}

.section-heading h2 {
	font-size: 29px;
	color: var(--green-dark);
	letter-spacing: -0.5px;
}

.section-heading p {
	color: var(--muted);
	font-size: 14px;
	margin-top: 7px;
}

/* SEARCH */
.search-area {
	margin-bottom: 32px;
}

.search-area input {
	width: 100%;
	max-width: 480px;
	height: 49px;
	padding: 0 18px;
	border: 1px solid #DDE6DF;
	border-radius: 9px;
	outline: none;
	font-size: 14px;
	background: white;
	color: var(--text);
	transition: 0.2s;
}

.search-area input:focus {
	border-color: var(--green);
	box-shadow: 0 0 0 3px rgba(23, 75, 56, 0.09);
}

/* MENU GRID */
.menu-grid {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 25px;
	align-items: stretch;
}

.menu-card {
	background: white;
	border: 1px solid var(--border);
	border-radius: 14px;
	overflow: hidden;
	box-shadow: 0 5px 20px rgba(25, 55, 39, 0.045);
	transition: transform 0.25s, box-shadow 0.25s;
}

.menu-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 13px 30px rgba(25, 55, 39, 0.11);
}

/* FOOD IMAGE */
.food-image-wrapper {
	height: 205px;
	overflow: hidden;
	background: var(--green-light);
}

.food-image {
	width: 100%;
	height: 100%;
	object-fit: cover;
	display: block;
	transition: transform 0.5s;
}

.menu-card:hover .food-image {
	transform: scale(1.06);
}

/* MENU DETAILS */
.menu-content {
	padding: 20px;
}

.category {
	display: inline-block;
	background: var(--green-light);
	color: var(--green);
	padding: 6px 11px;
	border-radius: 5px;
	font-size: 11px;
	font-weight: 750;
	margin-bottom: 12px;
}

.menu-content h3 {
	font-size: 19px;
	color: var(--green-dark);
	margin-bottom: 9px;
	font-weight: 750;
}

.description {
	color: var(--muted);
	font-size: 13px;
	line-height: 1.6;
	min-height: 42px;
	margin-bottom: 15px;
	overflow-wrap: anywhere;
}

.price {
	color: var(--green);
	font-size: 23px;
	font-weight: 800;
	margin-bottom: 17px;
}

/* CART FORM */
.cart-form {
	display: flex;
	align-items: center;
	gap: 10px;
}

.quantity-input {
	width: 68px;
	height: 43px;
	padding: 8px;
	border: 1px solid #D6E0D8;
	border-radius: 7px;
	text-align: center;
	font-size: 14px;
	color: var(--text);
	outline: none;
}

.quantity-input:focus {
	border-color: var(--green);
}

.add-btn {
	flex: 1;
	height: 43px;
	padding: 10px;
	border: none;
	border-radius: 7px;
	background: var(--green);
	color: white;
	font-weight: 700;
	cursor: pointer;
	font-size: 13px;
	transition: 0.2s;
}

.add-btn:hover {
	background: var(--green-dark);
}

/* EMPTY MESSAGE */
.empty-message {
	text-align: center;
	background: white;
	padding: 50px 20px;
	border-radius: 12px;
	color: var(--muted);
	border: 1px solid var(--border);
}

.empty-message h3 {
	color: var(--green-dark);
	margin-bottom: 10px;
	font-size: 22px;
}

.back-link {
	display: inline-block;
	margin-top: 28px;
	color: var(--green);
	font-weight: 700;
	font-size: 14px;
}

.back-link:hover {
	text-decoration: underline;
}

/* NO SEARCH RESULTS */
.no-search-results {
	display: none;
	text-align: center;
	padding: 45px 15px;
	color: var(--muted);
	grid-column: 1/-1;
}

.no-search-results h3 {
	color: var(--green-dark);
	margin-bottom: 8px;
}

/* FOOTER */
.footer {
	background: var(--green-dark);
	color: white;
	padding: 35px 7%;
	text-align: center;
}

.footer .logo {
	display: inline-block;
	color: white;
	margin-bottom: 12px;
}

.footer .logo span {
	color: #B9D7BE;
}

.footer p {
	font-size: 13px;
	color: #C7D7CB;
	line-height: 1.8;
}

/* RESPONSIVE */
@media ( max-width : 950px) {
	.menu-grid {
		grid-template-columns: repeat(2, minmax(0, 1fr));
	}
}

@media ( max-width : 700px) {
	.navbar {
		flex-direction: column;
		padding: 16px 5%;
	}
	.nav-links {
		justify-content: center;
		gap: 14px;
	}
	.container {
		padding: 35px 18px 55px;
	}
	.hero {
		padding: 45px 6%;
	}
	.section-heading {
		align-items: flex-start;
		flex-direction: column;
	}
}

@media ( max-width : 520px) {
	.menu-grid {
		grid-template-columns: 1fr;
	}
	.hero h1 {
		font-size: 30px;
	}
	.food-image-wrapper {
		height: 220px;
	}
	.cart-form {
		gap: 8px;
	}
}
</style>
</head>

<body>

	<!-- NAVBAR -->

	<nav class="navbar">

		<a href="<%= contextPath %>/index.jsp" class="logo"> Food<span>ify</span>
		</a>

		<div class="nav-links">

			<a href="<%= contextPath %>/restaurants">Restaurants</a> <a
				href="<%= contextPath %>/cart" class="cart-link">My Cart</a>

			<% if (loggedInUser != null) { %>

			<a href="<%= contextPath %>/my-orders">My Orders</a> <a
				href="<%= contextPath %>/my-favorites">My Favourites</a> <a
				href="<%= contextPath %>/profile">My Profile</a> <a
				href="<%= contextPath %>/help.jsp">Help</a> <a
				href="<%= contextPath %>/logout">Logout</a> <span class="welcome">
				Hi, <%= escapeHtml(customerName) %>
			</span>

			<% } else { %>

			<a href="<%= contextPath %>/help.jsp">Help</a> <a
				href="<%= contextPath %>/login.jsp">Login</a> <a
				href="<%= contextPath %>/register.jsp">Register</a>

			<% } %>

		</div>

	</nav>

	<!-- HERO -->

	<section class="hero">

		<span class="hero-label">MADE FRESH FOR YOU</span>

		<h1>
			Explore Our <span>Food Menu</span>
		</h1>

		<p>Discover delicious food and order your favourites with Foodify.
		</p>

		<% if (restaurantName != null &&
           !restaurantName.trim().isEmpty()) { %>

		<p class="restaurant-name">
			Restaurant: <strong><%= escapeHtml(restaurantName) %></strong>
		</p>

		<% } %>

	</section>

	<!-- MENU SECTION -->

	<main class="container">

		<div class="section-heading">

			<div>
				<h2>Our Delicious Menu</h2>
				<p>Fresh food, great taste, and a wonderful experience.</p>
			</div>

		</div>

		<!-- SEARCH -->

		<div class="search-area">

			<input type="text" id="menuSearch"
				placeholder="Search your favourite food..." oninput="searchMenu()">

		</div>

		<% if (menuItems != null && !menuItems.isEmpty()) { %>

		<div class="menu-grid" id="menuGrid">

			<% for (Menu menu : menuItems) {

                String foodName = menu.getName();
                String description = menu.getDescription();
                String category = menu.getCategory();

                String image = contextPath + getFoodImage(foodName);

            %>

			<div class="menu-card">

				<div class="food-image-wrapper">

					<img src="<%= image %>" alt="<%= escapeHtml(foodName) %>"
						class="food-image" loading="lazy"
						onerror="this.onerror=null;this.src='<%= contextPath %>/images/food/default-food.jpg';">

				</div>

				<div class="menu-content">

					<span class="category"> <%= escapeHtml(category) %>
					</span>

					<h3>
						<%= escapeHtml(foodName) %>
					</h3>

					<p class="description">
						<%= escapeHtml(description) %>
					</p>

					<div class="price">
						₹<%= String.format(Locale.US, "%.2f",
                                menu.getPrice()) %>
					</div>

					<!-- ADD TO CART -->

					<form action="<%= contextPath %>/cart" method="post"
						class="cart-form">

						<input type="hidden" name="action" value="add"> <input
							type="hidden" name="menuId" value="<%= menu.getMenuId() %>">

						<input type="hidden" name="restaurantId"
							value="<%= escapeHtml(restaurantId) %>"> <input
							type="number" name="quantity" class="quantity-input" value="1"
							min="1" max="20" required>

						<button type="submit" class="add-btn">+ Add to Cart</button>

					</form>

				</div>

			</div>

			<% } %>

			<div class="no-search-results" id="noSearchResults">
				<h3>No food items found</h3>
				<p>Try searching with another food name.</p>
			</div>

		</div>

		<div style="text-align: center;">

			<a href="<%= contextPath %>/restaurants" class="back-link"> ←
				Back to Restaurants </a>

		</div>

		<% } else { %>

		<div class="empty-message">

			<h3>No food items available</h3>

			<p>Please check back later for delicious food items.</p>

			<a href="<%= contextPath %>/restaurants" class="back-link"> ←
				Back to Restaurants </a>

		</div>

		<% } %>

	</main>

	<!-- FOOTER -->

	<footer class="footer">

		<a href="<%= contextPath %>/index.jsp" class="logo"> Food<span>ify</span>
		</a>

		<p>Delicious food, delivered with love.</p>

		<p>© 2026 Foodify. All rights reserved.</p>

	</footer>

	<!-- SEARCH SCRIPT -->

	<script>

function searchMenu() {

    const input = document.getElementById("menuSearch")
                         .value.toLowerCase().trim();

    const cards = document.querySelectorAll(".menu-card");

    const noSearchResults =
        document.getElementById("noSearchResults");

    let visibleCount = 0;

    cards.forEach(function(card) {

        const text = card.innerText.toLowerCase();

        if (text.includes(input)) {
            card.style.display = "";
            visibleCount++;
        } else {
            card.style.display = "none";
        }

    });

    if (noSearchResults) {
        noSearchResults.style.display =
            visibleCount === 0 ? "block" : "none";
    }

}

</script>

</body>
</html>
