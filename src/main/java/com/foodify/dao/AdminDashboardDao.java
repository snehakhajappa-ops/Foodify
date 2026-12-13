
package com.foodify.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.foodify.util.DBConnection;

public class AdminDashboardDao {

	public int getTotalCustomers() {
		String sql = "SELECT COUNT(*) FROM users WHERE role = 'customer'";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return 0;
	}

	public int getTotalRestaurants() {
		String sql = "SELECT COUNT(*) FROM restaurants";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return 0;
	}

	public int getTotalOrders() {
		String sql = "SELECT COUNT(*) FROM orders";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return 0;
	}

	public double getTotalRevenue() {
		String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM orders "
				+ "WHERE order_status != 'cancelled'";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getDouble(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return 0.0;
	}

	// Monthly revenue for the last 6 months
	public List<Map<String, Object>> getMonthlyRevenue() {

		List<Map<String, Object>> monthlyRevenue = new ArrayList<>();

		String sql = "SELECT DATE_FORMAT(order_date, '%b %Y') AS month_label, "
				+ "SUM(total_amount) AS revenue "
				+ "FROM orders "
				+ "WHERE order_status != 'cancelled' "
				+ "AND order_date >= DATE_SUB(CURDATE(), INTERVAL 5 MONTH) "
				+ "GROUP BY YEAR(order_date), MONTH(order_date), "
				+ "DATE_FORMAT(order_date, '%b %Y') "
				+ "ORDER BY YEAR(order_date), MONTH(order_date)";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				Map<String, Object> data = new HashMap<>();

				data.put("month", rs.getString("month_label"));
				data.put("revenue", rs.getDouble("revenue"));

				monthlyRevenue.add(data);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return monthlyRevenue;
	}

	// Order count grouped by order status
	public List<Map<String, Object>> getOrderStatusSummary() {

		List<Map<String, Object>> statusSummary = new ArrayList<>();

		String sql = "SELECT order_status, COUNT(*) AS total "
				+ "FROM orders "
				+ "GROUP BY order_status "
				+ "ORDER BY total DESC";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				Map<String, Object> data = new HashMap<>();

				data.put("status", rs.getString("order_status"));
				data.put("total", rs.getInt("total"));

				statusSummary.add(data);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return statusSummary;
	}

	// Top 5 restaurants by revenue
	public List<Map<String, Object>> getTopRestaurants() {

		List<Map<String, Object>> topRestaurants = new ArrayList<>();

		String sql = "SELECT r.name AS restaurant_name, "
				+ "SUM(o.total_amount) AS revenue "
				+ "FROM orders o "
				+ "JOIN restaurants r ON o.restaurant_id = r.restaurant_id "
				+ "WHERE o.order_status != 'cancelled' "
				+ "GROUP BY r.restaurant_id, r.name "
				+ "ORDER BY revenue DESC "
				+ "LIMIT 5";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				Map<String, Object> data = new HashMap<>();

				data.put("restaurantName", rs.getString("restaurant_name"));
				data.put("revenue", rs.getDouble("revenue"));

				topRestaurants.add(data);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return topRestaurants;
	}
}
