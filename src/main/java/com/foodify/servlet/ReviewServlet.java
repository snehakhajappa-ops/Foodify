
package com.foodify.servlet;

import java.io.IOException;
import java.util.List;

import com.foodify.dao.OrderDao;
import com.foodify.dao.ReviewDao;
import com.foodify.model.Order;
import com.foodify.model.Review;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/submit-review")
public class ReviewServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private ReviewDao reviewDao;
	private OrderDao orderDao;

	@Override
	public void init() {
		reviewDao = new ReviewDao();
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

			int rating = Integer.parseInt(
					request.getParameter("rating"));

			String reviewText = request.getParameter("reviewText");

			if (rating < 1 || rating > 5 ||
					reviewText == null ||
					reviewText.trim().isEmpty() ||
					reviewText.trim().length() > 500) {

				response.sendRedirect(
						request.getContextPath() + "/my-orders?reviewError=1");
				return;
			}

			// Find the order belonging to this customer
			List<Order> orders =
					orderDao.getOrdersByUserId(user.getUserId());

			Order selectedOrder = null;

			for (Order order : orders) {

				if (order.getOrderId() == orderId) {
					selectedOrder = order;
					break;
				}
			}

			// Only delivered orders can be reviewed
			if (selectedOrder == null ||
					!"delivered".equalsIgnoreCase(
							selectedOrder.getOrderStatus())) {

				response.sendRedirect(
						request.getContextPath() + "/my-orders?reviewError=1");
				return;
			}

			// Prevent duplicate reviews
			if (reviewDao.hasReviewedOrder(orderId)) {

				response.sendRedirect(
						request.getContextPath() + "/my-orders?alreadyReviewed=1");
				return;
			}

			Review review = new Review();

			review.setUserId(user.getUserId());
			review.setRestaurantId(selectedOrder.getRestaurantId());
			review.setOrderId(orderId);
			review.setRating(rating);
			review.setReviewText(reviewText.trim());

			boolean success = reviewDao.addReview(review);

			if (success) {

				response.sendRedirect(
						request.getContextPath() + "/my-orders?reviewed=1");

			} else {

				response.sendRedirect(
						request.getContextPath() + "/my-orders?reviewError=1");
			}

		} catch (NumberFormatException e) {

			response.sendRedirect(
					request.getContextPath() + "/my-orders?reviewError=1");
		}
	}
}
