package com.tap.DAOImplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.UserDAO;
import com.tap.Model.User;
import com.tap.Utility.DBConnection;

public class UserDAOImpl implements UserDAO {

    @Override
    public void addUser(User user) {

        String query =
                "INSERT INTO User(Username,Password,Email,Phone,Address,Role,CreatedDate,LastLoginDate) "
                        + "VALUES(?,?,?,?,?,?,?,?)";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getPhone());
            ps.setString(5, user.getAddress());
            ps.setString(6, user.getRole());
            ps.setTimestamp(7, user.getCreateDate());
            ps.setTimestamp(8, user.getLastLoginDate());

            int rows = ps.executeUpdate();

            System.out.println("Rows Inserted = " + rows);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    @Override
    public int getTotalUser() {

        int totalUsers = 0;

        String sql = "SELECT COUNT(*) FROM User";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                totalUsers = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return totalUsers;
    }

    @Override
    public User getUser(String email) {

        User user = null;

        String query =
                "SELECT * FROM User WHERE Email=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                user = new User();

                user.setUserId(rs.getInt("UserId"));
                user.setUsername(rs.getString("Username"));
                user.setPassword(rs.getString("Password"));
                user.setEmail(rs.getString("Email"));
                user.setPhone(rs.getString("Phone"));
                user.setAddress(rs.getString("Address"));
                user.setRole(rs.getString("Role"));
                user.setCreateDate(
                        rs.getTimestamp("CreatedDate"));
                user.setLastLoginDate(
                        rs.getTimestamp("LastLoginDate"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }

    @Override
    public void updateUser(User user) {

        String query =
                "UPDATE User SET Username=?,Password=?,Email=?,Phone=?,Address=?,Role=? WHERE UserId=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getPhone());
            ps.setString(5, user.getAddress());
            ps.setString(6, user.getRole());
            ps.setInt(7, user.getUserId());

            int rows = ps.executeUpdate();

            System.out.println("Rows Updated = " + rows);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteUser(int userId) {

        String query =
                "DELETE FROM User WHERE UserId=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setInt(1, userId);

            int rows = ps.executeUpdate();

            System.out.println("Rows Deleted = " + rows);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<User> getAllUsers() {

        List<User> users = new ArrayList<>();

        String query =
                "SELECT * FROM User";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                User user = new User();

                user.setUserId(rs.getInt("UserId"));
                user.setUsername(rs.getString("Username"));
                user.setPassword(rs.getString("Password"));
                user.setEmail(rs.getString("Email"));
                user.setPhone(rs.getString("Phone"));
                user.setAddress(rs.getString("Address"));
                user.setRole(rs.getString("Role"));
                user.setCreateDate(
                        rs.getTimestamp("CreatedDate"));
                user.setLastLoginDate(
                        rs.getTimestamp("LastLoginDate"));

                users.add(user);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return users;
    }
}