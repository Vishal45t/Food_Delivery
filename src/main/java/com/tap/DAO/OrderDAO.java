package com.tap.DAO;
import java.util.List;
import com.tap.Model.Order;
public interface OrderDAO {
    int addOrder(Order order);
    
    int getTotalOrders();
    
    double getTotalRevenue();
    List<Order> getRecentOrders();
    List<Order> getOrdersByUserId(int userId);
}