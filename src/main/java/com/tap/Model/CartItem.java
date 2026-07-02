package com.tap.Model;

public class CartItem {

    private int menuId;
    private String itemName;
    private int restaurantId;
    private float price;
    private String imagePath;
    private int quantity;

    public CartItem() {}

    public CartItem(int menuId,
                    String itemName,
                    int restaurantId,
                    float price,
                    String imagePath,
                    int quantity) {

        this.menuId = menuId;
        this.itemName = itemName;
        this.restaurantId = restaurantId;
        this.price = price;
        this.imagePath = imagePath;
        this.quantity = quantity;
    }

    public int getMenuId() {
        return menuId;
    }

    public void setMenuId(int menuId) {
        this.menuId = menuId;
    }

    public String getItemName() {
        return itemName;
    }

    public void setItemName(String itemName) {
        this.itemName = itemName;
    }

    public int getRestaurantId() {
        return restaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }

    public float getPrice() {
        return price;
    }

    public void setPrice(float price) {
        this.price = price;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}