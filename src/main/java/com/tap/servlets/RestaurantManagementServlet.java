package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImplementation.RestaurantDAOImpl;
import com.tap.Model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RestaurantManagement")
public class RestaurantManagementServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        RestaurantDAOImpl dao = new RestaurantDAOImpl();

        String search = req.getParameter("search");

        List<Restaurant> restaurants;

        if (search == null || search.trim().isEmpty()) {

            restaurants = dao.getAllRestaurants();

        } else {

            restaurants = dao.getFilteredResto(search);

        }

        req.setAttribute("restaurants", restaurants);

        req.getRequestDispatcher("RestaurantManagement.jsp")
           .forward(req, resp);
    }
}