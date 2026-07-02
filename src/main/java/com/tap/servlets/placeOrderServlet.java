package com.tap.servlets;

import java.io.IOException;

import com.tap.DAO.OrderDAO;
import com.tap.DAO.OrderItemDAO;
import com.tap.DAOImplementation.OrderDAOImpl;
import com.tap.DAOImplementation.OrderItemDAOImpl;
import com.tap.DAOImplementation.UserDAOImpl;
import com.tap.Model.Cart;
import com.tap.Model.CartItem;
import com.tap.Model.Order;
import com.tap.Model.OrderItem;
import com.tap.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/PlaceOrder")
public class placeOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        String username = (String) session.getAttribute("loggedInUser");

        if (username == null) {
            resp.sendRedirect("Login.jsp");
            return;
        }
        Cart cart = (Cart) session.getAttribute("cart");


        if (cart == null || cart.isEmpty()) {
            resp.sendRedirect("Cart.jsp");
            return;
        }

        String customerName = req.getParameter("name");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String paymentMode = req.getParameter("paymentMode");

        double total = cart.getTotalAmount();
        double gst = total * 0.05;
        double grandTotal = total + gst;

        int restaurantId = 0;

        for (CartItem item : cart.getItems()) {
            restaurantId = item.getRestaurantId();
            break;
        }

        Order order = new Order();

        UserDAOImpl userDAO = new UserDAOImpl();

        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            resp.sendRedirect("Login.jsp");
            return;
        }

        order.setUserId(userId);
        order.setRestaurantId(restaurantId);
        order.setTotalAmount(grandTotal);
        order.setStatus("Pending");
        order.setPaymentMethod(paymentMode);

        OrderDAO orderDAO = new OrderDAOImpl();

        int orderId = orderDAO.addOrder(order);

        OrderItemDAO orderItemDAO = new OrderItemDAOImpl();

        for (CartItem item : cart.getItems()) {

            OrderItem orderItem = new OrderItem();

            orderItem.setOrderId(orderId);
            orderItem.setMenuId(item.getMenuId());
            orderItem.setQuantity(item.getQuantity());
            orderItem.setItemTotal(item.getPrice() * item.getQuantity());

            orderItemDAO.addOrderItem(orderItem);
        }

        session.setAttribute("customerName", customerName);
        session.setAttribute("phone", phone);
        session.setAttribute("address", address);

        session.removeAttribute("cart");
        session.removeAttribute("restaurantId");

        resp.sendRedirect("Done.html");
    }

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        doPost(req, resp);
    }
}