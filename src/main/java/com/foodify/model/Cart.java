
package com.foodify.model;

import java.util.HashMap;
import java.util.Map;

public class Cart {

	private Map<Integer, CartItem> items = new HashMap<>();

	public void addItem(CartItem newItem) {

		int menuId = newItem.getMenuId();

		if (items.containsKey(menuId)) {

			CartItem existingItem = items.get(menuId);

			existingItem.setQuantity(
					existingItem.getQuantity() + newItem.getQuantity());

		} else {

			items.put(menuId, newItem);
		}
	}

	public void updateQuantity(int menuId, int quantity) {

		if (items.containsKey(menuId)) {

			if (quantity <= 0) {
				items.remove(menuId);
			} else {
				items.get(menuId).setQuantity(quantity);
			}
		}
	}

	public void removeItem(int menuId) {
		items.remove(menuId);
	}

	public Map<Integer, CartItem> getItems() {
		return items;
	}

	public double getTotalAmount() {

		double total = 0;

		for (CartItem item : items.values()) {
			total += item.getTotalPrice();
		}

		return total;
	}

	public boolean isEmpty() {
		return items.isEmpty();
	}

	public void clear() {
		items.clear();
	}
}
