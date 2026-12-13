
package com.foodify.servlet;

import java.io.IOException;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import com.foodify.dao.RestaurantDao;
import com.foodify.dao.ReviewDao;
import com.foodify.dao.FavoriteDao;

import com.foodify.model.Restaurant;
import com.foodify.model.Review;
import com.foodify.model.Favorite;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private RestaurantDao restaurantDao;
	private ReviewDao reviewDao;
	private FavoriteDao favoriteDao;

	@Override
	public void init() {
		restaurantDao = new RestaurantDao();
		reviewDao = new ReviewDao();
		favoriteDao = new FavoriteDao();
	}

	@Override
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response)
					throws ServletException, IOException {

		// Get all restaurants
		List<Restaurant> restaurants =
				restaurantDao.getAllRestaurants();

		// Store reviews for each restaurant
		Map<Integer, List<Review>> reviewsByRestaurant =
				new HashMap<>();

		for (Restaurant restaurant : restaurants) {

			List<Review> reviews =
					reviewDao.getReviewsByRestaurantId(
							restaurant.getRestaurantId());

			reviewsByRestaurant.put(
					restaurant.getRestaurantId(), reviews);
		}

		// Store favourite restaurant IDs for the logged-in user
		Set<Integer> favoriteRestaurantIds = new HashSet<>();

		HttpSession session = request.getSession(false);

		if (session != null && session.getAttribute("user") != null) {

			User user = (User) session.getAttribute("user");

			List<Favorite> favorites =
					favoriteDao.getFavoritesByUserId(user.getUserId());

			for (Favorite favorite : favorites) {
				favoriteRestaurantIds.add(
						favorite.getRestaurantId());
			}
		}

		// Send restaurant, review and favourite data to JSP
		request.setAttribute("restaurants", restaurants);

		request.setAttribute(
				"reviewsByRestaurant", reviewsByRestaurant);

		request.setAttribute(
				"favoriteRestaurantIds", favoriteRestaurantIds);

		// Open restaurant page
		request.getRequestDispatcher("/restaurant.jsp")
		.forward(request, response);
	}
}
