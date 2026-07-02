package com.tap.servlets;

import java.io.IOException;

import com.tap.Model.Cart;
import com.tap.Model.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Addcart")
public class cartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
        }

        String action = req.getParameter("action");

        if ("add".equals(action)) {

            int menuId = Integer.parseInt(req.getParameter("menuId"));

            int restaurantId =
                    Integer.parseInt(req.getParameter("restaurantId"));

            float price =
                    Float.parseFloat(req.getParameter("price"));

            String imagePath =
                    req.getParameter("imagePath");

            String itemName =
                    req.getParameter("itemname");

            Integer sessionRestaurantId =
                    (Integer) session.getAttribute("restaurantId");

            // First item in cart
            if (sessionRestaurantId == null) {

                session.setAttribute("restaurantId", restaurantId);

            }
            // Different restaurant
            else if (sessionRestaurantId != restaurantId) {

                cart.getItemsMap().clear();

                session.setAttribute("restaurantId", restaurantId);
            }

            CartItem item = new CartItem(
                    menuId,
                    itemName,
                    restaurantId,
                    price,                                      
                    imagePath,
                    1
            );                   

            cart.addItem(item);
        }

        else if ("plus".equals(action)) {

            int menuId =
                    Integer.parseInt(req.getParameter("menuId"));

            CartItem item =
                    cart.getItemsMap().get(menuId);

            if (item != null) {

                item.setQuantity(item.getQuantity() + 1);
            }
        }
                                                    
        else if ("minus".equals(action)) {

            int menuId =
                    Integer.parseInt(req.getParameter("menuId"));

            CartItem item =
                    cart.getItemsMap().get(menuId);

            if (item != null) {

                if (item.getQuantity() > 1) {

                    item.setQuantity(item.getQuantity() - 1);

                } else {

                    cart.removeItem(menuId);

                    if (cart.isEmpty()) {
                        session.removeAttribute("restaurantId");
                    }
                }
            }
        }

        session.setAttribute("cart", cart);

        resp.sendRedirect("Cart.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        resp.sendRedirect("Cart.jsp");
    }
}