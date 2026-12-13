package com.foodify.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.foodify.model.Menu;
import com.foodify.util.DBConnection;

public class MenuDao {

	public List<Menu> getMenuByRestaurantId(int restaurantId) {

		List<Menu> menuList = new ArrayList<>();

		String sql = "SELECT * FROM menu WHERE restaurant_id = ? AND is_available = true";

		try (
				Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)
				) {

			ps.setInt(1, restaurantId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Menu menu = new Menu();

					menu.setMenuId(rs.getInt("menu_id"));
					menu.setRestaurantId(rs.getInt("restaurant_id"));
					menu.setName(rs.getString("name"));
					menu.setDescription(rs.getString("description"));
					menu.setPrice(rs.getDouble("price"));
					menu.setCategory(rs.getString("category"));
					menu.setImagePath(rs.getString("image_path"));
					menu.setAvailable(rs.getBoolean("is_available"));

					menuList.add(menu);
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return menuList;
	}

	public List<Menu> getAllMenuItems() {

		List<Menu> menuList = new ArrayList<>();

		String sql = "SELECT m.*, r.name AS restaurant_name "
				+ "FROM menu m "
				+ "JOIN restaurants r "
				+ "ON m.restaurant_id = r.restaurant_id";

		try (
				Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()
				) {

			while (rs.next()) {

				Menu menu = new Menu();

				menu.setMenuId(rs.getInt("menu_id"));
				menu.setRestaurantId(rs.getInt("restaurant_id"));
				menu.setName(rs.getString("name"));
				menu.setDescription(rs.getString("description"));
				menu.setPrice(rs.getDouble("price"));
				menu.setCategory(rs.getString("category"));
				menu.setImagePath(rs.getString("image_path"));
				menu.setAvailable(rs.getBoolean("is_available"));

				menuList.add(menu);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return menuList;
	}

	public Menu getMenuById(int menuId) {

		Menu menu = null;

		String sql = "SELECT * FROM menu WHERE menu_id = ?";

		try (
				Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)
				) {

			ps.setInt(1, menuId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					menu = new Menu();

					menu.setMenuId(rs.getInt("menu_id"));
					menu.setRestaurantId(rs.getInt("restaurant_id"));
					menu.setName(rs.getString("name"));
					menu.setDescription(rs.getString("description"));
					menu.setPrice(rs.getDouble("price"));
					menu.setCategory(rs.getString("category"));
					menu.setImagePath(rs.getString("image_path"));
					menu.setAvailable(rs.getBoolean("is_available"));
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return menu;
	}

	public boolean addMenuItem(Menu menu) {

		String sql = "INSERT INTO menu "
				+ "(restaurant_id, name, description, price, category, image_path, is_available) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?)";

		try (
				Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)
				) {

			ps.setInt(1, menu.getRestaurantId());
			ps.setString(2, menu.getName());
			ps.setString(3, menu.getDescription());
			ps.setDouble(4, menu.getPrice());
			ps.setString(5, menu.getCategory());
			ps.setString(6, menu.getImagePath());
			ps.setBoolean(7, menu.isAvailable());

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	public boolean updateMenuItem(Menu menu) {

		String sql = "UPDATE menu SET "
				+ "restaurant_id = ?, "
				+ "name = ?, "
				+ "description = ?, "
				+ "price = ?, "
				+ "category = ?, "
				+ "image_path = ?, "
				+ "is_available = ? "
				+ "WHERE menu_id = ?";

		try (
				Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)
				) {

			ps.setInt(1, menu.getRestaurantId());
			ps.setString(2, menu.getName());
			ps.setString(3, menu.getDescription());
			ps.setDouble(4, menu.getPrice());
			ps.setString(5, menu.getCategory());
			ps.setString(6, menu.getImagePath());
			ps.setBoolean(7, menu.isAvailable());
			ps.setInt(8, menu.getMenuId());

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	public boolean deleteMenuItem(int menuId) {

		String sql = "DELETE FROM menu WHERE menu_id = ?";

		try (
				Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql)
				) {

			ps.setInt(1, menuId);

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

}