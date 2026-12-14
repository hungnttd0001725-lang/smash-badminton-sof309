package com.javaweb.dao;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.SanPhamYeuThich;
import com.javaweb.model.SanPham;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SanPhamYeuThichDAO {
    private static final Logger LOGGER = Logger.getLogger(SanPhamYeuThichDAO.class.getName());

    
    public List<SanPhamYeuThich> getAllWishlists() {
        List<SanPhamYeuThich> list = new ArrayList<>();
        String sql = "SELECT y.*, u.HoTen, s.TenSanPham " +
                     "FROM SAN_PHAM_YEU_THICH y " +
                     "JOIN NGUOI_DUNG u ON y.MaNguoiDung = u.MaNguoiDung " +
                     "JOIN SAN_PHAM s ON y.MaSanPham = s.MaSanPham " +
                     "ORDER BY y.NgayThem DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                SanPhamYeuThich y = new SanPhamYeuThich();
                y.setMaYeuThich(rs.getInt("MaYeuThich"));
                y.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                y.setMaSanPham(rs.getInt("MaSanPham"));
                y.setNgayThem(rs.getTimestamp("NgayThem"));
                y.setTenNguoiDung(rs.getString("HoTen"));
                
                SanPham sp = new SanPham();
                sp.setMaSanPham(rs.getInt("MaSanPham"));
                sp.setTenSanPham(rs.getString("TenSanPham"));
                y.setSanPham(sp);
                
                list.add(y);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi getAllWishlists: ", e);
        }
        return list;
    }

    public List<SanPhamYeuThich> getWishlistByUserId(int userId) {
        List<SanPhamYeuThich> list = new ArrayList<>();
        String sql = "SELECT y.*, s.TenSanPham, s.Gia, h.DuongDanAnh " +
                     "FROM SAN_PHAM_YEU_THICH y " +
                     "JOIN SAN_PHAM s ON y.MaSanPham = s.MaSanPham " +
                     "LEFT JOIN HINH_ANH_SAN_PHAM h ON s.MaSanPham = h.MaSanPham AND h.LaAnhChinh = 1 " +
                     "WHERE y.MaNguoiDung = ? ORDER BY y.NgayThem DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SanPhamYeuThich y = new SanPhamYeuThich();
                    y.setMaYeuThich(rs.getInt("MaYeuThich"));
                    y.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                    y.setMaSanPham(rs.getInt("MaSanPham"));
                    y.setNgayThem(rs.getTimestamp("NgayThem"));
                    
                    SanPham sp = new SanPham();
                    sp.setMaSanPham(rs.getInt("MaSanPham"));
                    sp.setTenSanPham(rs.getString("TenSanPham"));
                    sp.setGia(rs.getBigDecimal("Gia"));
                    sp.setAnhChinh(rs.getString("DuongDanAnh"));
                    y.setSanPham(sp);
                    
                    list.add(y);
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi getWishlistByUserId: ", e);
        }
        return list;
    }

    public boolean addToWishlist(int userId, int productId) {
        String sql = "IF NOT EXISTS (SELECT 1 FROM SAN_PHAM_YEU_THICH WHERE MaNguoiDung = ? AND MaSanPham = ?) " +
                     "BEGIN INSERT INTO SAN_PHAM_YEU_THICH (MaNguoiDung, MaSanPham) VALUES (?, ?) END";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ps.setInt(3, userId);
            ps.setInt(4, productId);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            // Nếu đã tồn tại hoặc đụng unique constraint do race condition, vẫn coi như thành công
            if (checkExists(userId, productId)) {
                return true;
            }
            LOGGER.log(Level.SEVERE, "Lỗi addToWishlist: ", e);
        }
        return false;
    }

    public boolean removeFromWishlist(int userId, int productId) {
        String sql = "DELETE FROM SAN_PHAM_YEU_THICH WHERE MaNguoiDung=? AND MaSanPham=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi removeFromWishlist: ", e);
        }
        return false;
    }
    
    public boolean checkExists(int userId, int productId) {
        String sql = "SELECT 1 FROM SAN_PHAM_YEU_THICH WHERE MaNguoiDung=? AND MaSanPham=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi checkExists wishlist: ", e);
        }
        return false;
    }
}
