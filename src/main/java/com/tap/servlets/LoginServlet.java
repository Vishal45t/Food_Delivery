package com.tap.servlets;

import java.io.IOException;
import java.io.PrintWriter;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.DAOImplementation.UserDAOImpl;
import com.tap.Model.User;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        RequestDispatcher rd = req.getRequestDispatcher("Login.jsp");
        rd.forward(req, resp);
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        resp.setContentType("text/html");
        
        UserDAOImpl ud = new UserDAOImpl();
        User user = ud.getUser(email);

        if (user == null) {

            resp.sendRedirect("login");
            return;
        }

        boolean isValid =
                BCrypt.checkpw(
                        password,
                        user.getPassword());

        if (isValid) {

            HttpSession session = req.getSession();

            session.setAttribute("loggedInUser", user.getUsername());
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("role", user.getRole());

            resp.sendRedirect("Home");

        }
    }
}