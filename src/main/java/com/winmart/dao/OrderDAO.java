package com.winmart.dao;

import com.winmart.model.Order;
import com.winmart.model.OrderItem;
import com.winmart.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    // Tạo đơn hàng mới (trong transaction: tạo order + order_items + trừ tồn kho)
    public int createOrder(Order order, List<OrderItem> items) {
        String orderSql = "INSERT INTO orders (user_id, total_amount, status, shipping_address, phone, note) VALUES (?, ?, 'pending', ?, ?, ?)";
        String itemSql = "INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
        String stockSql = "UPDATE products SET stock_quantity = stock_quantity - ? WHERE id = ? AND stock_quantity >= ?";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Bắt đầu transaction

            // 1. Tạo đơn hàng
            PreparedStatement orderPs = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            orderPs.setInt(1, order.getUserId());
            orderPs.setDouble(2, order.getTotalAmount());
            orderPs.setString(3, order.getShippingAddress());
            orderPs.setString(4, order.getPhone());
            orderPs.setString(5, order.getNote());
            orderPs.executeUpdate();

            ResultSet keys = orderPs.getGeneratedKeys();
            int orderId = 0;
            if (keys.next()) {
                orderId = keys.getInt(1);
            }

            // 2. Thêm chi tiết đơn hàng + trừ tồn kho
            for (OrderItem item : items) {
                // Thêm item
                PreparedStatement itemPs = conn.prepareStatement(itemSql);
                itemPs.setInt(1, orderId);
                itemPs.setInt(2, item.getProductId());
                itemPs.setInt(3, item.getQuantity());
                itemPs.setDouble(4, item.getPrice());
                itemPs.executeUpdate();

                // Trừ tồn kho
                PreparedStatement stockPs = conn.prepareStatement(stockSql);
                stockPs.setInt(1, item.getQuantity());
                stockPs.setInt(2, item.getProductId());
                stockPs.setInt(3, item.getQuantity());
                int updated = stockPs.executeUpdate();
                if (updated == 0) {
                    conn.rollback(); // Không đủ hàng → rollback
                    return -1;
                }
            }

            conn.commit(); // Thành công → commit
            return orderId;

        } catch (Exception e) {
            e.printStackTrace();
            try { if (conn != null) conn.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
        } finally {
            try { if (conn != null) { conn.setAutoCommit(true); conn.close(); } } catch (Exception ex) { ex.printStackTrace(); }
        }
        return -1;
    }

    // Lấy tất cả đơn hàng (cho Admin)
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT o.*, u.full_name AS user_name FROM orders o LEFT JOIN users u ON o.user_id = u.id ORDER BY o.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapOrder(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // Lấy đơn hàng theo user_id (cho khách xem lịch sử)
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT o.*, u.full_name AS user_name FROM orders o LEFT JOIN users u ON o.user_id = u.id WHERE o.user_id = ? ORDER BY o.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapOrder(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // Lấy 1 đơn hàng theo ID
    public Order getOrderById(int orderId) {
        String sql = "SELECT o.*, u.full_name AS user_name FROM orders o LEFT JOIN users u ON o.user_id = u.id WHERE o.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapOrder(rs);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // Lấy chi tiết đơn hàng (danh sách sản phẩm trong đơn)
    public List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> list = new ArrayList<>();
        String sql = "SELECT oi.*, p.name AS product_name, p.image_url AS product_image FROM order_items oi LEFT JOIN products p ON oi.product_id = p.id WHERE oi.order_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setId(rs.getInt("id"));
                item.setOrderId(rs.getInt("order_id"));
                item.setProductId(rs.getInt("product_id"));
                item.setProductName(rs.getString("product_name"));
                item.setProductImage(rs.getString("product_image"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getDouble("price"));
                list.add(item);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // Cập nhật trạng thái đơn hàng (Admin)
    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            ps.executeUpdate();
            return true;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    // Hủy đơn hàng bởi người dùng (chỉ khi đơn đang pending) và hoàn lại số lượng tồn kho
    public boolean cancelOrder(int orderId, int userId) {
        String checkSql = "SELECT status FROM orders WHERE id = ? AND user_id = ?";
        String updateOrderSql = "UPDATE orders SET status = 'cancelled' WHERE id = ? AND user_id = ? AND status = 'pending'";
        String restoreStockSql = "UPDATE products SET stock_quantity = stock_quantity + ? WHERE id = ?";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // Kiểm tra trạng thái đơn
            try (PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
                checkPs.setInt(1, orderId);
                checkPs.setInt(2, userId);
                ResultSet rs = checkPs.executeQuery();
                if (!rs.next() || !"pending".equalsIgnoreCase(rs.getString("status"))) {
                    conn.rollback();
                    return false;
                }
            }

            // Lấy danh sách sản phẩm để hoàn lại kho
            List<OrderItem> items = getOrderItems(orderId);

            // Cập nhật trạng thái đơn
            try (PreparedStatement orderPs = conn.prepareStatement(updateOrderSql)) {
                orderPs.setInt(1, orderId);
                orderPs.setInt(2, userId);
                int updated = orderPs.executeUpdate();
                if (updated == 0) {
                    conn.rollback();
                    return false;
                }
            }

            // Hoàn lại tồn kho
            for (OrderItem item : items) {
                try (PreparedStatement stockPs = conn.prepareStatement(restoreStockSql)) {
                    stockPs.setInt(1, item.getQuantity());
                    stockPs.setInt(2, item.getProductId());
                    stockPs.executeUpdate();
                }
            }

            conn.commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            try { if (conn != null) conn.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
        } finally {
            try { if (conn != null) { conn.setAutoCommit(true); conn.close(); } } catch (Exception ex) { ex.printStackTrace(); }
        }
        return false;
    }

    // Map ResultSet thành Order
    private Order mapOrder(ResultSet rs) throws Exception {
        Order o = new Order();
        o.setId(rs.getInt("id"));
        o.setUserId(rs.getInt("user_id"));
        o.setTotalAmount(rs.getDouble("total_amount"));
        o.setStatus(rs.getString("status"));
        o.setShippingAddress(rs.getString("shipping_address"));
        o.setPhone(rs.getString("phone"));
        o.setNote(rs.getString("note"));
        o.setCreatedAt(rs.getString("created_at"));
        try { o.setUserName(rs.getString("user_name")); } catch (Exception e) {}
        return o;
    }
}
