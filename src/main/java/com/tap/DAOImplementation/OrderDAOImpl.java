package com.tap.DAOImplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderDAO;
import com.tap.Model.Order;
import com.tap.Utility.DBConnection;

public class OrderDAOImpl implements OrderDAO {

    @Override
    public int addOrder(Order order) {

        int orderId = 0;

        String sql = "INSERT INTO OrderTable(UserID, RestaurantID, TotalAmount, Status, PaymentMethod) VALUES (?, ?, ?, ?, ?)";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getRestaurantId());
            ps.setDouble(3, order.getTotalAmount());
            ps.setString(4, order.getStatus());
            ps.setString(5, order.getPaymentMethod());

            int rows = ps.executeUpdate();

            System.out.println("Rows Inserted : " + rows);

            ResultSet rs = ps.getGeneratedKeys();

            if (rs.next()) {
                orderId = rs.getInt(1);
                System.out.println("Generated Order ID : " + orderId);
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orderId;
    }

    @Override
    public List<Order> getRecentOrders() {

        List<Order> orders = new ArrayList<>();

        String sql =
                "SELECT " +
                "o.OrderID, " +
                "u.Username AS CustomerName, " +
                "r.Name AS RestaurantName, " +
                "o.TotalAmount, " +
                "o.Status " +
                "FROM OrderTable o " +
                "INNER JOIN User u ON o.UserID = u.UserID " +
                "INNER JOIN Restaurant r ON o.RestaurantID = r.RestaurantID " +
                "ORDER BY o.OrderDate DESC";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Order order = new Order();

                order.setOrderId(rs.getInt("OrderID"));
                order.setCustomerName(rs.getString("CustomerName"));
                order.setRestaurantName(rs.getString("RestaurantName"));
                order.setTotalAmount(rs.getDouble("TotalAmount"));
                order.setStatus("Delivered");

                orders.add(order);
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
    }

    @Override
    public List<Order> getOrdersByUserId(int userId) {

        List<Order> orders = new ArrayList<>();

        String sql =
                "SELECT " +
                "o.OrderID, " +
                "u.Username AS CustomerName, " + 
                "r.Name AS RestaurantName, " +
                "o.TotalAmount, " +
                "o.Status, " +
                "o.PaymentMethod, " +
                "o.OrderDate " +
                "FROM OrderTable o " +
                "INNER JOIN User u ON o.UserID = u.UserID " +
                "INNER JOIN Restaurant r ON o.RestaurantID = r.RestaurantID " +
                "WHERE o.UserID = ? " +
                "ORDER BY o.OrderDate DESC";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Order order = new Order();

                order.setOrderId(rs.getInt("OrderID"));
                order.setCustomerName(rs.getString("CustomerName"));
                order.setRestaurantName(rs.getString("RestaurantName"));
                order.setTotalAmount(rs.getDouble("TotalAmount"));
                order.setStatus(rs.getString("Status"));
                order.setPaymentMethod(rs.getString("PaymentMethod"));
                order.setOrderDate(rs.getTimestamp("OrderDate"));

                orders.add(order);
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
    }

    @Override
    public int getTotalOrders() {

        int totalOrders = 0;

        String sql = "SELECT COUNT(*) FROM OrderTable";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                totalOrders = rs.getInt(1);
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return totalOrders;
    }

    @Override
    public double getTotalRevenue() {

        double totalRevenue = 0;

        String sql = "SELECT COALESCE(SUM(TotalAmount),0) FROM OrderTable";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                totalRevenue = rs.getDouble(1);
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return totalRevenue;
    }
}
