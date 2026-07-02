package com.tap.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.List;

import com.tap.DAOImplementation.ContactDAOImpl;
import com.tap.Model.Contact;
import com.tap.Utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/contact")
public class contactServlet extends HttpServlet {

    private static final String INSERT_QUERY =
            "INSERT INTO Contact(Name, Email, Subject, Message) VALUES(?,?,?,?)";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String subject = req.getParameter("subject");
        String message = req.getParameter("message");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);

            pstmt.setString(1, name);
            pstmt.setString(2, email);
            pstmt.setString(3, subject);
            pstmt.setString(4, message);

            int result = pstmt.executeUpdate();
            
            resp.sendRedirect("Home");
            

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("contact.html");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
    	ContactDAOImpl contactDAO = new ContactDAOImpl();

        List<Contact> reports = contactDAO.getAllReports();
        
        req.setAttribute("reports", reports);
        
        req.getRequestDispatcher("report.jsp")
        .forward(req, resp);
    }
}