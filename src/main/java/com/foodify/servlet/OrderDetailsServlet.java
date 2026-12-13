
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

@WebServlet("/order-details")
public class OrderDetailsServlet extends HttpServlet {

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

		// Check customer login
		if (session == null || session.getAttribute("user") == null) {
			response.sendRedirect(
					request.getContextPath() + "/login.jsp");
			return;
		}

		User user = (User) session.getAttribute("user");

		try {

			int orderId = Integer.parseInt(
					request.getParameter("orderId"));

			// Retrieve only this customer's order
			Order order = orderDao.getOrderById(
					orderId, user.getUserId());

			if (order == null) {
				response.sendError(
						HttpServletResponse.SC_NOT_FOUND,
						"Order not found.");
				return;
			}

			request.setAttribute("order", order);

			request.getRequestDispatcher(
					"/order-details.jsp").forward(request, response);

		} catch (NumberFormatException e) {

			response.sendError(
					HttpServletResponse.SC_BAD_REQUEST,
					"Invalid order ID.");
		}
	}
}
