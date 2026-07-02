package com.tap.Model;

import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

public class Cart {

    private Map<Integer, CartItem> items;

    public Cart() {
        items = new HashMap<>();
    }

    public void addItem(CartItem item) {

        int menuId = item.getMenuId();

        if (items.containsKey(menuId)) {

            CartItem existingItem = items.get(menuId);
            existingItem.setQuantity(existingItem.getQuantity() + 1);

        } else {

            items.put(menuId, item);
        }
    }

    public void removeItem(int menuId) {
        items.remove(menuId);
    }

    public Collection<CartItem> getItems() {
        return items.values();
    }

    public Map<Integer, CartItem> getItemsMap() {
        return items;
    }

    public boolean isEmpty() {
        return items.isEmpty();
    }

    public double getTotalAmount() {

        double total = 0;

        for (CartItem item : items.values()) {
            total += item.getPrice() * item.getQuantity();
        }

        return total;
    }
}