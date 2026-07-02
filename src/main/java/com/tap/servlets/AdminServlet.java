package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImplementation.ContactDAOImpl;
import com.tap.DAOImplementation.OrderDAOImpl;
import com.tap.DAOImplementation.RestaurantDAOImpl;
import com.tap.DAOImplementation.UserDAOImpl;
import com.tap.Model.Contact;
import com.tap.Model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        OrderDAOImpl dao = new OrderDAOImpl();
        UserDAOImpl udao = new UserDAOImpl();
        RestaurantDAOImpl rdao = new RestaurantDAOImpl();
        


        

        List<Order> recentOrders = dao.getRecentOrders();

        request.setAttribute("recentOrders", recentOrders);
        request.setAttribute("userCount", udao.getTotalUser());
        request.setAttribute("restoCount", rdao.getRestaurantCount());
        request.setAttribute("totalOrders", dao.getTotalOrders());
        request.setAttribute("totalRevenue", dao.getTotalRevenue());
        
        

        request.getRequestDispatcher("Adminpanel.jsp")
               .forward(request, response);
    }
}