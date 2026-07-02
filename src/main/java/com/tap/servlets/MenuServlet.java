package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImplementation.MenuDAOImpl;
import com.tap.Model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String id = req.getParameter("RestaurantId");

        int restaurantId = Integer.parseInt(id);

        MenuDAOImpl dao = new MenuDAOImpl();

        List<Menu> menuList =
                dao.getMenusByRestaurantId(restaurantId);

        req.setAttribute("menuList", menuList);
        req.setAttribute("restaurantId", restaurantId);

        req.getRequestDispatcher("menu.jsp")
           .forward(req, resp);
    }
}