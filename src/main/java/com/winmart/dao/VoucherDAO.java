package com.winmart.dao;

import com.winmart.model.Voucher;
import com.winmart.model.UserVoucher;
import com.winmart.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class VoucherDAO {

    public List<Voucher> getAllVouchers() {
        List<Voucher> list = new ArrayList<>();
        String sql = "SELECT * FROM vouchers ORDER BY points_required ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Voucher v = new Voucher();
                v.setId(rs.getInt("id"));
                v.setCode(rs.getString("code"));
                v.setDiscountAmount(rs.getDouble("discount_amount"));
                v.setPointsRequired(rs.getInt("points_required"));
                v.setDescription(rs.getString("description"));
                list.add(v);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Voucher getVoucherById(int id) {
        String sql = "SELECT * FROM vouchers WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Voucher v = new Voucher();
                v.setId(rs.getInt("id"));
                v.setCode(rs.getString("code"));
                v.setDiscountAmount(rs.getDouble("discount_amount"));
                v.setPointsRequired(rs.getInt("points_required"));
                v.setDescription(rs.getString("description"));
                return v;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<UserVoucher> getUserVouchers(int userId) {
        List<UserVoucher> list = new ArrayList<>();
        String sql = "SELECT uv.*, v.code, v.discount_amount, v.description " +
                     "FROM user_vouchers uv " +
                     "JOIN vouchers v ON uv.voucher_id = v.id " +
                     "WHERE uv.user_id = ? AND uv.is_used = FALSE " +
                     "ORDER BY uv.claimed_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                UserVoucher uv = new UserVoucher();
                uv.setId(rs.getInt("id"));
                uv.setUserId(rs.getInt("user_id"));
                uv.setVoucherId(rs.getInt("voucher_id"));
                uv.setUsed(rs.getBoolean("is_used"));
                uv.setClaimedAt(rs.getString("claimed_at"));

                Voucher v = new Voucher();
                v.setId(uv.getVoucherId());
                v.setCode(rs.getString("code"));
                v.setDiscountAmount(rs.getDouble("discount_amount"));
                v.setDescription(rs.getString("description"));
                
                uv.setVoucher(v);
                list.add(uv);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean exchangeVoucher(int userId, int voucherId, int pointsToDeduct) {
        String insertUV = "INSERT INTO user_vouchers (user_id, voucher_id) VALUES (?, ?)";
        String updateUser = "UPDATE users SET member_points = member_points - ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            
            try (PreparedStatement ps1 = conn.prepareStatement(insertUV);
                 PreparedStatement ps2 = conn.prepareStatement(updateUser)) {
                
                // 1. Thêm vào bảng user_vouchers
                ps1.setInt(1, userId);
                ps1.setInt(2, voucherId);
                ps1.executeUpdate();
                
                // 2. Trừ điểm của user
                ps2.setInt(1, pointsToDeduct);
                ps2.setInt(2, userId);
                ps2.executeUpdate();
                
                conn.commit();
                return true;
            } catch (Exception ex) {
                conn.rollback();
                ex.printStackTrace();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean markVoucherAsUsed(int userVoucherId) {
        String sql = "UPDATE user_vouchers SET is_used = TRUE WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userVoucherId);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
