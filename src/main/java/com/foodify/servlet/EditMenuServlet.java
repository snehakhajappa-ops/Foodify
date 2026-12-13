
package com.foodify.servlet;

import java.io.IOException;
import java.util.List;

import com.foodify.dao.MenuDao;
import com.foodify.dao.RestaurantDao;
import com.foodify.model.Menu;
import com.foodify.model.Restaurant;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/edit-menu")
public class EditMenuServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private MenuDao menuDao;
	private RestaurantDao restaurantDao;

	@Override
	public void init() {
		menuDao = new MenuDao();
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
			int menuId = Integer.parseInt(request.getParameter("id"));

			Menu menu = menuDao.getMenuById(menuId);

			if (menu == null) {
				response.sendRedirect(request.getContextPath() + "/admin/menu");
				return;
			}

			List<Restaurant> restaurants = restaurantDao.getAllRestaurants();

			request.setAttribute("menu", menu);
			request.setAttribute("restaurants", restaurants);

			request.getRequestDispatcher("/edit-menu.jsp")
			.forward(request, response);

		} catch (NumberFormatException e) {
			response.sendRedirect(request.getContextPath() + "/admin/menu");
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
			int menuId = Integer.parseInt(request.getParameter("menuId"));
			int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));

			String name = request.getParameter("name");
			String description = request.getParameter("description");
			double price = Double.parseDouble(request.getParameter("price"));
			String category = request.getParameter("category");
			String imagePath = request.getParameter("imagePath");
			boolean available = "true".equals(request.getParameter("available"));

			if (name == null || name.trim().isEmpty()
					|| category == null || category.trim().isEmpty()
					|| price <= 0) {

				response.sendRedirect(
						request.getContextPath() + "/admin/edit-menu?id=" + menuId);
				return;
			}

			Menu menu = new Menu();

			menu.setMenuId(menuId);
			menu.setRestaurantId(restaurantId);
			menu.setName(name);
			menu.setDescription(description);
			menu.setPrice(price);
			menu.setCategory(category);
			menu.setImagePath(imagePath);
			menu.setAvailable(available);

			boolean updated = menuDao.updateMenuItem(menu);

			if (updated) {
				response.sendRedirect(
						request.getContextPath() + "/admin/menu?updated=1");
			} else {
				response.sendRedirect(
						request.getContextPath() + "/admin/edit-menu?id=" + menuId);
			}

		} catch (NumberFormatException e) {
			response.sendRedirect(request.getContextPath() + "/admin/menu");
		}
	}
}
