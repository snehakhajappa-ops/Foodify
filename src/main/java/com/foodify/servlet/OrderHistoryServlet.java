
package com.foodify.servlet;

import java.io.IOException;
import java.util.List;
import java.util.Set;
import java.util.HashSet;

import com.foodify.dao.OrderDao;
import com.foodify.dao.ReviewDao;
import com.foodify.model.Order;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/my-orders")
public class OrderHistoryServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private OrderDao orderDao;
	private ReviewDao reviewDao;

	@Override
	public void init() {
		orderDao = new OrderDao();
		reviewDao = new ReviewDao();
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

		List<Order> orders =
				orderDao.getOrdersByUserId(user.getUserId());

		Set<Integer> reviewedOrderIds = new HashSet<>();

		for (Order order : orders) {

			if (reviewDao.hasReviewedOrder(order.getOrderId())) {
				reviewedOrderIds.add(order.getOrderId());
			}
		}

		request.setAttribute("orders", orders);

		request.setAttribute(
				"reviewedOrderIds", reviewedOrderIds);

		request.getRequestDispatcher("/my-orders.jsp")
		.forward(request, response);
	}
}
