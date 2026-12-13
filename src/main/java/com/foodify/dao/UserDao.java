
package com.foodify.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.foodify.model.User;
import com.foodify.util.DBConnection;
import com.foodify.util.PasswordUtil;

public class UserDao {

	// Register a new customer
	public boolean registerUser(User user) {

		String sql = "INSERT INTO users (name, email, phone, password, role) "
				+ "VALUES (?, ?, ?, ?, ?)";

		try (
				Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)
				) {

			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPhone());

			// Hash password using BCrypt
			ps.setString(4, PasswordUtil.hashPassword(user.getPassword()));

			// New registrations always receive customer role
			ps.setString(5, "customer");

			int rows = ps.executeUpdate();

			return rows > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	// Get user details using email
	public User getUserByEmail(String email) {

		User user = null;

		String sql = "SELECT user_id, name, email, phone, password, role "
				+ "FROM users WHERE email = ?";

		try (
				Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)
				) {

			ps.setString(1, email);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					user = new User();

					user.setUserId(rs.getInt("user_id"));
					user.setName(rs.getString("name"));
					user.setEmail(rs.getString("email"));
					user.setPhone(rs.getString("phone"));
					user.setPassword(rs.getString("password"));
					user.setRole(rs.getString("role"));
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return user;
	}

	// Update customer profile
	public boolean updateUserProfile(User user) {

		String sql = "UPDATE users SET name = ?, email = ?, phone = ? "
				+ "WHERE user_id = ? AND role = 'customer'";

		try (
				Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)
				) {

			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPhone());
			ps.setInt(4, user.getUserId());

			int rows = ps.executeUpdate();

			return rows > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}
}
