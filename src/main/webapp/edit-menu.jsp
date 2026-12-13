
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.foodify.model.Menu"%>
<%@ page import="com.foodify.model.Restaurant"%>

<%
    Menu menu = (Menu) request.getAttribute("menu");
    List<Restaurant> restaurants =
        (List<Restaurant>) request.getAttribute("restaurants");

    if (menu == null) {
        response.sendRedirect(request.getContextPath() + "/admin/menu");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Foodify - Edit Menu Item</title>
</head>
<body>

	<h1>Edit Food Item</h1>

	<form action="<%= request.getContextPath() %>/admin/edit-menu"
		method="post">

		<input type="hidden" name="menuId" value="<%= menu.getMenuId() %>">

		<label>Select Restaurant:</label> <select name="restaurantId" required>

			<%
                if (restaurants != null) {
                    for (Restaurant restaurant : restaurants) {
            %>

			<option value="<%= restaurant.getRestaurantId() %>"
				<%= restaurant.getRestaurantId() == menu.getRestaurantId()
                        ? "selected" : "" %>>
				<%= restaurant.getName() %>
			</option>

			<%
                    }
                }
            %>

		</select> <br>
		<br> <label>Food Item Name:</label> <input type="text"
			name="name" value="<%= menu.getName() %>" required> <br>
		<br> <label>Description:</label>
		<textarea name="description" required><%= menu.getDescription() %></textarea>

		<br>
		<br> <label>Price:</label> <input type="number" name="price"
			value="<%= menu.getPrice() %>" min="1" step="0.01" required>

		<br>
		<br> <label>Category:</label> <input type="text" name="category"
			value="<%= menu.getCategory() %>" required> <br>
		<br> <label>Image Path:</label> <input type="text"
			name="imagePath"
			value="<%= menu.getImagePath() == null ? "" : menu.getImagePath() %>">

		<br>
		<br> <label>Availability:</label> <select name="available">
			<option value="true" <%= menu.isAvailable() ? "selected" : "" %>>
				Available</option>

			<option value="false" <%= !menu.isAvailable() ? "selected" : "" %>>
				Unavailable</option>
		</select> <br>
		<br>

		<button type="submit">Update Food Item</button>

	</form>

	<br>

	<a href="<%= request.getContextPath() %>/admin/menu"> Back to
		Manage Menu </a>

</body>
</html>
