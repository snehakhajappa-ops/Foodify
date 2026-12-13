
package com.foodify.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.foodify.model.Favorite;
import com.foodify.util.DBConnection;

public class FavoriteDao {

	// Add restaurant to favourites
	public boolean addFavorite(int userId, int restaurantId) {

		String sql = "INSERT INTO favorites (user_id, restaurant_id) "
				+ "VALUES (?, ?)";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)) {

			if (con == null) {
				return false;
			}

			ps.setInt(1, userId);
			ps.setInt(2, restaurantId);

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	// Remove restaurant from favourites
	public boolean removeFavorite(int userId, int restaurantId) {

		String sql = "DELETE FROM favorites "
				+ "WHERE user_id = ? AND restaurant_id = ?";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)) {

			if (con == null) {
				return false;
			}

			ps.setInt(1, userId);
			ps.setInt(2, restaurantId);

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	// Get all favourites of a customer
	public List<Favorite> getFavoritesByUserId(int userId) {

		List<Favorite> favorites = new ArrayList<>();

		String sql = "SELECT * FROM favorites WHERE user_id = ? "
				+ "ORDER BY created_at DESC";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)) {

			if (con == null) {
				return favorites;
			}

			ps.setInt(1, userId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Favorite favorite = new Favorite();

					favorite.setFavoriteId(rs.getInt("favorite_id"));
					favorite.setUserId(rs.getInt("user_id"));
					favorite.setRestaurantId(rs.getInt("restaurant_id"));
					favorite.setCreatedAt(rs.getTimestamp("created_at"));

					favorites.add(favorite);
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return favorites;
	}

	// Check whether restaurant is already a favourite
	public boolean isFavorite(int userId, int restaurantId) {

		String sql = "SELECT favorite_id FROM favorites "
				+ "WHERE user_id = ? AND restaurant_id = ?";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)) {

			if (con == null) {
				return false;
			}

			ps.setInt(1, userId);
			ps.setInt(2, restaurantId);

			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}
}
