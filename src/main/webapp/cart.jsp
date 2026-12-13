
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foodify.model.Cart"%>
<%@ page import="com.foodify.model.CartItem"%>
<%@ page import="java.util.Map"%>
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

    private String getFoodImage(String name, String context) {
        if (name == null) {
            return context + "/images/food/default-food.jpg";
        }

        String food = name.toLowerCase(Locale.ROOT).trim();
        String image = "default-food.jpg";

        if (food.contains("masala dosa")) image = "masala-dosa.jpg";
        else if (food.contains("idli") || food.contains("vada")) image = "idli-vada.jpg";
        else if (food.contains("veg meals")) image = "veg-meals.jpg";
        else if (food.contains("margherita")) image = "margherita-pizza.jpg";
        else if (food.contains("farmhouse pizza")) image = "farmhouse-pizza.jpg";
        else if (food.contains("paneer butter masala")) image = "paneer-butter-masala.jpg";
        else if (food.contains("butter naan")) image = "butter-naan.jpg";
        else if (food.contains("veg burger")) image = "veg-burger.jpg";
        else if (food.contains("french fries")) image = "french-fries.jpg";
        else if (food.contains("veg biryani")) image = "veg-biryani.jpg";
        else if (food.contains("gobi manchurian")) image = "gobi-manchurian.jpg";
        else if (food.contains("chicken dum biryani")) image = "chicken-dum-biryani.jpg";
        else if (food.contains("veg dum biryani")) image = "veg-dum-biryani.jpg";
        else if (food.contains("paneer biryani")) image = "paneer-biryani.jpg";
        else if (food.contains("mutton biryani")) image = "mutton-biryani.jpg";
        else if (food.contains("chicken 65")) image = "chicken-65.jpg";
        else if (food.contains("chicken tikka")) image = "chicken-tikka.jpg";
        else if (food.contains("egg biryani")) image = "egg-biryani.jpg";
        else if (food.contains("chicken fried rice")) image = "chicken-fried-rice.jpg";
        else if (food.contains("raita")) image = "raita.jpg";
        else if (food.contains("double ka meetha")) image = "double-ka-meetha.jpg";

        return context + "/images/food/" + image;
    }
%>

<%
    Cart cart = (Cart) session.getAttribute("cart");
    String message = (String) session.getAttribute("cartMessage");
    String context = request.getContextPath();

    if (message != null) {
        session.removeAttribute("cartMessage");
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Cart | Foodify</title>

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
	position: sticky;
	top: 0;
	z-index: 100;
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

.nav-links a {
	font-size: 14px;
	font-weight: 600;
	color: #40594B;
	transition: 0.2s;
}

.nav-links a:hover {
	color: #174B38;
}

.nav-cart {
	background: #174B38;
	color: white !important;
	padding: 11px 20px;
	border-radius: 25px;
}

.nav-cart:hover {
	background: #103729;
}

/* HERO */
.hero {
	background: linear-gradient(120deg, #103729, #1D5941);
	color: white;
	padding: 62px 8%;
}

.hero small {
	color: #BFD8C7;
	letter-spacing: 3px;
	font-weight: 700;
	font-size: 12px;
}

.hero h1 {
	font-size: clamp(35px, 5vw, 50px);
	margin: 15px 0 10px;
}

.hero p {
	color: #DCE9DF;
	font-size: 16px;
}

/* CART SECTION */
.cart-section {
	padding: 55px 8% 85px;
	min-height: 400px;
}

.cart-heading {
	margin-bottom: 30px;
}

.cart-heading small {
	color: #527D63;
	font-weight: 800;
	letter-spacing: 2px;
	font-size: 12px;
}

.cart-heading h2 {
	font-size: 31px;
	margin: 10px 0;
}

.cart-heading p {
	color: #758278;
	font-size: 15px;
}

.message {
	background: #EAF3ED;
	color: #174B38;
	border: 1px solid #D3E5D8;
	padding: 14px 18px;
	border-radius: 12px;
	margin-bottom: 22px;
}

/* CART LAYOUT */
.cart-layout {
	display: grid;
	grid-template-columns: 1.7fr 1fr;
	gap: 28px;
	align-items: start;
}

.cart-list {
	display: flex;
	flex-direction: column;
	gap: 18px;
}

.cart-item {
	background: white;
	padding: 22px;
	border-radius: 18px;
	border: 1px solid #E8EEE9;
	box-shadow: 0 5px 22px rgba(23, 75, 56, 0.05);
	display: flex;
	gap: 22px;
	align-items: center;
	transition: 0.25s;
}

.cart-item:hover {
	box-shadow: 0 10px 28px rgba(23, 75, 56, 0.10);
	transform: translateY(-2px);
}

.item-image {
	width: 155px;
	height: 155px;
	flex-shrink: 0;
	border-radius: 14px;
	overflow: hidden;
	background: #EAF3ED;
}

.item-image img {
	width: 100%;
	height: 100%;
	object-fit: cover;
}

.item-details {
	flex: 1;
	min-width: 0;
}

.item-details h3 {
	font-size: 20px;
	margin-bottom: 10px;
	color: #193D30;
}

.item-price {
	color: #758278;
	font-size: 14px;
	margin-bottom: 18px;
}

.quantity-label {
	display: block;
	font-size: 13px;
	font-weight: 700;
	margin-bottom: 8px;
	color: #40594B;
}

.quantity-control {
	display: flex;
	align-items: center;
	gap: 12px;
	border: 1px solid #DCE7DE;
	border-radius: 30px;
	padding: 5px;
	width: fit-content;
	background: #F6F8F6;
}

.quantity-btn {
	width: 34px;
	height: 34px;
	border: none;
	border-radius: 50%;
	background: #174B38;
	color: white;
	font-size: 20px;
	cursor: pointer;
	transition: 0.2s;
}

.quantity-btn:hover {
	background: #103729;
}

.quantity-input {
	width: 40px;
	border: none;
	background: transparent;
	text-align: center;
	font-size: 16px;
	font-weight: 700;
	color: #193D30;
	outline: none;
	appearance: textfield;
}

.quantity-input::-webkit-inner-spin-button, .quantity-input::-webkit-outer-spin-button
	{
	-webkit-appearance: none;
}

.update-btn {
	margin-top: 12px;
	background: #EAF3ED;
	color: #174B38;
	border: 1px solid #D5E5D9;
	padding: 10px 19px;
	border-radius: 22px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.2s;
}

.update-btn:hover {
	background: #DCE9DF;
}

.item-subtotal {
	border-top: 1px solid #E8EEE9;
	padding-top: 13px;
	margin-top: 15px;
	font-size: 17px;
	font-weight: 800;
	color: #174B38;
}

.remove-btn {
	margin-top: 12px;
	border: none;
	background: transparent;
	color: #A04444;
	font-weight: 700;
	cursor: pointer;
	font-size: 13px;
}

.remove-btn:hover {
	text-decoration: underline;
}

/* ORDER SUMMARY */
.summary {
	background: white;
	border-radius: 18px;
	padding: 28px;
	border: 1px solid #E8EEE9;
	box-shadow: 0 5px 22px rgba(23, 75, 56, 0.06);
	position: sticky;
	top: 100px;
}

.summary-label {
	color: #527D63;
	font-size: 12px;
	font-weight: 800;
	letter-spacing: 2px;
}

.summary h2 {
	font-size: 24px;
	margin: 10px 0 25px;
}

.summary-row {
	display: flex;
	justify-content: space-between;
	gap: 15px;
	margin: 18px 0;
	color: #758278;
	font-size: 14px;
}

.summary-row strong {
	color: #193D30;
}

.summary-total {
	border-top: 1px solid #E1EAE3;
	padding-top: 20px;
	margin-top: 22px;
	display: flex;
	justify-content: space-between;
	gap: 15px;
	font-size: 20px;
	font-weight: 800;
	color: #174B38;
}

.checkout-btn {
	display: block;
	text-align: center;
	background: #174B38;
	color: white;
	padding: 15px;
	border-radius: 28px;
	margin-top: 26px;
	font-weight: 700;
	transition: 0.2s;
}

.checkout-btn:hover {
	background: #103729;
	transform: translateY(-1px);
}

.clear-btn {
	width: 100%;
	padding: 13px;
	margin-top: 12px;
	border: 1px solid #DCE7DE;
	border-radius: 25px;
	background: white;
	color: #A04444;
	font-weight: 700;
	cursor: pointer;
	transition: 0.2s;
}

.clear-btn:hover {
	background: #FFF4F2;
	border-color: #E8C9C4;
}

.secure-note {
	text-align: center;
	font-size: 12px;
	color: #89958C;
	margin-top: 17px;
}

/* EMPTY CART */
.empty-cart {
	background: white;
	padding: 75px 25px;
	text-align: center;
	border-radius: 20px;
	border: 1px solid #E8EEE9;
	box-shadow: 0 5px 22px rgba(23, 75, 56, 0.05);
}

.empty-icon {
	font-size: 55px;
	margin-bottom: 15px;
}

.empty-cart h2 {
	font-size: 27px;
	margin-bottom: 12px;
}

.empty-cart p {
	color: #758278;
	margin-bottom: 25px;
	line-height: 1.6;
}

.shop-btn {
	display: inline-block;
	padding: 14px 28px;
	border-radius: 25px;
	background: #174B38;
	color: white;
	font-weight: 700;
	transition: 0.2s;
}

.shop-btn:hover {
	background: #103729;
}

/* FOOTER */
.footer {
	background: #103729;
	color: #F5F8F5;
	padding: 35px 8%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 20px;
	flex-wrap: wrap;
}

.footer .logo {
	color: white;
}

.footer p {
	color: #C5D8CB;
	font-size: 13px;
}

/* RESPONSIVE */
@media ( max-width : 950px) {
	.cart-layout {
		grid-template-columns: 1fr;
	}
	.summary {
		position: static;
	}
}

@media ( max-width : 650px) {
	.navbar {
		flex-direction: column;
		gap: 17px;
	}
	.nav-links {
		gap: 13px;
		flex-wrap: wrap;
		justify-content: center;
	}
	.hero {
		padding: 45px 6%;
	}
	.cart-section {
		padding: 35px 5% 55px;
	}
	.cart-item {
		padding: 16px;
		gap: 14px;
		align-items: flex-start;
	}
	.item-image {
		width: 105px;
		height: 115px;
	}
	.item-details h3 {
		font-size: 17px;
	}
	.summary {
		padding: 22px;
	}
	.footer {
		justify-content: center;
		text-align: center;
	}
}

@media ( max-width : 400px) {
	.cart-item {
		flex-direction: column;
	}
	.item-image {
		width: 100%;
		height: 180px;
	}
}
</style>
</head>

<body>

	<!-- NAVBAR -->
	<nav class="navbar">

		<a href="<%= context %>/index.jsp" class="logo"> Foodify </a>

		<div class="nav-links">
			<a href="<%= context %>/restaurants">Restaurants</a> <a
				href="<%= context %>/cart" class="nav-cart">My Cart</a> <a
				href="<%= context %>/my-orders">My Orders</a> <a
				href="<%= context %>/my-favorites">My Favourites</a> <a
				href="<%= context %>/profile">My Profile</a> <a
				href="<%= context %>/help.jsp">Help</a>
		</div>

	</nav>

	<!-- HERO -->
	<section class="hero">
		<small>YOUR FOOD JOURNEY</small>
		<h1>Your Shopping Cart</h1>
		<p>Your favourite meals are just one step away.</p>
	</section>

	<!-- CART CONTENT -->
	<section class="cart-section">

		<%
    if (message != null) {
%>
		<p class="message">
			<%= escapeHtml(message) %>
		</p>
		<%
    }

    if (cart != null && !cart.isEmpty()) {
        Map<Integer, CartItem> items = cart.getItems();
%>

		<div class="cart-heading">
			<small>ALMOST THERE</small>
			<h2>Selected Items</h2>
			<p>Review your delicious choices before checkout.</p>
		</div>

		<div class="cart-layout">

			<!-- CART ITEMS -->
			<div class="cart-list">

				<%
            for (CartItem item : items.values()) {
        %>

				<div class="cart-item">

					<div class="item-image">
						<img src="<%= getFoodImage(item.getName(), context) %>"
							alt="<%= escapeHtml(item.getName()) %>"
							onerror="this.onerror=null;this.src='<%= context %>/images/food/default-food.jpg';">
					</div>

					<div class="item-details">

						<h3><%= escapeHtml(item.getName()) %></h3>

						<p class="item-price">
							Price per item: ₹<%= item.getPrice() %>
						</p>

						<!-- UPDATE QUANTITY -->
						<form action="<%= context %>/cart" method="post">

							<input type="hidden" name="action" value="update"> <input
								type="hidden" name="menuId" value="<%= item.getMenuId() %>">

							<label class="quantity-label"> Choose quantity </label>

							<div class="quantity-control">

								<button type="button" class="quantity-btn"
									onclick="changeQuantity(this, -1)">−</button>

								<input type="number" class="quantity-input" name="quantity"
									value="<%= item.getQuantity() %>" min="1" max="99" required>

								<button type="button" class="quantity-btn"
									onclick="changeQuantity(this, 1)">+</button>

							</div>

							<button type="submit" class="update-btn">Update Cart</button>

						</form>

						<p class="item-subtotal">
							Subtotal: ₹<%= item.getTotalPrice() %>
						</p>

						<!-- REMOVE ITEM -->
						<form action="<%= context %>/cart" method="post">

							<input type="hidden" name="action" value="remove"> <input
								type="hidden" name="menuId" value="<%= item.getMenuId() %>">

							<button type="submit" class="remove-btn">Remove Item</button>

						</form>

					</div>

				</div>

				<%
            }
        %>

			</div>

			<!-- ORDER SUMMARY -->
			<div class="summary">

				<span class="summary-label">YOUR ORDER</span>

				<h2>Order Summary</h2>

				<div class="summary-row">
					<span>Different items</span> <strong><%= items.size() %></strong>
				</div>

				<div class="summary-row">
					<span>Subtotal</span> <strong>₹<%= cart.getTotalAmount() %></strong>
				</div>

				<div class="summary-row">
					<span>Delivery charges</span> <strong>At checkout</strong>
				</div>

				<div class="summary-total">
					<span>Subtotal</span> <span>₹<%= cart.getTotalAmount() %></span>
				</div>

				<a href="<%= context %>/checkout" class="checkout-btn"> Proceed
					to Checkout → </a>

				<!-- CLEAR CART -->
				<form action="<%= context %>/cart" method="post"
					onsubmit="return confirm('Are you sure you want to clear your cart?');">

					<input type="hidden" name="action" value="clear">

					<button type="submit" class="clear-btn">Clear Cart</button>

				</form>

				<p class="secure-note">Review your order before confirming
					checkout.</p>

			</div>

		</div>

		<%
    } else {
%>

		<!-- EMPTY CART -->
		<div class="empty-cart">

			<div class="empty-icon">🛒</div>

			<h2>Your cart is empty!</h2>

			<p>Looks like you haven't added anything delicious yet. Let's
				find something tasty.</p>

			<a href="<%= context %>/restaurants" class="shop-btn"> Explore
				Restaurants </a>

		</div>

		<%
    }
%>

	</section>

	<!-- FOOTER -->
	<footer class="footer">

		<a href="<%= context %>/index.jsp" class="logo"> Foodify </a>

		<p>Discover good food. Celebrate every bite.</p>

		<p>© 2026 Foodify. All rights reserved.</p>

	</footer>

	<script>
function changeQuantity(button, change) {

    const control = button.parentElement;
    const input = control.querySelector("input");

    let quantity = parseInt(input.value) || 1;

    quantity += change;

    if (quantity < 1) {
        quantity = 1;
    }

    if (quantity > 99) {
        quantity = 99;
    }

    input.value = quantity;
}
</script>

</body>
</html>
