
package com.foodify.servlet;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import com.foodify.dao.OrderDao;
import com.foodify.model.Order;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/orders")
public class AdminOrdersServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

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

		if (session == null || session.getAttribute("user") == null) {
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		User user = (User) session.getAttribute("user");

		if (!"admin".equalsIgnoreCase(user.getRole())) {
			response.sendRedirect(request.getContextPath() + "/restaurants");
			return;
		}

		List<Order> orders = orderDao.getAllOrders();

		// Search by Order ID or Customer ID
		String search = request.getParameter("search");

		if (search != null && !search.trim().isEmpty()) {

			String keyword = search.trim();

			try {
				int searchId = Integer.parseInt(keyword);

				orders.removeIf(order ->
				order.getOrderId() != searchId
				&& order.getUserId() != searchId
						);

			} catch (NumberFormatException e) {
				orders.clear();
			}
		}

		// Filter by order status
		String status = request.getParameter("status");

		if (status != null && !status.trim().isEmpty()
				&& !"all".equalsIgnoreCase(status)) {

			orders.removeIf(order ->
			order.getOrderStatus() == null
			|| !order.getOrderStatus().equalsIgnoreCase(status)
					);
		}

		// Filter by start date and end date
		String startDate = request.getParameter("startDate");
		String endDate = request.getParameter("endDate");

		try {

			if (startDate != null && !startDate.trim().isEmpty()) {

				Date fromDate = Date.valueOf(startDate);

				orders.removeIf(order ->
				order.getOrderDate() == null
				|| order.getOrderDate().before(fromDate)
						);
			}

			if (endDate != null && !endDate.trim().isEmpty()) {

				Date toDate = Date.valueOf(endDate);

				orders.removeIf(order ->
				order.getOrderDate() == null
				|| order.getOrderDate().after(
						new java.sql.Timestamp(
								toDate.getTime() + 86400000L - 1
								)
						)
						);
			}

		} catch (IllegalArgumentException e) {

			request.setAttribute("dateError",
					"Invalid date selected. Please select valid dates.");
		}

		request.setAttribute("orders", orders);
		request.setAttribute("search", search);
		request.setAttribute("selectedStatus", status);
		request.setAttribute("startDate", startDate);
		request.setAttribute("endDate", endDate);

		request.getRequestDispatcher("/admin-orders.jsp")
		.forward(request, response);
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

			int orderId = Integer.parseInt(
					request.getParameter("orderId"));

			String status = request.getParameter("status");

			boolean updated = orderDao.updateOrderStatus(orderId, status);

			if (updated) {
				response.sendRedirect(
						request.getContextPath() + "/admin/orders?updated=1");
			} else {
				response.sendRedirect(
						request.getContextPath() + "/admin/orders?error=1");
			}

		} catch (Exception e) {

			e.printStackTrace();

			response.sendRedirect(
					request.getContextPath() + "/admin/orders?error=1");
		}
	}
}
