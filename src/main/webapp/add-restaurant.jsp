
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Foodify - Add Restaurant</title>
</head>
<body>

	<h1>Add New Restaurant</h1>

	<form action="<%= request.getContextPath() %>/admin/restaurants"
		method="post">

		<label>Restaurant Name:</label> <input type="text" name="name"
			required> <br>
		<br> <label>Address:</label> <input type="text" name="address"
			required> <br>
		<br> <label>Phone:</label> <input type="text" name="phone"
			required> <br>
		<br> <label>Cuisine Type:</label> <input type="text"
			name="cuisineType" required> <br>
		<br> <label>Rating:</label> <input type="number" name="rating"
			min="0" max="5" step="0.1" required> <br>
		<br>

		<button type="submit">Add Restaurant</button>

	</form>

	<p>
		<a href="<%= request.getContextPath() %>/admin/restaurants"> Back
			to Restaurants </a>
	</p>

</body>
</html>
