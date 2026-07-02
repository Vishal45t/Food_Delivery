package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImplementation.UserDAOImpl;
import com.tap.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/getUserServlet")
public class getUserServlet extends HttpServlet{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		UserDAOImpl udao = new UserDAOImpl();
		
		List<User> user = udao.getAllUsers();
		
		req.setAttribute("users", user);
		
		req.getRequestDispatcher("UserDisplay.jsp")
        .forward(req, resp);
		
		
		}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int userId = Integer.parseInt(req.getParameter("userId"));
		
		UserDAOImpl udao = new UserDAOImpl();
		
		udao.deleteUser(userId);
		
		 resp.sendRedirect("getUserServlet");
	}

}
