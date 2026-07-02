package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImplementation.OrderDAOImpl;
import com.tap.Model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orderHistory")
public class orderHistoryServlet extends HttpServlet{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		
		int userId = (Integer) session.getAttribute("userId");
		
		OrderDAOImpl dao = new OrderDAOImpl();
		
		List<Order> orders = dao.getOrdersByUserId(userId);
		
		
        req.setAttribute("Orders", orders);
        

        req.getRequestDispatcher("OrderHistory.jsp")
               .forward(req, resp);
	}

}
