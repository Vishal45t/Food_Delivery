package com.tap.servlets;

import java.io.IOException;
import java.sql.Timestamp;

import com.tap.DAOImplementation.UserDAOImpl;
import com.tap.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        RequestDispatcher rd =
                req.getRequestDispatcher("Signup.jsp");

        rd.forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String role = req.getParameter("role");
        String password = req.getParameter("password");
    

        User user = new User();

        user.setUsername(name);
        String hashedPassword =
                BCrypt.hashpw(password, BCrypt.gensalt(10));

        user.setPassword(hashedPassword);
        user.setEmail(email);
        user.setPhone(phone);
        user.setAddress(address);
        user.setRole(role);

        user.setCreateDate(
                new Timestamp(System.currentTimeMillis()));

        UserDAOImpl dao =
                new UserDAOImpl();

        dao.addUser(user);
        resp.sendRedirect("login");
    }
}