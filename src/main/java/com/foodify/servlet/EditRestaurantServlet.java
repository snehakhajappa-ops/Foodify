package com.foodify.servlet;

import java.io.IOException;

import com.foodify.dao.RestaurantDao;
import com.foodify.model.Restaurant;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/edit-restaurant")
public class EditRestaurantServlet extends HttpServlet {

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
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		User user = (User) session.getAttribute("user");

		if (!"admin".equalsIgnoreCase(user.getRole())) {
			response.sendRedirect(request.getContextPath() + "/restaurants");
			return;
		}

		try {
			int restaurantId = Integer.parseInt(
					request.getParameter("id"));

			Restaurant restaurant =
					restaurantDao.getRestaurantById(restaurantId);

			if (restaurant == null) {
				response.sendRedirect(
						request.getContextPath() + "/admin/restaurants");
				return;
			}

			request.setAttribute("restaurant", restaurant);

			request.getRequestDispatcher("/edit-restaurant.jsp")
			.forward(request, response);

		} catch (NumberFormatException e) {
			response.sendRedirect(
					request.getContextPath() + "/admin/restaurants");
		}
	}
	@Override
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response)
					throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("user") == null) {
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		User user = (User) session.getAttribute("user");

		if (!"admin".equalsIgnoreCase(user.getRole())) {
			response.sendRedirect(request.getContextPath() + "/restaurants");
			return;
		}

		try {
			int restaurantId = Integer.parseInt(
					request.getParameter("restaurantId"));

			String name = request.getParameter("name");
			String address = request.getParameter("address");
			String phone = request.getParameter("phone");
			String cuisineType = request.getParameter("cuisineType");
			double rating = Double.parseDouble(
					request.getParameter("rating"));

			if (name == null || name.trim().isEmpty()
					|| address == null || address.trim().isEmpty()
					|| phone == null || phone.trim().isEmpty()
					|| cuisineType == null || cuisineType.trim().isEmpty()
					|| rating < 0 || rating > 5) {

				response.sendRedirect(
						request.getContextPath() + "/admin/restaurants?error=1");
				return;
			}

			Restaurant restaurant = new Restaurant();

			restaurant.setRestaurantId(restaurantId);
			restaurant.setName(name.trim());
			restaurant.setAddress(address.trim());
			restaurant.setPhone(phone.trim());
			restaurant.setCuisineType(cuisineType.trim());
			restaurant.setRating(rating);

			boolean success = restaurantDao.updateRestaurant(restaurant);

			if (success) {
				response.sendRedirect(
						request.getContextPath() + "/admin/restaurants?updated=1");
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