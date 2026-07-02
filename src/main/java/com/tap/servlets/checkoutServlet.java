package com.tap.servlets;

import java.io.IOException;

import com.tap.Model.Cart;
import com.tap.Model.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/Checkout")
public class checkoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        Cart cart = (Cart) req.getSession()
                              .getAttribute("cart");

        if(cart != null) {

            for(CartItem item : cart.getItems()) {
                System.out.println(
                    "MenuId: " + item.getMenuId() +
                    ", Name: " + item.getItemName() +
                    ", Quantity: " + item.getQuantity() +
                    ", Price: " + item.getPrice()
                );
            }
        }
        
        req.setAttribute("cart", cart);
        req.getRequestDispatcher("Checkout.jsp").forward(req, resp);
    }
}
