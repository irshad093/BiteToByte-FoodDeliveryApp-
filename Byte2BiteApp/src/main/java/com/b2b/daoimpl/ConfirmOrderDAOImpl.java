package com.b2b.daoimpl;

import com.b2b.dao.ConfirmOrderDAO;
import com.b2b.models.Cart;
import com.b2b.models.CartItem;
import com.b2b.util.MyConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class ConfirmOrderDAOImpl implements ConfirmOrderDAO {

    @Override
    public boolean placeOrder(int userId, int restaurantId, Cart cart, double total, String paymentMode) {
        Connection conn = null;
        PreparedStatement psOrder = null;
        PreparedStatement psOrderItem = null;
        PreparedStatement psHistory = null;
        ResultSet rs = null;

        try {
            conn = MyConnection.reqConnection();
            conn.setAutoCommit(false); // begin transaction

            // 1. Insert into orders table
            String insertOrder = "INSERT INTO ordertable(restaurantId, userId, orderDate, totalAmount, status, paymentMode) " +
                                 "VALUES (?, ?, NOW(), ?, 'pending', ?)";
            psOrder = conn.prepareStatement(insertOrder, PreparedStatement.RETURN_GENERATED_KEYS);
            psOrder.setInt(1, restaurantId);
            psOrder.setInt(2, userId);
            psOrder.setDouble(3, total);
            psOrder.setString(4, paymentMode);
            psOrder.executeUpdate();

            rs = psOrder.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) {
                orderId = rs.getInt(1);
            } else {
                throw new SQLException("Failed to fetch generated Order ID");
            }

            // 2. Insert into order_items table
            String insertOrderItem = "INSERT INTO orderitem (orderId, menuId, quantity, itemTotal) VALUES (?, ?, ?, ?)";
            psOrderItem = conn.prepareStatement(insertOrderItem);

            for (CartItem item : cart.map.values()) {
                psOrderItem.setInt(1, orderId);
                psOrderItem.setInt(2, item.getItemId());
                psOrderItem.setInt(3, item.getQuantity());
                psOrderItem.setDouble(4, item.getSubTotal());
                psOrderItem.addBatch();
            }
            psOrderItem.executeBatch();

            // 3. Insert into order_history table
            String insertHistory = "INSERT INTO orderhistory (orderId, userId, orderDate, totalAmount, status) " +
                                   "VALUES (?, ?, NOW(), ?, 'pending')";
            psHistory = conn.prepareStatement(insertHistory);
            psHistory.setInt(1, orderId);
            psHistory.setInt(2, userId);
            psHistory.setDouble(3, total);
            psHistory.executeUpdate();

            // If all good, commit transaction
            conn.commit();
            return true;

        }
        catch (Exception e) 
        {
            e.printStackTrace();
            try 
            {
                if (conn != null) conn.rollback();
            }
            catch (SQLException ex) 
            {
                ex.printStackTrace();
            }
            return false;
        }
        finally 
        {
            try 
            {
                if (rs != null) rs.close();
                if (psOrder != null) psOrder.close();
                if (psOrderItem != null) psOrderItem.close();
                if (psHistory != null) psHistory.close();
                if (conn != null) conn.setAutoCommit(true); // reset autocommit
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
