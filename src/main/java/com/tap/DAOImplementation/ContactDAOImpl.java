package com.tap.DAOImplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.ContactDAO;
import com.tap.Model.Contact;
import com.tap.Utility.DBConnection;

public class ContactDAOImpl implements ContactDAO {

    @Override
    public List<Contact> getAllReports() {

        List<Contact> reports = new ArrayList<>();

        String sql = "SELECT * FROM Contact ORDER BY CreatedAt DESC";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Contact contact = new Contact();

                contact.setContactID(rs.getInt("ContactID"));
                contact.setName(rs.getString("Name"));
                contact.setEmail(rs.getString("Email"));
                contact.setSubject(rs.getString("Subject"));
                contact.setMessage(rs.getString("Message"));
                contact.setCreatedAt(rs.getTimestamp("CreatedAt"));

                reports.add(contact);
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return reports;
    }
}