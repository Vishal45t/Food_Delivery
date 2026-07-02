package com.tap.servlets;

import java.io.IOException;

import com.tap.DAOImplementation.RestaurantDAOImpl;
import com.tap.Model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/EditRestaurantServlet")
public class EditRestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        RestaurantDAOImpl dao = new RestaurantDAOImpl();

        Restaurant restaurant = dao.getRestaurant(id);

        req.setAttribute("restaurant", restaurant);

        req.getRequestDispatcher("EditRestaurant.jsp")
           .forward(req, resp);
    }
}