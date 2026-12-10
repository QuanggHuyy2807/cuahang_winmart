package com.winmart.dao;

import com.winmart.model.User;
import com.winmart.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    public User checkLogin(String phone, String password) {
        String sql = "SELECT * FROM users WHERE phone_number = ? AND password = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, phone);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                User u = new User();
                u.setId(rs.getInt("id"));
                u.setPhoneNumber(rs.getString("phone_number"));
                u.setFullName(rs.getString("full_name"));
                u.setRole(rs.getString("role"));
                u.setMemberPoints(rs.getInt("member_points"));
                u.setMemberTier(rs.getString("member_tier"));
                return u;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean register(User user) {
        String checkSql = "SELECT * FROM users WHERE phone_number = ?";
        String insertSql = "INSERT INTO users (phone_number, password, full_name, dob, gender, referral_code, role) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
            
            checkPs.setString(1, user.getPhoneNumber());
            if (checkPs.executeQuery().next()) return false; // SĐT đã tồn tại
            
            try (PreparedStatement insertPs = conn.prepareStatement(insertSql)) {
                insertPs.setString(1, user.getPhoneNumber());
                insertPs.setString(2, user.getPassword());
                insertPs.setString(3, user.getFullName());
                insertPs.setString(4, user.getDob());
                insertPs.setString(5, user.getGender());
                insertPs.setString(6, user.getReferralCode());
                insertPs.setString(7, user.getRole());
                insertPs.executeUpdate();
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Lấy tất cả hội viên (không tính admin) — cho trang Admin Quản lý Hội viên
    public List<User> getAllMembers() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE role = 'member' ORDER BY id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User u = new User();
                u.setId(rs.getInt("id"));
                u.setPhoneNumber(rs.getString("phone_number"));
                u.setFullName(rs.getString("full_name"));
                u.setDob(rs.getString("dob"));
                u.setGender(rs.getString("gender"));
                u.setReferralCode(rs.getString("referral_code"));
                u.setRole(rs.getString("role"));
                u.setMemberPoints(rs.getInt("member_points"));
                u.setMemberTier(rs.getString("member_tier"));
                list.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Xóa hội viên theo ID
    public boolean deleteUser(int id) {
        String sql = "DELETE FROM users WHERE id = ? AND role = 'member'";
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

    public boolean updatePointsAndTier(int userId, int newPoints, String newTier) {
        String sql = "UPDATE users SET member_points = ?, member_tier = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, newPoints);
            ps.setString(2, newTier);
            ps.setInt(3, userId);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}