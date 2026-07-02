package com.tap.servlets;

import java.io.IOException;

import com.tap.DAOImplementation.RestaurantDAOImpl;
import com.tap.Model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateRestaurantServlet")
public class UpdateRestaurantServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        String cuisine = req.getParameter("cuisine");
        int deliveryTime = Integer.parseInt(req.getParameter("deliveryTime"));
        String address = req.getParameter("address");
        double rating = Double.parseDouble(req.getParameter("rating"));
        String imagePath = req.getParameter("imagePath");

        Restaurant restaurant = new Restaurant();

        restaurant.setRestaurantId(id);
        restaurant.setName(name);
        restaurant.setCuisineType(cuisine);
        restaurant.setDeliveryTime(deliveryTime);
        restaurant.setAddress(address);
        restaurant.setRating(rating);
        restaurant.setImagePath(imagePath);

        RestaurantDAOImpl dao = new RestaurantDAOImpl();

        dao.updateRestaurant(restaurant);

        resp.sendRedirect("RestaurantManagement");
    }
}