package com.tap.DAOImplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.Model.Restaurant;
import com.tap.Utility.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

    @Override
    public Restaurant getRestaurant(int restaurantId) {

        String query = "SELECT * FROM Restaurant WHERE RestaurantId = ?";

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, restaurantId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                Restaurant restaurant = new Restaurant();

                restaurant.setRestaurantId(rs.getInt("RestaurantId"));
                restaurant.setName(rs.getString("Name"));
                restaurant.setCuisineType(rs.getString("CuisineType"));
                restaurant.setDeliveryTime(rs.getInt("DeliveryTime"));
                restaurant.setAddress(rs.getString("Address"));
                restaurant.setRating(rs.getDouble("Rating"));
                restaurant.setImagePath(rs.getString("ImagePath")); // ✅ IMPORTANT

                return restaurant;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public List<Restaurant> getAllRestaurants() {

        List<Restaurant> restaurants = new ArrayList<>();

        String query = "SELECT * FROM Restaurant";

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Restaurant restaurant = new Restaurant();

                restaurant.setRestaurantId(rs.getInt("RestaurantId"));
                restaurant.setName(rs.getString("Name"));
                restaurant.setCuisineType(rs.getString("CuisineType"));
                restaurant.setDeliveryTime(rs.getInt("DeliveryTime"));
                restaurant.setAddress(rs.getString("Address"));
                restaurant.setRating(rs.getDouble("Rating"));
                restaurant.setImagePath(rs.getString("ImagePath")); // ✅ IMPORTANT

                restaurants.add(restaurant);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurants;
    }
    
    
    public int getRestaurantCount() {

        int totalRestaurants = 0;

        String sql = "SELECT COUNT(*) FROM Restaurant";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                totalRestaurants = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return totalRestaurants;
    }
    
    @Override
    public List<Restaurant> getFilteredResto(String search) {

        List<Restaurant> restaurants = new ArrayList<>();

        String query =
            "SELECT * FROM Restaurant WHERE Name LIKE ? OR CuisineType LIKE ?";

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(query);

            pstmt.setString(1, "%" + search + "%");
            pstmt.setString(2, "%" + search + "%");

            ResultSet res = pstmt.executeQuery();

            while(res.next()) {

                Restaurant restaurant = new Restaurant();

                restaurant.setRestaurantId(res.getInt("RestaurantId"));
                restaurant.setName(res.getString("Name"));
                restaurant.setCuisineType(res.getString("CuisineType"));
                restaurant.setDeliveryTime(res.getInt("DeliveryTime"));
                restaurant.setAddress(res.getString("Address"));
                restaurant.setRating(res.getFloat("Rating"));
                restaurant.setImagePath(res.getString("ImagePath"));

                restaurants.add(restaurant);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return restaurants;
    }
    
    @Override
    public boolean addRestaurant(Restaurant restaurant) {

        String sql = "INSERT INTO Restaurant(Name,CuisineType,DeliveryTime,Address,Rating,ImagePath) VALUES(?,?,?,?,?,?)";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getCuisineType());
            ps.setInt(3, restaurant.getDeliveryTime());
            ps.setString(4, restaurant.getAddress());
            ps.setDouble(5, restaurant.getRating());
            ps.setString(6, restaurant.getImagePath());

            return ps.executeUpdate() > 0;

        }
        catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean updateRestaurant(Restaurant restaurant) {

        String sql =
        "UPDATE Restaurant SET Name=?,CuisineType=?,DeliveryTime=?,Address=?,Rating=?,ImagePath=? WHERE RestaurantId=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getCuisineType());
            ps.setInt(3, restaurant.getDeliveryTime());
            ps.setString(4, restaurant.getAddress());
            ps.setDouble(5, restaurant.getRating());
            ps.setString(6, restaurant.getImagePath());
            ps.setInt(7, restaurant.getRestaurantId());

            return ps.executeUpdate() > 0;

        }
        catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean deleteRestaurant(int restaurantId) {

        String sql = "DELETE FROM Restaurant WHERE RestaurantId=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, restaurantId);

            return ps.executeUpdate() > 0;

        }
        catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}