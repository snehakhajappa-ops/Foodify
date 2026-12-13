
package com.foodify.servlet;

import java.io.IOException;

import com.foodify.dao.OrderDao;
import com.foodify.model.Order;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/order-details")
public class AdminOrderDetailsServlet extends HttpServlet {

	private OrderDao orderDao;

	@Override
	public void init() {
		orderDao = new OrderDao();
	}

	@Override
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response)
					throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Check whether user is logged in
		if (session == null || session.getAttribute("user") == null) {
			response.sendRedirect(
					request.getContextPath() + "/login.jsp");
			return;
		}

		User user = (User) session.getAttribute("user");

		// Only admin can view order details
		if (!"admin".equalsIgnoreCase(user.getRole())) {
			response.sendError(
					HttpServletResponse.SC_FORBIDDEN,
					"Access denied. Admin only.");
			return;
		}

		try {

			int orderId = Integer.parseInt(
					request.getParameter("orderId"));

			// Fetch complete order with food items
			Order order = orderDao.getAllOrders()
					.stream()
					.filter(o -> o.getOrderId() == orderId)
					.findFirst()
					.orElse(null);

			if (order == null) {
				response.sendError(
						HttpServletResponse.SC_NOT_FOUND,
						"Order not found.");
				return;
			}

			request.setAttribute("order", order);

			request.getRequestDispatcher(
					"/admin-order-details.jsp").forward(request, response);

		} catch (NumberFormatException e) {

			response.sendError(
					HttpServletResponse.SC_BAD_REQUEST,
					"Invalid order ID.");
		}
	}
}
