package com.foodify.servlet;

import java.io.IOException;

import com.foodify.dao.RestaurantDao;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/delete-restaurant")
public class DeleteRestaurantServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private RestaurantDao restaurantDao;

	@Override
	public void init() {
		restaurantDao = new RestaurantDao();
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

			boolean success =
					restaurantDao.deleteRestaurant(restaurantId);

			if (success) {
				response.sendRedirect(
						request.getContextPath() + "/admin/restaurants?deleted=1");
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