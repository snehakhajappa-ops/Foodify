package com.foodify.util;

import java.sql.Connection;

public class DBTest {

	public static void main(String[] args) {

		Connection con = DBConnection.getConnection();

		if (con != null) {
			System.out.println("Foodify Database Connected Successfully!");
		} else {
			System.out.println("Database Connection Failed!");
		}
	}
}