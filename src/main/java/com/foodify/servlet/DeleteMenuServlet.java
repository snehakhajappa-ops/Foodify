
package com.foodify.servlet;

import java.io.IOException;

import com.foodify.dao.MenuDao;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/delete-menu")
public class DeleteMenuServlet extends HttpServlet {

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

			boolean deleted = menuDao.deleteMenuItem(menuId);

			if (deleted) {
				response.sendRedirect(
						request.getContextPath() + "/admin/menu?deleted=1");
			} else {
				response.sendRedirect(
						request.getContextPath() + "/admin/menu?error=1");
			}

		} catch (NumberFormatException e) {
			response.sendRedirect(
					request.getContextPath() + "/admin/menu?error=1");
		}
	}
}
