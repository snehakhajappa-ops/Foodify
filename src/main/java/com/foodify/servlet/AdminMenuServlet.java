
package com.foodify.servlet;

import java.io.IOException;
import java.util.List;

import com.foodify.dao.MenuDao;
import com.foodify.model.Menu;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/menu")
public class AdminMenuServlet extends HttpServlet {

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

		List<Menu> menuList = menuDao.getAllMenuItems();

		request.setAttribute("menuList", menuList);

		request.getRequestDispatcher("/admin-menu.jsp")
		.forward(request, response);
	}
}
