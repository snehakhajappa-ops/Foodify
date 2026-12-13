
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>
<%@ page import="java.util.Set"%>
<%@ page import="java.util.HashSet"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@ page import="com.foodify.model.Restaurant"%>
<%@ page import="com.foodify.model.Review"%>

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
    List<Restaurant> restaurants =
        (List<Restaurant>) request.getAttribute("restaurants");

    Map<Integer, List<Review>> reviewsByRestaurant =
        (Map<Integer, List<Review>>) request.getAttribute("reviewsByRestaurant");

    Set<Integer> favoriteRestaurantIds =
        (Set<Integer>) request.getAttribute("favoriteRestaurantIds");

    if (favoriteRestaurantIds == null) {
        favoriteRestaurantIds = new HashSet<>();
    }

    String context = request.getContextPath();

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd MMM yyyy");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Restaurants | Foodify</title>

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
	font-size: 30px;
	font-weight: 850;
	color: var(--green);
	letter-spacing: -1.3px;
}

.logo span {
	color: #72977D;
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 25px;
	flex-wrap: wrap;
}

.nav-links a {
	font-size: 14px;
	font-weight: 600;
	color: #52645A;
	transition: 0.2s;
}

.nav-links a:hover, .nav-links a.active {
	color: var(--green);
}

.nav-links a.active {
	border-bottom: 2px solid var(--green);
	padding-bottom: 5px;
}

.logout-link {
	padding: 10px 19px;
	background: var(--green);
	color: white !important;
	border-radius: 8px;
}

.logout-link:hover {
	background: var(--green-dark);
}

/* HERO */
.hero {
	min-height: 335px;
	padding: 65px 8%;
	background: linear-gradient(90deg, rgba(12, 43, 31, 0.94),
		rgba(17, 65, 46, 0.66)),
		url('https://images.unsplash.com/photo-1414235077428-338989a2e8c0?auto=format&fit=crop&w=1600&q=85');
	background-size: cover;
	background-position: center;
	display: flex;
	align-items: center;
	color: white;
}

.hero-content {
	max-width: 650px;
}

.hero-label {
	display: inline-block;
	background: rgba(255, 255, 255, 0.14);
	border: 1px solid rgba(255, 255, 255, 0.25);
	color: #E2F0E5;
	padding: 9px 16px;
	border-radius: 30px;
	font-size: 11px;
	font-weight: 700;
	letter-spacing: 1.5px;
}

.hero h1 {
	font-size: clamp(36px, 5vw, 57px);
	line-height: 1.14;
	margin: 22px 0 15px;
	letter-spacing: -1.5px;
}

.hero h1 span {
	color: #B9D7BE;
}

.hero p {
	font-size: 16px;
	line-height: 1.8;
	color: #E1EBE4;
	max-width: 560px;
}

/* SEARCH */
.search-area {
	max-width: 1250px;
	margin: 35px auto 10px;
	padding: 0 25px;
	display: flex;
	gap: 13px;
	flex-wrap: wrap;
}

.search-box, .filter-select {
	height: 51px;
	border: 1px solid #DDE6DF;
	border-radius: 9px;
	background: white;
	padding: 0 16px;
	font-size: 14px;
	outline: none;
	color: var(--text);
	transition: 0.2s;
}

.search-box {
	flex: 1;
	min-width: 230px;
}

.filter-select {
	min-width: 180px;
	cursor: pointer;
}

.search-box:focus, .filter-select:focus {
	border-color: var(--green);
	box-shadow: 0 0 0 3px rgba(23, 75, 56, 0.09);
}

/* RESTAURANTS */
.section {
	max-width: 1250px;
	margin: auto;
	padding: 40px 25px 85px;
}

.section-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 15px;
	margin-bottom: 30px;
	flex-wrap: wrap;
}

.section-heading h2 {
	font-size: 30px;
	color: var(--green-dark);
	letter-spacing: -0.6px;
}

.section-heading p {
	color: var(--muted);
	font-size: 14px;
	margin-top: 7px;
}

#restaurantCount {
	color: var(--green);
	font-size: 13px;
	font-weight: 700;
	background: var(--green-light);
	padding: 9px 14px;
	border-radius: 20px;
}

.restaurant-grid {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 25px;
	align-items: start;
}

.restaurant-card {
	background: white;
	border-radius: 15px;
	overflow: hidden;
	border: 1px solid var(--border);
	box-shadow: 0 5px 20px rgba(25, 55, 39, 0.045);
	transition: transform 0.25s, box-shadow 0.25s;
}

.restaurant-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 13px 30px rgba(25, 55, 39, 0.11);
}

/* IMAGE */
.restaurant-image {
	height: 215px;
	position: relative;
	overflow: hidden;
	background: var(--green-light);
}

.restaurant-image img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	display: block;
	transition: transform 0.5s;
}

.restaurant-card:hover .restaurant-image img {
	transform: scale(1.05);
}

.rating {
	position: absolute;
	top: 13px;
	right: 13px;
	background: white;
	color: var(--green);
	padding: 8px 12px;
	border-radius: 7px;
	font-size: 13px;
	font-weight: 800;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.12);
}

/* DETAILS */
.restaurant-info {
	padding: 21px;
}

.restaurant-info h3 {
	font-size: 20px;
	color: var(--green-dark);
	margin-bottom: 10px;
	font-weight: 750;
}

.restaurant-info p {
	font-size: 13px;
	color: var(--muted);
	line-height: 1.7;
	margin-bottom: 9px;
	overflow-wrap: anywhere;
}

.cuisine {
	display: inline-block;
	padding: 7px 12px;
	background: var(--green-light);
	color: var(--green);
	border-radius: 6px;
	font-size: 12px;
	font-weight: 700;
	margin: 7px 0 17px;
}

/* MENU BUTTON */
.menu-link {
	display: block;
	text-align: center;
	padding: 13px;
	background: var(--green);
	color: white;
	border-radius: 8px;
	font-size: 14px;
	font-weight: 700;
	transition: 0.2s;
}

.menu-link:hover {
	background: var(--green-dark);
}

/* FAVOURITES */
.favorite-form {
	margin-top: 10px;
}

.favorite-button {
	width: 100%;
	padding: 12px;
	border: 1px solid #C8D9CC;
	background: white;
	color: var(--green);
	border-radius: 8px;
	font-size: 14px;
	font-weight: 650;
	cursor: pointer;
	transition: 0.2s;
}

.favorite-button:hover {
	background: var(--green-light);
}

.favorite-button.added {
	background: var(--green-light);
	color: var(--green);
	border-color: #B8D0BE;
}

.favorite-button.added:hover {
	background: var(--green);
	color: white;
}

/* REVIEWS */
.reviews-section {
	margin-top: 22px;
	padding-top: 18px;
	border-top: 1px solid var(--border);
}

.reviews-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 8px;
	margin-bottom: 14px;
}

.reviews-heading h4 {
	font-size: 15px;
	color: var(--green-dark);
}

.review-count {
	color: #89958D;
	font-size: 11px;
}

.review-item {
	background: #F7FAF7;
	padding: 13px;
	border-radius: 9px;
	margin-bottom: 10px;
	border: 1px solid #E9EFEA;
}

.review-top {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 8px;
	flex-wrap: wrap;
}

.review-user {
	font-size: 13px;
	font-weight: 700;
	color: var(--green-dark);
}

.review-stars {
	color: #789C80;
	font-size: 14px;
	letter-spacing: 1px;
}

.review-message {
	color: #68766D;
	font-size: 13px;
	line-height: 1.6;
	margin-top: 9px;
	overflow-wrap: anywhere;
}

.review-date {
	display: block;
	color: #929D95;
	font-size: 11px;
	margin-top: 8px;
}

.no-reviews {
	background: #F7FAF7;
	padding: 14px;
	border-radius: 9px;
	color: var(--muted);
	font-size: 13px;
	line-height: 1.6;
}

/* EMPTY RESULTS */
.no-results {
	display: none;
	text-align: center;
	padding: 55px 20px;
	color: var(--muted);
	grid-column: 1/-1;
}

.no-results h3 {
	color: var(--green-dark);
	font-size: 23px;
	margin-bottom: 10px;
}

/* FOOTER */
.footer {
	background: var(--green-dark);
	color: white;
	padding: 36px 8%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 20px;
	flex-wrap: wrap;
}

.footer .logo {
	color: white;
}

.footer .logo span {
	color: #B9D7BE;
}

.footer p {
	color: #C7D7CB;
	font-size: 13px;
	margin-top: 6px;
}

/* RESPONSIVE */
@media ( max-width : 1000px) {
	.restaurant-grid {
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
		gap: 15px;
	}
	.hero {
		min-height: 290px;
		padding: 45px 7%;
	}
	.search-area {
		padding: 0 6%;
	}
	.search-box, .filter-select {
		width: 100%;
		max-width: 100%;
	}
	.section {
		padding: 30px 6% 55px;
	}
	.restaurant-grid {
		grid-template-columns: 1fr;
	}
	.section-heading {
		align-items: flex-start;
		flex-direction: column;
	}
	.footer {
		flex-direction: column;
		align-items: flex-start;
	}
}
</style>
</head>

<body>

	<nav class="navbar">
		<a href="<%= context %>/index.jsp" class="logo"> Food<span>ify</span>
		</a>

		<div class="nav-links">
			<a href="<%= context %>/index.jsp">Home</a> <a
				href="<%= context %>/restaurants" class="active">Restaurants</a> <a
				href="<%= context %>/my-orders">My Orders</a> <a
				href="<%= context %>/my-favorites">My Favourites</a> <a
				href="<%= context %>/profile">My Profile</a> <a
				href="<%= context %>/logout" class="logout-link">Logout</a>
		</div>
	</nav>

	<section class="hero">
		<div class="hero-content">
			<span class="hero-label">DISCOVER SOMETHING DELICIOUS</span>

			<h1>
				Good food. <span>Good mood.</span>
			</h1>

			<p>Explore amazing restaurants, discover different cuisines and
				find your next favourite meal. Delicious moments are just a click
				away!</p>
		</div>
	</section>

	<div class="search-area">
		<input type="text" id="restaurantSearch" class="search-box"
			placeholder="Search restaurants, cuisines or locations..."> <select
			id="cuisineFilter" class="filter-select">
			<option value="">All Cuisines</option>
			<option value="south indian">South Indian</option>
			<option value="north indian">North Indian</option>
			<option value="italian">Italian</option>
			<option value="fast food">Fast Food</option>
			<option value="biryani">Biryani</option>
			<option value="chinese">Chinese</option>
			<option value="multi cuisine">Multi Cuisine</option>
		</select> <select id="ratingSort" class="filter-select">
			<option value="">Sort by Rating</option>
			<option value="high">Highest Rated First</option>
			<option value="low">Lowest Rated First</option>
		</select>
	</div>

	<section class="section">

		<div class="section-heading">
			<div>
				<h2>Explore Restaurants</h2>
				<p>Discover delicious food from your favourite places.</p>
			</div>

			<span id="restaurantCount"></span>
		</div>

		<div class="restaurant-grid" id="restaurantGrid">

			<%
        if (restaurants != null && !restaurants.isEmpty()) {

            for (Restaurant restaurant : restaurants) {

                String name = restaurant.getName();
                String cuisine = restaurant.getCuisineType();

                String restaurantName =
                    name == null ? "" : name.toLowerCase();

                String restaurantCuisine =
                    cuisine == null ? "" : cuisine.toLowerCase();

                String imageUrl =
                    context + "/images/food/default-food.jpg";

                if (restaurantName.contains("udupi") ||
                    restaurantCuisine.contains("south indian")) {

                    imageUrl = context + "/images/food/masala-dosa.jpg";

                } else if (restaurantName.contains("pizza") ||
                           restaurantCuisine.contains("italian")) {

                    imageUrl = context + "/images/food/margherita-pizza.jpg";

                } else if (restaurantName.contains("spice garden")) {

                    imageUrl = context + "/images/food/paneer-butter-masala.jpg";

                } else if (restaurantName.contains("burger") ||
                           restaurantCuisine.contains("fast food")) {

                    imageUrl = context + "/images/food/veg-burger.jpg";

                } else if (restaurantName.contains("food street")) {

                    imageUrl = context + "/images/food/veg-meals.jpg";

                } else if (restaurantName.contains("biryani") ||
                           restaurantCuisine.contains("biryani")) {

                    imageUrl = context + "/images/food/chicken-dum-biryani.jpg";

                } else if (restaurantCuisine.contains("north indian")) {

                    imageUrl = context + "/images/food/paneer-butter-masala.jpg";
                }

                List<Review> restaurantReviews = null;

                if (reviewsByRestaurant != null) {
                    restaurantReviews =
                        reviewsByRestaurant.get(restaurant.getRestaurantId());
                }

                boolean isFavorite =
                    favoriteRestaurantIds.contains(restaurant.getRestaurantId());

                String address = restaurant.getAddress();
    %>

			<div class="restaurant-card"
				data-rating="<%= restaurant.getRating() %>">

				<div class="restaurant-image">
					<img src="<%= imageUrl %>" alt="<%= escapeHtml(name) %>"
						loading="lazy"
						onerror="this.onerror=null;this.src='<%= context %>/images/food/default-food.jpg';">

					<div class="rating">
						★
						<%= restaurant.getRating() %>
					</div>
				</div>

				<div class="restaurant-info">

					<h3><%= escapeHtml(name) %></h3>

					<p>
						📍
						<%= escapeHtml(address) %></p>

					<p>Fresh flavours, made for you.</p>

					<span class="cuisine"> <%= escapeHtml(cuisine) %>
					</span> <a class="menu-link"
						href="<%= context %>/menu?restaurantId=<%= restaurant.getRestaurantId() %>">
						Explore Menu → </a>

					<form class="favorite-form" action="<%= context %>/favorite"
						method="post">

						<input type="hidden" name="restaurantId"
							value="<%= restaurant.getRestaurantId() %>"> <input
							type="hidden" name="action"
							value="<%= isFavorite ? "remove" : "add" %>">

						<button type="submit"
							class="favorite-button <%= isFavorite ? "added" : "" %>">

							<%= isFavorite
                            ? "♥ Added to Favourites"
                            : "♡ Add to Favourites" %>
						</button>
					</form>

					<div class="reviews-section">

						<div class="reviews-heading">
							<h4>Customer Reviews</h4>

							<span class="review-count"> <%= restaurantReviews == null
                                ? 0 : restaurantReviews.size() %>
								reviews
							</span>
						</div>

						<%
                        if (restaurantReviews != null &&
                            !restaurantReviews.isEmpty()) {

                            for (Review review : restaurantReviews) {
                    %>

						<div class="review-item">

							<div class="review-top">
								<span class="review-user"> <%= escapeHtml(review.getUserName()) %>
								</span> <span class="review-stars"> <%
                                    for (int i = 1; i <= 5; i++) {
                                        if (i <= review.getRating()) {
                                %> ★ <%
                                        } else {
                                %> ☆ <%
                                        }
                                    }
                                %>
								</span>
							</div>

							<p class="review-message">
								<%= escapeHtml(review.getReviewText()) %>
							</p>

							<span class="review-date"> <%
                                if (review.getCreatedAt() != null) {
                            %> <%= dateFormat.format(review.getCreatedAt()) %>
								<%
                                } else {
                            %> Date unavailable <%
                                }
                            %>
							</span>
						</div>

						<%
                            }
                        } else {
                    %>

						<div class="no-reviews">No customer reviews yet. Be the
							first to share your experience!</div>

						<%
                        }
                    %>

					</div>
				</div>
			</div>

			<%
            }
        } else {
    %>

			<p>No restaurants available right now.</p>

			<%
        }
    %>

			<div class="no-results" id="noResults">
				<h3>No restaurants found!</h3>
				<p>Try another restaurant name, location or cuisine.</p>
			</div>

		</div>
	</section>

	<footer class="footer">
		<div>
			<a href="<%= context %>/index.jsp" class="logo"> Food<span>ify</span>
			</a>

			<p>Discover good food. Celebrate every bite.</p>
		</div>

		<p>© 2026 Foodify. All rights reserved.</p>
	</footer>

	<script>
const searchInput = document.getElementById("restaurantSearch");
const cuisineFilter = document.getElementById("cuisineFilter");
const ratingSort = document.getElementById("ratingSort");
const restaurantGrid = document.getElementById("restaurantGrid");
const noResults = document.getElementById("noResults");
const restaurantCount = document.getElementById("restaurantCount");

function filterRestaurants() {

    const searchValue = searchInput.value.toLowerCase().trim();
    const selectedCuisine = cuisineFilter.value.toLowerCase();
    const sortValue = ratingSort.value;

    const cards = Array.from(
        restaurantGrid.querySelectorAll(".restaurant-card")
    );

    let visibleCount = 0;

    cards.forEach(function(card) {

        const cardText = card.innerText.toLowerCase();

        const cuisineElement = card.querySelector(".cuisine");

        const cardCuisine = cuisineElement
            ? cuisineElement.innerText.toLowerCase().trim()
            : "";

        const matchesSearch = cardText.includes(searchValue);

        const matchesCuisine =
            selectedCuisine === "" ||
            cardCuisine.includes(selectedCuisine);

        if (matchesSearch && matchesCuisine) {
            card.style.display = "block";
            visibleCount++;
        } else {
            card.style.display = "none";
        }
    });

    if (sortValue === "high" || sortValue === "low") {

        cards.sort(function(a, b) {

            const ratingA =
                parseFloat(a.getAttribute("data-rating")) || 0;

            const ratingB =
                parseFloat(b.getAttribute("data-rating")) || 0;

            return sortValue === "high"
                ? ratingB - ratingA
                : ratingA - ratingB;
        });

        cards.forEach(function(card) {
            restaurantGrid.insertBefore(card, noResults);
        });
    }

    noResults.style.display =
        visibleCount === 0 ? "block" : "none";

    restaurantCount.textContent =
        visibleCount +
        (visibleCount === 1
            ? " restaurant found"
            : " restaurants found");
}

searchInput.addEventListener("input", filterRestaurants);
cuisineFilter.addEventListener("change", filterRestaurants);
ratingSort.addEventListener("change", filterRestaurants);

filterRestaurants();
</script>

</body>
</html>
