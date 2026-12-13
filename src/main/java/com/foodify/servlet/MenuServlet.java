package com.foodify.servlet;

import java.io.IOException;
import java.util.List;

import com.foodify.dao.MenuDao;
import com.foodify.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private MenuDao menuDao;

	@Override
	public void init() {
		menuDao = new MenuDao();
	}

	@Override
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response)
					throws ServletException, IOException {

		String restaurantIdParameter =
				request.getParameter("restaurantId");

		if (restaurantIdParameter == null) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST,
					"Restaurant ID is required.");
			return;
		}

		try {
			int restaurantId = Integer.parseInt(restaurantIdParameter);

			if (restaurantId <= 0) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST,
						"Invalid restaurant ID.");
				return;
			}

			List<Menu> menuList =
					menuDao.getMenuByRestaurantId(restaurantId);

			request.setAttribute("menuList", menuList);
			request.setAttribute("restaurantId", restaurantId);

			request.getRequestDispatcher("/menu.jsp")
			.forward(request, response);

		} catch (NumberFormatException e) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST,
					"Restaurant ID must be a number.");
		}
	}
}