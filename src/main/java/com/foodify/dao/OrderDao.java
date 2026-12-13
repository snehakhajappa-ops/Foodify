
package com.foodify.dao;

import java.util.ArrayList;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.List;

import com.foodify.model.Order;
import com.foodify.model.OrderItem;
import com.foodify.util.DBConnection;

public class OrderDao {

	// CREATE ORDER
	public boolean createOrder(Order order, List<OrderItem> items) {

		String orderSql = "INSERT INTO orders "
				+ "(user_id, restaurant_id, total_amount, "
				+ "payment_method, order_status, delivery_address) "
				+ "VALUES (?, ?, ?, ?, ?, ?)";

		String itemSql = "INSERT INTO order_items "
				+ "(order_id, menu_id, quantity, price) "
				+ "VALUES (?, ?, ?, ?)";

		Connection con = null;

		try {
			con = DBConnection.getConnection();

			if (con == null) {
				return false;
			}

			con.setAutoCommit(false);

			int generatedOrderId;

			try (PreparedStatement orderPs = con.prepareStatement(
					orderSql, Statement.RETURN_GENERATED_KEYS)) {

				orderPs.setInt(1, order.getUserId());
				orderPs.setInt(2, order.getRestaurantId());
				orderPs.setDouble(3, order.getTotalAmount());
				orderPs.setString(4, order.getPaymentMethod());
				orderPs.setString(5, "pending");
				orderPs.setString(6, order.getDeliveryAddress());

				orderPs.executeUpdate();

				try (ResultSet rs = orderPs.getGeneratedKeys()) {
					if (!rs.next()) {
						throw new Exception("Order ID generation failed.");
					}

					generatedOrderId = rs.getInt(1);
				}
			}

			try (PreparedStatement itemPs = con.prepareStatement(itemSql)) {

				for (OrderItem item : items) {
					itemPs.setInt(1, generatedOrderId);
					itemPs.setInt(2, item.getMenuId());
					itemPs.setInt(3, item.getQuantity());
					itemPs.setDouble(4, item.getPrice());
					itemPs.addBatch();
				}

				itemPs.executeBatch();
			}

			con.commit();
			return true;

		} catch (Exception e) {
			e.printStackTrace();

			if (con != null) {
				try {
					con.rollback();
				} catch (Exception rollbackError) {
					rollbackError.printStackTrace();
				}
			}

			return false;

		} finally {
			if (con != null) {
				try {
					con.setAutoCommit(true);
					con.close();
				} catch (Exception e) {
					e.printStackTrace();
				}
			}
		}
	}

	// GET ORDERS BY CUSTOMER ID WITH FOOD ITEM DETAILS
	public List<Order> getOrdersByUserId(int userId) {

		List<Order> orders = new ArrayList<>();

		String sql = "SELECT o.*, r.name AS restaurant_name "
				+ "FROM orders o "
				+ "JOIN restaurants r "
				+ "ON o.restaurant_id = r.restaurant_id "
				+ "WHERE o.user_id = ? "
				+ "ORDER BY o.order_date DESC";

		String itemSql = "SELECT oi.*, m.name AS item_name "
				+ "FROM order_items oi "
				+ "JOIN menu m ON oi.menu_id = m.menu_id "
				+ "WHERE oi.order_id = ?";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return orders;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setInt(1, userId);

				try (ResultSet rs = ps.executeQuery()) {

					while (rs.next()) {

						Order order = new Order();

						order.setOrderId(rs.getInt("order_id"));
						order.setUserId(rs.getInt("user_id"));
						order.setRestaurantId(rs.getInt("restaurant_id"));
						order.setRestaurantName(rs.getString("restaurant_name"));
						order.setTotalAmount(rs.getDouble("total_amount"));
						order.setPaymentMethod(rs.getString("payment_method"));
						order.setOrderStatus(rs.getString("order_status"));
						order.setDeliveryAddress(rs.getString("delivery_address"));
						order.setOrderDate(rs.getTimestamp("order_date"));

						// Fetch food items belonging to this order
						List<OrderItem> orderItems = new ArrayList<>();

						try (PreparedStatement itemPs =
								con.prepareStatement(itemSql)) {

							itemPs.setInt(1, order.getOrderId());

							try (ResultSet itemRs = itemPs.executeQuery()) {

								while (itemRs.next()) {

									OrderItem item = new OrderItem();

									item.setOrderItemId(
											itemRs.getInt("order_item_id"));

									item.setOrderId(
											itemRs.getInt("order_id"));

									item.setMenuId(
											itemRs.getInt("menu_id"));

									item.setItemName(
											itemRs.getString("item_name"));

									item.setQuantity(
											itemRs.getInt("quantity"));

									item.setPrice(
											itemRs.getDouble("price"));

									orderItems.add(item);
								}
							}
						}

						order.setOrderItems(orderItems);
						orders.add(order);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return orders;
	}

	// UPDATE ORDER STATUS
	public boolean updateOrderStatus(int orderId, String status) {

		String sql = "UPDATE orders SET order_status = ? WHERE order_id = ?";

		String[] allowedStatuses = {
				"confirmed",
				"preparing",
				"out for delivery",
				"delivered",
				"cancelled"
		};

		boolean validStatus = false;

		for (String allowed : allowedStatuses) {
			if (allowed.equalsIgnoreCase(status)) {
				validStatus = true;
				break;
			}
		}

		if (!validStatus) {
			return false;
		}

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return false;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setString(1, status);
				ps.setInt(2, orderId);

				return ps.executeUpdate() > 0;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	// GET ALL ORDERS WITH FOOD ITEM DETAILS (ADMIN)
	public List<Order> getAllOrders() {

		List<Order> orders = new ArrayList<>();

		String sql = "SELECT o.*, r.name AS restaurant_name "
				+ "FROM orders o "
				+ "JOIN restaurants r "
				+ "ON o.restaurant_id = r.restaurant_id "
				+ "ORDER BY o.order_date DESC";

		String itemSql = "SELECT oi.*, m.name AS item_name "
				+ "FROM order_items oi "
				+ "JOIN menu m ON oi.menu_id = m.menu_id "
				+ "WHERE oi.order_id = ?";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return orders;
			}

			try (PreparedStatement ps = con.prepareStatement(sql);
					ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Order order = new Order();

					order.setOrderId(rs.getInt("order_id"));
					order.setUserId(rs.getInt("user_id"));
					order.setRestaurantId(rs.getInt("restaurant_id"));
					order.setRestaurantName(rs.getString("restaurant_name"));
					order.setTotalAmount(rs.getDouble("total_amount"));
					order.setPaymentMethod(rs.getString("payment_method"));
					order.setOrderStatus(rs.getString("order_status"));
					order.setDeliveryAddress(rs.getString("delivery_address"));
					order.setOrderDate(rs.getTimestamp("order_date"));

					List<OrderItem> orderItems = new ArrayList<>();

					try (PreparedStatement itemPs =
							con.prepareStatement(itemSql)) {

						itemPs.setInt(1, order.getOrderId());

						try (ResultSet itemRs = itemPs.executeQuery()) {

							while (itemRs.next()) {

								OrderItem item = new OrderItem();

								item.setOrderItemId(
										itemRs.getInt("order_item_id"));

								item.setOrderId(
										itemRs.getInt("order_id"));

								item.setMenuId(
										itemRs.getInt("menu_id"));

								item.setItemName(
										itemRs.getString("item_name"));

								item.setQuantity(
										itemRs.getInt("quantity"));

								item.setPrice(
										itemRs.getDouble("price"));

								orderItems.add(item);
							}
						}
					}

					order.setOrderItems(orderItems);
					orders.add(order);
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return orders;
	}

	// CANCEL CUSTOMER ORDER
	public boolean cancelOrder(int orderId, int userId) {

		String sql = "UPDATE orders "
				+ "SET order_status = 'cancelled' "
				+ "WHERE order_id = ? "
				+ "AND user_id = ? "
				+ "AND order_status IN ('pending', 'confirmed')";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return false;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setInt(1, orderId);
				ps.setInt(2, userId);

				return ps.executeUpdate() > 0;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	// GET ONE ORDER BY ID WITH FOOD ITEM DETAILS
	public Order getOrderById(int orderId, int userId) {

		Order order = null;

		String sql = "SELECT o.*, r.name AS restaurant_name "
				+ "FROM orders o "
				+ "JOIN restaurants r "
				+ "ON o.restaurant_id = r.restaurant_id "
				+ "WHERE o.order_id = ? AND o.user_id = ?";

		String itemSql = "SELECT oi.*, m.name AS item_name "
				+ "FROM order_items oi "
				+ "JOIN menu m ON oi.menu_id = m.menu_id "
				+ "WHERE oi.order_id = ?";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return null;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setInt(1, orderId);
				ps.setInt(2, userId);

				try (ResultSet rs = ps.executeQuery()) {

					if (rs.next()) {

						order = new Order();

						order.setOrderId(rs.getInt("order_id"));
						order.setUserId(rs.getInt("user_id"));
						order.setRestaurantId(rs.getInt("restaurant_id"));
						order.setRestaurantName(
								rs.getString("restaurant_name"));
						order.setTotalAmount(rs.getDouble("total_amount"));
						order.setPaymentMethod(
								rs.getString("payment_method"));
						order.setOrderStatus(
								rs.getString("order_status"));
						order.setDeliveryAddress(
								rs.getString("delivery_address"));
						order.setOrderDate(
								rs.getTimestamp("order_date"));

						List<OrderItem> orderItems = new ArrayList<>();

						try (PreparedStatement itemPs =
								con.prepareStatement(itemSql)) {

							itemPs.setInt(1, orderId);

							try (ResultSet itemRs =
									itemPs.executeQuery()) {

								while (itemRs.next()) {

									OrderItem item = new OrderItem();

									item.setOrderItemId(
											itemRs.getInt("order_item_id"));
									item.setOrderId(
											itemRs.getInt("order_id"));
									item.setMenuId(
											itemRs.getInt("menu_id"));
									item.setItemName(
											itemRs.getString("item_name"));
									item.setQuantity(
											itemRs.getInt("quantity"));
									item.setPrice(
											itemRs.getDouble("price"));

									orderItems.add(item);
								}
							}
						}

						order.setOrderItems(orderItems);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return order;
	}

}
