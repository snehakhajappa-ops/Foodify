<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.foodify.model.Restaurant"%>

<%
    Restaurant restaurant =
        (Restaurant) request.getAttribute("restaurant");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Foodify - Edit Restaurant</title>
</head>
<body>

	<h1>Edit Restaurant</h1>

	<form action="<%= request.getContextPath() %>/admin/edit-restaurant"
		method="post">

		<input type="hidden" name="restaurantId"
			value="<%= restaurant.getRestaurantId() %>"> <label>Restaurant
			Name:</label> <input type="text" name="name"
			value="<%= restaurant.getName() %>" required> <br>
		<br> <label>Address:</label> <input type="text" name="address"
			value="<%= restaurant.getAddress() %>" required> <br>
		<br> <label>Phone:</label> <input type="text" name="phone"
			value="<%= restaurant.getPhone() %>" required> <br>
		<br> <label>Cuisine Type:</label> <input type="text"
			name="cuisineType" value="<%= restaurant.getCuisineType() %>"
			required> <br>
		<br> <label>Rating:</label> <input type="number" name="rating"
			min="0" max="5" step="0.1" value="<%= restaurant.getRating() %>"
			required> <br>
		<br>

		<button type="submit">Update Restaurant</button>

	</form>

	<br>

	<a href="<%= request.getContextPath() %>/admin/restaurants"> Back
		to Restaurants </a>

</body>
</html>