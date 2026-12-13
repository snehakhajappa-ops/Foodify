
package com.foodify.servlet;

import java.io.IOException;
import java.util.List;
import java.util.ArrayList;

import com.foodify.dao.FavoriteDao;
import com.foodify.dao.RestaurantDao;
import com.foodify.model.Favorite;
import com.foodify.model.Restaurant;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/my-favorites")
public class FavoriteListServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private FavoriteDao favoriteDao;
	private RestaurantDao restaurantDao;

	@Override
	public void init() {

		favoriteDao = new FavoriteDao();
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

		List<Favorite> favorites =
				favoriteDao.getFavoritesByUserId(user.getUserId());

		List<Restaurant> favoriteRestaurants =
				new ArrayList<>();

		for (Favorite favorite : favorites) {

			Restaurant restaurant =
					restaurantDao.getRestaurantById(
							favorite.getRestaurantId());

			if (restaurant != null) {
				favoriteRestaurants.add(restaurant);
			}
		}

		request.setAttribute(
				"favoriteRestaurants", favoriteRestaurants);

		request.getRequestDispatcher("/my-favorites.jsp")
		.forward(request, response);
	}
}
