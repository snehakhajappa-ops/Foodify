
package com.foodify.servlet;

import java.io.IOException;

import com.foodify.dao.OrderDao;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cancel-order")
public class CancelOrderServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private OrderDao orderDao;

	@Override
	public void init() {
		orderDao = new OrderDao();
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
			int orderId = Integer.parseInt(
					request.getParameter("orderId"));

			boolean cancelled = orderDao.cancelOrder(
					orderId, user.getUserId());

			if (cancelled) {
				response.sendRedirect(
						request.getContextPath() + "/my-orders?cancelled=1");
			} else {
				response.sendRedirect(
						request.getContextPath() + "/my-orders?cancelError=1");
			}

		} catch (NumberFormatException e) {
			response.sendRedirect(
					request.getContextPath() + "/my-orders?cancelError=1");
		}
	}
}
