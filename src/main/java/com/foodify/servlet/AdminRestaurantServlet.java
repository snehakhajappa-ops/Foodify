
package com.foodify.servlet;

import java.io.IOException;
import java.util.List;

import com.foodify.dao.RestaurantDao;
import com.foodify.model.Restaurant;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/restaurants")
public class AdminRestaurantServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private RestaurantDao restaurantDao;

	@Override
	public void init() {
		restaurantDao = new RestaurantDao();
	}

	@Override
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response)
					throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("user") == null) {
			response.sendRedirect(
					request.getContextPath() + "/login.jsp");
			return;
		}

		User user = (User) session.getAttribute("user");

		if (!"admin".equalsIgnoreCase(user.getRole())) {
			response.sendRedirect(
					request.getContextPath() + "/restaurants");
			return;
		}

		List<Restaurant> restaurants =
				restaurantDao.getAllRestaurants();

		request.setAttribute("restaurants", restaurants);

		request.getRequestDispatcher("/admin-restaurants.jsp")
		.forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response)
					throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("user") == null) {
			response.sendRedirect(
					request.getContextPath() + "/login.jsp");
			return;
		}

		User user = (User) session.getAttribute("user");

		if (!"admin".equalsIgnoreCase(user.getRole())) {
			response.sendRedirect(
					request.getContextPath() + "/restaurants");
			return;
		}

		String name = request.getParameter("name");
		String address = request.getParameter("address");
		String phone = request.getParameter("phone");
		String cuisineType = request.getParameter("cuisineType");

		String ratingText = request.getParameter("rating");

		try {

			double rating = Double.parseDouble(ratingText);

			Restaurant restaurant = new Restaurant();

			restaurant.setName(name);
			restaurant.setAddress(address);
			restaurant.setPhone(phone);
			restaurant.setCuisineType(cuisineType);
			restaurant.setRating(rating);
			restaurant.setActive(true);

			boolean success = restaurantDao.addRestaurant(restaurant);

			if (success) {
				response.sendRedirect(
						request.getContextPath() + "/admin/restaurants");
			} else {
				response.sendRedirect(
						request.getContextPath() + "/admin/restaurants?error=1");
			}

		} catch (NumberFormatException e) {

			response.sendRedirect(
					request.getContextPath() + "/admin/restaurants?error=1");
		}
	}

}
