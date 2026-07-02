package com.tap.servlets;

import java.io.IOException;

import com.tap.DAOImplementation.RestaurantDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/Home")
public class Servlet1 extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        RestaurantDAOImpl dao = new RestaurantDAOImpl();

        String search = req.getParameter("search");

        if(search == null || search.trim().isEmpty()) {

            req.setAttribute(
                    "restaurants",
                    dao.getAllRestaurants());

        } else {

            req.setAttribute(
                    "restaurants",
                    dao.getFilteredResto(search));
        }

        req.getRequestDispatcher("index.jsp")
           .forward(req, resp);
    }
}