package com.tap.Model;

public class Menu {

    private int MenuId;
    private int RestaurantId;
    private String ItemName;
    private String Description;
    private double Price;
    private boolean IsAvailable;
    private String Category;
    private String ImagePath;

    public Menu() {
    }

    public Menu(int restaurantId, String itemName, String description,
                double price, boolean isAvailable,
                String category, String imagePath) {

        RestaurantId = restaurantId;
        ItemName = itemName;
        Description = description;
        Price = price;
        IsAvailable = isAvailable;
        Category = category;
        ImagePath = imagePath;
    }

    public int getMenuId() {
        return MenuId;
    }

    public void setMenuId(int menuId) {
        MenuId = menuId;
    }

    public int getRestaurantId() {
        return RestaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        RestaurantId = restaurantId;
    }

    public String getItemName() {
        return ItemName;
    }

    public void setItemName(String itemName) {
        ItemName = itemName;
    }

    public String getDescription() {
        return Description;
    }

    public void setDescription(String description) {
        Description = description;
    }

    public double getPrice() {
        return Price;
    }

    public void setPrice(double price) {
        Price = price;
    }

    public boolean isAvailable() {
        return IsAvailable;
    }

    public void setAvailable(boolean isAvailable) {
        IsAvailable = isAvailable;
    }

    public String getCategory() {
        return Category;
    }

    public void setCategory(String category) {
        Category = category;
    }

    public String getImagePath() {
        return ImagePath;
    }

    public void setImagePath(String imagePath) {
        ImagePath = imagePath;
    }

    @Override
    public String toString() {
        return "Menu [MenuId=" + MenuId +
                ", RestaurantId=" + RestaurantId +
                ", ItemName=" + ItemName +
                ", Description=" + Description +
                ", Price=" + Price +
                ", IsAvailable=" + IsAvailable +
                ", Category=" + Category +
                ", ImagePath=" + ImagePath + "]";
    }
}