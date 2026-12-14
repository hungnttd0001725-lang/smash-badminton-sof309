package com.javaweb.dao;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.DanhGia;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ReviewDAO {
    private static final Logger LOGGER = Logger.getLogger(ReviewDAO.class.getName());


    /** Lấy danh sách đánh giá của 1 sản phẩm */
    public List<DanhGia> getReviewsByProductId(int productId) {
        List<DanhGia> list = new ArrayList<>();
        String query = "SELECT d.*, n.HoTen as TenNguoiDung FROM DANH_GIA d " +
                       "JOIN NGUOI_DUNG n ON d.MaNguoiDung = n.MaNguoiDung " +
                       "WHERE d.MaSanPham = ? ORDER BY d.NgayGuiDanhGia DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    DanhGia dg = new DanhGia();
                    dg.setMaDanhGia(rs.getInt("MaDanhGia"));
                    dg.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                    dg.setMaSanPham(rs.getInt("MaSanPham"));
                    dg.setSoDiemDanhGia(rs.getInt("SoDiemDanhGia"));
                    dg.setBinhLuan(rs.getString("BinhLuan"));
                    dg.setNgayGuiDanhGia(rs.getTimestamp("NgayGuiDanhGia"));
                    dg.setTenNguoiDung(rs.getString("TenNguoiDung"));
                    list.add(dg);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /** Kiểm tra xem user đã mua sản phẩm và đơn hàng đã giao thành công chưa */
    public boolean canUserReview(int userId, int productId) {
        String query = "SELECT 1 FROM DON_HANG dh " +
                       "JOIN CHI_TIET_DON_HANG ct ON dh.MaDonHang = ct.MaDonHang " +
                       "WHERE dh.MaNguoiDung = ? AND ct.MaSanPham = ? AND (dh.TrangThaiDonHang = N'Hoàn thành' OR dh.TrangThaiDonHang = 'Delivered')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    /** Kiểm tra xem user đã từng đánh giá sản phẩm này chưa (chống review flooding) */
    public boolean hasUserReviewed(int userId, int productId) {
        String query = "SELECT 1 FROM DANH_GIA WHERE MaNguoiDung = ? AND MaSanPham = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    /** Thêm đánh giá mới */
    public boolean insertReview(DanhGia dg) {
        String query = "INSERT INTO DANH_GIA (MaNguoiDung, MaSanPham, SoDiemDanhGia, BinhLuan) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, dg.getMaNguoiDung());
            ps.setInt(2, dg.getMaSanPham());
            ps.setInt(3, dg.getSoDiemDanhGia());
            ps.setString(4, dg.getBinhLuan());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    /** Lấy điểm đánh giá trung bình */
    public double getAverageRating(int productId) {
        String query = "SELECT AVG(CAST(SoDiemDanhGia AS FLOAT)) FROM DANH_GIA WHERE MaSanPham = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble(1);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return 0;
    }

    /** Đếm số lượng đánh giá */
    public int countReviews(int productId) {
        String query = "SELECT COUNT(*) FROM DANH_GIA WHERE MaSanPham = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return 0;
    }

    /** Lấy tất cả đánh giá (Admin) */
    public List<DanhGia> getAllReviews() {
        List<DanhGia> list = new ArrayList<>();
        String query = "SELECT d.*, n.HoTen as TenNguoiDung FROM DANH_GIA d " +
                       "JOIN NGUOI_DUNG n ON d.MaNguoiDung = n.MaNguoiDung " +
                       "ORDER BY d.MaDanhGia ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                DanhGia dg = new DanhGia();
                dg.setMaDanhGia(rs.getInt("MaDanhGia"));
                dg.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                dg.setMaSanPham(rs.getInt("MaSanPham"));
                dg.setSoDiemDanhGia(rs.getInt("SoDiemDanhGia"));
                dg.setBinhLuan(rs.getString("BinhLuan"));
                dg.setNgayGuiDanhGia(rs.getTimestamp("NgayGuiDanhGia"));
                dg.setTenNguoiDung(rs.getString("TenNguoiDung"));
                list.add(dg);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /** Xóa đánh giá (Admin) */
    public boolean deleteReview(int maDanhGia) {
        String query = "DELETE FROM DANH_GIA WHERE MaDanhGia = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, maDanhGia);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }
}
