
package com.foodify.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.foodify.model.Review;
import com.foodify.util.DBConnection;

public class ReviewDao {

	// Save a customer review
	public boolean addReview(Review review) {

		String sql = "INSERT INTO reviews "
				+ "(user_id, restaurant_id, order_id, rating, review_text) "
				+ "VALUES (?, ?, ?, ?, ?)";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return false;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setInt(1, review.getUserId());
				ps.setInt(2, review.getRestaurantId());
				ps.setInt(3, review.getOrderId());
				ps.setInt(4, review.getRating());
				ps.setString(5, review.getReviewText());

				return ps.executeUpdate() > 0;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	// Get all reviews for a restaurant
	public List<Review> getReviewsByRestaurantId(int restaurantId) {

		List<Review> reviews = new ArrayList<>();

		String sql = "SELECT r.*, u.name AS user_name "
				+ "FROM reviews r "
				+ "JOIN users u ON r.user_id = u.user_id "
				+ "WHERE r.restaurant_id = ? "
				+ "ORDER BY r.created_at DESC";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return reviews;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setInt(1, restaurantId);

				try (ResultSet rs = ps.executeQuery()) {

					while (rs.next()) {

						Review review = new Review();

						review.setReviewId(rs.getInt("review_id"));
						review.setUserId(rs.getInt("user_id"));
						review.setRestaurantId(rs.getInt("restaurant_id"));
						review.setOrderId(rs.getInt("order_id"));
						review.setRating(rs.getInt("rating"));
						review.setReviewText(rs.getString("review_text"));
						review.setUserName(rs.getString("user_name"));
						review.setCreatedAt(rs.getTimestamp("created_at"));

						reviews.add(review);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return reviews;
	}

	// Calculate average restaurant rating
	public double getAverageRating(int restaurantId) {

		String sql = "SELECT AVG(rating) AS average_rating "
				+ "FROM reviews WHERE restaurant_id = ?";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return 0.0;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setInt(1, restaurantId);

				try (ResultSet rs = ps.executeQuery()) {

					if (rs.next()) {
						return rs.getDouble("average_rating");
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return 0.0;
	}

	// Check whether a customer already reviewed an order
	public boolean hasReviewedOrder(int orderId) {

		String sql = "SELECT review_id FROM reviews WHERE order_id = ?";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return false;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setInt(1, orderId);

				try (ResultSet rs = ps.executeQuery()) {
					return rs.next();
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}
}
