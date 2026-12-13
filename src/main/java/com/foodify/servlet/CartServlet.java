
package com.foodify.servlet;

import java.io.IOException;
import java.util.List;

import com.foodify.dao.MenuDao;
import com.foodify.model.Cart;
import com.foodify.model.CartItem;
import com.foodify.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private MenuDao menuDao;

	@Override
	public void init() {
		menuDao = new MenuDao();
	}

	@Override
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response)
					throws ServletException, IOException {

		HttpSession session = request.getSession();

		Cart cart = (Cart) session.getAttribute("cart");

		if (cart == null) {
			cart = new Cart();
			session.setAttribute("cart", cart);
		}

		String action = request.getParameter("action");

		try {

			if ("add".equals(action)) {

				int menuId = Integer.parseInt(
						request.getParameter("menuId"));

				int restaurantId = Integer.parseInt(
						request.getParameter("restaurantId"));

				int quantity = Integer.parseInt(
						request.getParameter("quantity"));

				if (menuId <= 0 || restaurantId <= 0 || quantity <= 0) {
					response.sendError(
							HttpServletResponse.SC_BAD_REQUEST,
							"Invalid food item or quantity.");
					return;
				}

				if (!cart.isEmpty()) {

					int existingRestaurantId =
							cart.getItems().values().iterator()
							.next().getRestaurantId();

					if (existingRestaurantId != restaurantId) {
						session.setAttribute("cartMessage",
								"Please complete or clear your current cart before ordering from another restaurant.");

						response.sendRedirect(
								request.getContextPath() + "/cart");
						return;
					}
				}

				List<Menu> menuList =
						menuDao.getMenuByRestaurantId(restaurantId);

				Menu selectedMenu = null;

				for (Menu menu : menuList) {

					if (menu.getMenuId() == menuId) {
						selectedMenu = menu;
						break;
					}
				}

				if (selectedMenu == null) {
					response.sendError(
							HttpServletResponse.SC_NOT_FOUND,
							"Food item not found.");
					return;
				}

				CartItem cartItem = new CartItem(
						selectedMenu.getMenuId(),
						selectedMenu.getRestaurantId(),
						selectedMenu.getName(),
						selectedMenu.getPrice(),
						quantity);

				cart.addItem(cartItem);

			} else if ("update".equals(action)) {

				int menuId = Integer.parseInt(
						request.getParameter("menuId"));

				int quantity = Integer.parseInt(
						request.getParameter("quantity"));

				cart.updateQuantity(menuId, quantity);

			} else if ("remove".equals(action)) {

				int menuId = Integer.parseInt(
						request.getParameter("menuId"));

				cart.removeItem(menuId);

			} else if ("clear".equals(action)) {

				cart.clear();

			}

			response.sendRedirect(
					request.getContextPath() + "/cart");

		} catch (NumberFormatException e) {

			response.sendError(
					HttpServletResponse.SC_BAD_REQUEST,
					"Invalid input. Please enter valid numbers.");
		}
	}

	@Override
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response)
					throws ServletException, IOException {

		request.getRequestDispatcher("/cart.jsp")
		.forward(request, response);
	}
}
