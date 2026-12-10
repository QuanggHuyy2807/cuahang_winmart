package com.winmart.dao;

import com.winmart.model.Category;
import com.winmart.model.Product;
import com.winmart.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {

    // Đọc 1 dòng ResultSet thành đối tượng Product
    private Product mapRow(ResultSet rs) throws Exception {
        Product p = new Product();
        p.setId(rs.getInt("id"));
        p.setName(rs.getString("name"));
        p.setPrice(rs.getDouble("price"));
        p.setOldPrice(rs.getDouble("old_price"));
        p.setImageUrl(rs.getString("image_url"));
        p.setDiscountBadge(rs.getInt("discount_badge"));
        p.setCategoryId(rs.getInt("category_id"));
        p.setStockQuantity(rs.getInt("stock_quantity"));
        // Lấy description nếu có
        try { p.setDescription(rs.getString("description")); } catch (Exception e) {}
        // Lấy tên danh mục nếu có trong ResultSet
        try {
            p.setCategoryName(rs.getString("category_name"));
        } catch (Exception e) {
            // Không phải tất cả query đều JOIN categories
        }
        return p;
    }

    // Lấy sản phẩm Flash Sale duy nhất hôm nay (chỉ các sản phẩm có giảm giá thực sự)
    public List<Product> getFlashSaleProducts(int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name FROM products p LEFT JOIN categories c ON p.category_id = c.id WHERE p.discount_badge > 0 ORDER BY p.discount_badge DESC, p.id ASC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Lấy sản phẩm ưu đãi hội viên
    public List<Product> getVIPOffers(int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name FROM products p LEFT JOIN categories c ON p.category_id = c.id ORDER BY p.id ASC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Lấy top sản phẩm theo danh mục (cho từng khối danh mục ở trang chủ)
    public List<Product> getTopProductsByCategory(int categoryId, int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name FROM products p LEFT JOIN categories c ON p.category_id = c.id WHERE p.category_id = ? ORDER BY p.id ASC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, categoryId);
            ps.setInt(2, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Đếm tổng số lượng sản phẩm theo danh mục
    public int getProductCountByCategory(int categoryId) {
        String sql = "SELECT COUNT(*) FROM products WHERE category_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, categoryId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Lấy danh sách tất cả danh mục kèm top sản phẩm và tổng số lượng
    public List<Category> getCategoriesWithTopProducts(int limitPerCategory) {
        CategoryDAO catDAO = new CategoryDAO();
        List<Category> categories = catDAO.getAllCategories();
        for (Category cat : categories) {
            cat.setProducts(getTopProductsByCategory(cat.getId(), limitPerCategory));
            cat.setTotalProducts(getProductCountByCategory(cat.getId()));
        }
        return categories;
    }

    // Lấy tất cả sản phẩm cho trang chủ (có JOIN lấy tên danh mục)
    public List<Product> getHomeProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name FROM products p LEFT JOIN categories c ON p.category_id = c.id ORDER BY p.id";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Lấy tất cả sản phẩm theo danh mục (khi bấm Xem thêm)
    public List<Product> getProductsByCategory(int categoryId) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name FROM products p LEFT JOIN categories c ON p.category_id = c.id WHERE p.category_id = ? ORDER BY p.id";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, categoryId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Lấy tất cả sản phẩm cho trang Admin
    public List<Product> getAllProducts() {
        return getHomeProducts(); // Cùng query, cùng logic
    }

    // Lấy 1 sản phẩm theo ID (cho trang chi tiết)
    public Product getProductById(int id) {
        String sql = "SELECT p.*, c.name AS category_name FROM products p LEFT JOIN categories c ON p.category_id = c.id WHERE p.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapRow(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // Tìm kiếm sản phẩm theo từ khóa
    public List<Product> searchProducts(String keyword) {
        List<Product> list = new ArrayList<>();
        if (keyword == null || keyword.trim().isEmpty()) {
            return list;
        }
        String clean = keyword.trim();
        String sql = "SELECT p.*, c.name AS category_name FROM products p "
                   + "LEFT JOIN categories c ON p.category_id = c.id "
                   + "WHERE p.name LIKE ? OR p.description LIKE ? OR c.name LIKE ? "
                   + "ORDER BY (p.name LIKE ?) DESC, p.id";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String wildcard = "%" + clean + "%";
            ps.setString(1, wildcard);
            ps.setString(2, wildcard);
            ps.setString(3, wildcard);
            ps.setString(4, wildcard);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Thêm sản phẩm mới
    public boolean addProduct(Product p) {
        String sql = "INSERT INTO products (name, price, old_price, image_url, discount_badge, category_id, stock_quantity) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setDouble(2, p.getPrice());
            ps.setDouble(3, p.getOldPrice());
            ps.setString(4, p.getImageUrl());
            ps.setInt(5, p.getDiscountBadge());
            ps.setInt(6, p.getCategoryId());
            ps.setInt(7, p.getStockQuantity());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Xóa sản phẩm theo ID
    public boolean deleteProduct(int id) {
        String sql = "DELETE FROM products WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Cập nhật sản phẩm
    public boolean updateProduct(Product p) {
        String sql = "UPDATE products SET name=?, price=?, old_price=?, image_url=?, discount_badge=?, category_id=?, stock_quantity=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setDouble(2, p.getPrice());
            ps.setDouble(3, p.getOldPrice());
            ps.setString(4, p.getImageUrl());
            ps.setInt(5, p.getDiscountBadge());
            ps.setInt(6, p.getCategoryId());
            ps.setInt(7, p.getStockQuantity());
            ps.setInt(8, p.getId());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}