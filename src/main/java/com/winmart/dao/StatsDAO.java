package com.winmart.dao;

import com.winmart.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.LinkedHashMap;
import java.util.Map;

public class StatsDAO {

    // Tổng doanh thu (tất cả đơn hàng hợp lệ, không tính đơn đã hủy)
    public double getTotalRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM orders WHERE status != 'cancelled'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getDouble(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Doanh thu thực thu từ các đơn đã hoàn thành
    public double getCompletedRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM orders WHERE status = 'completed'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getDouble(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Tổng số đơn hàng
    public int getTotalOrders() {
        String sql = "SELECT COUNT(*) FROM orders";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Đơn chờ xử lý
    public int getPendingOrders() {
        String sql = "SELECT COUNT(*) FROM orders WHERE status = 'pending'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Đơn đang giao
    public int getShippingOrders() {
        String sql = "SELECT COUNT(*) FROM orders WHERE status = 'shipping'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Đơn hoàn thành
    public int getCompletedOrders() {
        String sql = "SELECT COUNT(*) FROM orders WHERE status = 'completed'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Đơn bị hủy
    public int getCancelledOrders() {
        String sql = "SELECT COUNT(*) FROM orders WHERE status = 'cancelled'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Tổng sản phẩm
    public int getTotalProducts() {
        String sql = "SELECT COUNT(*) FROM products";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Sản phẩm sắp hết hàng (stock <= 10)
    public int getLowStockProducts() {
        String sql = "SELECT COUNT(*) FROM products WHERE stock_quantity <= 10";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Tổng hội viên (không tính admin)
    public int getTotalMembers() {
        String sql = "SELECT COUNT(*) FROM users WHERE role = 'member'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Tổng danh mục
    public int getTotalCategories() {
        String sql = "SELECT COUNT(*) FROM categories";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // Top 5 sản phẩm bán chạy nhất (từ đơn hàng hợp lệ)
    public Map<String, Integer> getTopProducts() {
        Map<String, Integer> map = new LinkedHashMap<>();
        String sql = "SELECT p.name, COALESCE(SUM(oi.quantity), 0) as total_sold " +
                     "FROM products p " +
                     "JOIN order_items oi ON p.id = oi.product_id " +
                     "JOIN orders o ON oi.order_id = o.id " +
                     "WHERE o.status != 'cancelled' " +
                     "GROUP BY p.id, p.name " +
                     "ORDER BY total_sold DESC LIMIT 5";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                map.put(rs.getString("name"), rs.getInt("total_sold"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return map;
    }

    // Số lượng sản phẩm theo danh mục (cho biểu đồ)
    public Map<String, Integer> getProductCountByCategory() {
        Map<String, Integer> map = new LinkedHashMap<>();
        String sql = "SELECT c.name, COUNT(p.id) as cnt FROM categories c LEFT JOIN products p ON c.id = p.category_id GROUP BY c.id, c.name ORDER BY cnt DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                map.put(rs.getString("name"), rs.getInt("cnt"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return map;
    }

    // Doanh thu theo từng ngày (14 ngày gần nhất có đơn hàng)
    public Map<String, Double> getDailyRevenue() {
        Map<String, Double> map = new LinkedHashMap<>();
        String sql = "SELECT order_date, daily_total FROM (" +
                     "  SELECT DATE(created_at) as order_date, SUM(total_amount) as daily_total " +
                     "  FROM orders WHERE status != 'cancelled' " +
                     "  GROUP BY DATE(created_at) " +
                     "  ORDER BY order_date DESC LIMIT 14" +
                     ") sub ORDER BY order_date ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                map.put(rs.getString("order_date"), rs.getDouble("daily_total"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return map;
    }
}
