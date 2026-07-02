package com.tap.Model;

public class Restaurant {

    private int RestaurantId;
    private String Name;
    private String CuisineType;
    private int DeliveryTime;
    private String Address;
    private double Rating;
    private String ImagePath;

    public Restaurant() {
    }

    public Restaurant(String name, String cuisineType, int deliveryTime,
                      String address, double rating, String imagePath) {
        Name = name;
        CuisineType = cuisineType;
        DeliveryTime = deliveryTime;
        Address = address;
        Rating = rating;
        ImagePath = imagePath;
    }

    public int getRestaurantId() {
        return RestaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        RestaurantId = restaurantId;
    }

    public String getName() {
        return Name;
    }

    public void setName(String name) {
        Name = name;
    }

    public String getCuisineType() {
        return CuisineType;
    }

    public void setCuisineType(String cuisineType) {
        CuisineType = cuisineType;
    }

    public int getDeliveryTime() {
        return DeliveryTime;
    }

    public void setDeliveryTime(int deliveryTime) {
        DeliveryTime = deliveryTime;
    }

    public String getAddress() {
        return Address;
    }

    public void setAddress(String address) {
        Address = address;
    }

    public double getRating() {
        return Rating;
    }

    public void setRating(double rating) {
        Rating = rating;
    }

    public String getImagePath() {
        return ImagePath;
    }

    public void setImagePath(String imagePath) {
        ImagePath = imagePath;
    }

    @Override
    public String toString() {
        return "Restaurant [RestaurantId=" + RestaurantId +
                ", Name=" + Name +
                ", CuisineType=" + CuisineType +
                ", DeliveryTime=" + DeliveryTime +
                ", Address=" + Address +
                ", Rating=" + Rating +
                ", ImagePath=" + ImagePath + "]";
    }
}