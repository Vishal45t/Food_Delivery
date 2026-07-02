package com.tap.DAO;

import java.util.List;
import com.tap.Model.Restaurant;

public interface RestaurantDAO {

    Restaurant getRestaurant(int restaurantId);

    List<Restaurant> getAllRestaurants();

    List<Restaurant> getFilteredResto(String search);

    int getRestaurantCount();

    boolean addRestaurant(Restaurant restaurant);

    boolean updateRestaurant(Restaurant restaurant);
   

    boolean deleteRestaurant(int restaurantId);
}