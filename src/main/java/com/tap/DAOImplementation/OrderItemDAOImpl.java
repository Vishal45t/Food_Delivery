package com.tap.DAOImplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.tap.DAO.OrderItemDAO;
import com.tap.Model.OrderItem;
import com.tap.Utility.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {

    private final String INSERT =
            "INSERT INTO OrderItem(OrderID, MenuID, Quantity, ItemTotal) VALUES(?,?,?,?)";

    @Override
    public void addOrderItem(OrderItem item) {

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(INSERT);

            ps.setInt(1, item.getOrderId());
            ps.setInt(2, item.getMenuId());
            ps.setInt(3, item.getQuantity());
            ps.setDouble(4, item.getItemTotal());

            ps.executeUpdate();

        } catch (Exception e) {

            e.printStackTrace();
        }
    }
}