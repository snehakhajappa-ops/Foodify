
package com.foodify.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.foodify.model.Restaurant;
import com.foodify.util.DBConnection;

public class RestaurantDao {

	// Get all restaurants with average customer ratings
	public List<Restaurant> getAllRestaurants() {

		List<Restaurant> restaurants = new ArrayList<>();

		String sql = "SELECT r.*, "
				+ "COALESCE(AVG(rv.rating), r.rating) AS display_rating "
				+ "FROM restaurants r "
				+ "LEFT JOIN reviews rv "
				+ "ON r.restaurant_id = rv.restaurant_id "
				+ "GROUP BY r.restaurant_id";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return restaurants;
			}

			try (PreparedStatement ps = con.prepareStatement(sql);
					ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Restaurant restaurant = new Restaurant();

					restaurant.setRestaurantId(
							rs.getInt("restaurant_id"));

					restaurant.setName(
							rs.getString("name"));

					restaurant.setAddress(
							rs.getString("address"));

					restaurant.setPhone(
							rs.getString("phone"));

					restaurant.setCuisineType(
							rs.getString("cuisine_type"));

					restaurant.setImagePath(
							rs.getString("image_path"));

					restaurant.setRating(
							rs.getDouble("display_rating"));

					restaurant.setActive(
							rs.getBoolean("is_active"));

					restaurants.add(restaurant);
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return restaurants;
	}

	// Add restaurant
	public boolean addRestaurant(Restaurant restaurant) {

		String sql = "INSERT INTO restaurants "
				+ "(name, address, phone, cuisine_type, rating, is_active) "
				+ "VALUES (?, ?, ?, ?, ?, ?)";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return false;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setString(1, restaurant.getName());
				ps.setString(2, restaurant.getAddress());
				ps.setString(3, restaurant.getPhone());
				ps.setString(4, restaurant.getCuisineType());
				ps.setDouble(5, restaurant.getRating());
				ps.setBoolean(6, restaurant.isActive());

				return ps.executeUpdate() > 0;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	// Get restaurant by ID
	public Restaurant getRestaurantById(int restaurantId) {

		String sql = "SELECT * FROM restaurants WHERE restaurant_id = ?";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return null;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setInt(1, restaurantId);

				try (ResultSet rs = ps.executeQuery()) {

					if (rs.next()) {

						Restaurant restaurant = new Restaurant();

						restaurant.setRestaurantId(
								rs.getInt("restaurant_id"));

						restaurant.setName(
								rs.getString("name"));

						restaurant.setAddress(
								rs.getString("address"));

						restaurant.setPhone(
								rs.getString("phone"));

						restaurant.setCuisineType(
								rs.getString("cuisine_type"));

						restaurant.setImagePath(
								rs.getString("image_path"));

						restaurant.setRating(
								rs.getDouble("rating"));

						restaurant.setActive(
								rs.getBoolean("is_active"));

						return restaurant;
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return null;
	}

	// Update restaurant
	public boolean updateRestaurant(Restaurant restaurant) {

		String sql = "UPDATE restaurants SET "
				+ "name = ?, address = ?, phone = ?, "
				+ "cuisine_type = ?, rating = ? "
				+ "WHERE restaurant_id = ?";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return false;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setString(1, restaurant.getName());
				ps.setString(2, restaurant.getAddress());
				ps.setString(3, restaurant.getPhone());
				ps.setString(4, restaurant.getCuisineType());
				ps.setDouble(5, restaurant.getRating());
				ps.setInt(6, restaurant.getRestaurantId());

				return ps.executeUpdate() > 0;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	// Delete restaurant
	public boolean deleteRestaurant(int restaurantId) {

		String sql = "DELETE FROM restaurants WHERE restaurant_id = ?";

		try (Connection con = DBConnection.getConnection()) {

			if (con == null) {
				return false;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setInt(1, restaurantId);

				return ps.executeUpdate() > 0;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}
}
