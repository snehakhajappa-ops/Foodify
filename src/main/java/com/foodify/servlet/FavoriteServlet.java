
package com.foodify.servlet;

import java.io.IOException;

import com.foodify.dao.FavoriteDao;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/favorite")
public class FavoriteServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private FavoriteDao favoriteDao;

	@Override
	public void init() {
		favoriteDao = new FavoriteDao();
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

		try {

			int restaurantId = Integer.parseInt(
					request.getParameter("restaurantId"));

			String action = request.getParameter("action");

			if ("add".equals(action)) {

				favoriteDao.addFavorite(
						user.getUserId(), restaurantId);

			} else if ("remove".equals(action)) {

				favoriteDao.removeFavorite(
						user.getUserId(), restaurantId);
			}

			response.sendRedirect(
					request.getContextPath() + "/restaurants");

		} catch (NumberFormatException e) {

			response.sendError(
					HttpServletResponse.SC_BAD_REQUEST,
					"Invalid restaurant ID");
		}
	}
}
