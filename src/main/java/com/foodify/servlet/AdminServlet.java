
package com.foodify.servlet;

import java.io.IOException;

import com.foodify.dao.AdminDashboardDao;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin")

public class AdminServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminDashboardDao dashboardDao;

	@Override
	public void init() {
		dashboardDao = new AdminDashboardDao();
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

		if (!"admin".equalsIgnoreCase(user.getRole())) {
			response.sendRedirect(
					request.getContextPath() + "/restaurants");
			return;
		}

		// Existing dashboard statistics
		request.setAttribute("totalCustomers",
				dashboardDao.getTotalCustomers());

		request.setAttribute("totalRestaurants",
				dashboardDao.getTotalRestaurants());

		request.setAttribute("totalOrders",
				dashboardDao.getTotalOrders());

		request.setAttribute("totalRevenue",
				dashboardDao.getTotalRevenue());

		// New sales analytics
		request.setAttribute("monthlyRevenue",
				dashboardDao.getMonthlyRevenue());

		request.setAttribute("orderStatusSummary",
				dashboardDao.getOrderStatusSummary());

		request.setAttribute("topRestaurants",
				dashboardDao.getTopRestaurants());

		request.getRequestDispatcher("/admin-dashboard.jsp")
		.forward(request, response);
	}
}
