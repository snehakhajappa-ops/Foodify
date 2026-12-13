
package com.foodify.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.foodify.dao.OrderDao;
import com.foodify.model.Cart;
import com.foodify.model.CartItem;
import com.foodify.model.Order;
import com.foodify.model.OrderItem;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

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

		Cart cart = (Cart) session.getAttribute("cart");

		if (cart == null || cart.isEmpty()) {
			response.sendRedirect(request.getContextPath() + "/cart");
			return;
		}

		request.getRequestDispatcher("/checkout.jsp")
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

		Cart cart = (Cart) session.getAttribute("cart");

		if (cart == null || cart.isEmpty()) {
			response.sendRedirect(request.getContextPath() + "/cart");
			return;
		}

		User user = (User) session.getAttribute("user");

		String address = request.getParameter("deliveryAddress");
		String paymentMethod = request.getParameter("paymentMethod");

		if (address == null || address.trim().isEmpty()
				|| paymentMethod == null
				|| !(paymentMethod.equals("COD")
						|| paymentMethod.equals("UPI")
						|| paymentMethod.equals("Card"))) {

			request.setAttribute("errorMessage",
					"Please enter a valid address and payment method.");

			request.getRequestDispatcher("/checkout.jsp")
			.forward(request, response);

			return;
		}

		// GET RESTAURANT ID

		int restaurantId = cart.getItems().values()
				.iterator().next().getRestaurantId();

		// CALCULATE FINAL ORDER AMOUNT

		double subtotal = cart.getTotalAmount();

		double deliveryCharge = 30.0;

		double gst = Math.round(subtotal * 0.05 * 100.0) / 100.0;

		double finalTotal = subtotal + deliveryCharge + gst;

		// CREATE ORDER

		Order order = new Order();

		order.setUserId(user.getUserId());

		order.setRestaurantId(restaurantId);

		order.setTotalAmount(finalTotal);

		order.setPaymentMethod(paymentMethod);

		order.setOrderStatus("pending");

		order.setDeliveryAddress(address.trim());

		// CREATE ORDER ITEMS

		List<OrderItem> orderItems = new ArrayList<>();

		for (CartItem cartItem : cart.getItems().values()) {

			OrderItem item = new OrderItem();

			item.setMenuId(cartItem.getMenuId());

			item.setQuantity(cartItem.getQuantity());

			item.setPrice(cartItem.getPrice());

			orderItems.add(item);
		}

		// SAVE ORDER IN DATABASE

		boolean success = orderDao.createOrder(order, orderItems);

		if (success) {

			session.removeAttribute("cart");

			response.sendRedirect(
					request.getContextPath() + "/order-success.jsp");

		} else {

			request.setAttribute("errorMessage",
					"Unable to place your order. Please try again.");

			request.getRequestDispatcher("/checkout.jsp")
			.forward(request, response);
		}
	}
}
