
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.foodify.model.Restaurant"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Foodify - Add Menu Item</title>
</head>
<body>

	<h1>Add New Food Item</h1>

	<%
        if ("1".equals(request.getParameter("error"))) {
    %>
	<p style="color: red;">Please enter valid food item details.</p>
	<%
        }
    %>

	<form action="<%= request.getContextPath() %>/admin/add-menu"
		method="post">

		<label>Select Restaurant:</label> <select name="restaurantId" required>

			<%
                List<Restaurant> restaurants =
                    (List<Restaurant>) request.getAttribute("restaurants");

                if (restaurants != null) {
                    for (Restaurant restaurant : restaurants) {
            %>

			<option value="<%= restaurant.getRestaurantId() %>">
				<%= restaurant.getName() %>
			</option>

			<%
                    }
                }
            %>

		</select> <br>
		<br> <label>Food Item Name:</label> <input type="text"
			name="name" required> <br>
		<br> <label>Description:</label>
		<textarea name="description" required></textarea>

		<br>
		<br> <label>Price:</label> <input type="number" name="price"
			min="1" step="0.01" required> <br>
		<br> <label>Category:</label> <input type="text" name="category"
			required> <br>
		<br> <label>Image Path:</label> <input type="text"
			name="imagePath"> <br>
		<br>

		<button type="submit">Add Food Item</button>

	</form>

	<br>

	<a href="<%= request.getContextPath() %>/admin/menu"> Back to
		Manage Menu </a>

</body>
</html>
