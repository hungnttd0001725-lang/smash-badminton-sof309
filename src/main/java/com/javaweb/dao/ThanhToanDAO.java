package com.javaweb.dao;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.ThanhToan;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO cho bảng THANH_TOAN - quản lý lịch sử giao dịch thanh toán
 */
public class ThanhToanDAO {
    private static final Logger LOGGER = Logger.getLogger(ThanhToanDAO.class.getName());


    /**
     * Lấy tất cả giao dịch thanh toán (kèm thông tin đơn hàng và khách hàng)
     */
    public List<ThanhToan> getAllPayments() {
        List<ThanhToan> list = new ArrayList<>();
        String sql = "SELECT tt.*, dh.TongTien, dh.TrangThaiDonHang, nd.MaNguoiDung, nd.HoTen AS TenKhachHang, nd.Email " +
                     "FROM THANH_TOAN tt " +
                     "JOIN DON_HANG dh ON tt.MaDonHang = dh.MaDonHang " +
                     "JOIN NGUOI_DUNG nd ON dh.MaNguoiDung = nd.MaNguoiDung " +
                     "ORDER BY tt.ThoiGianThanhToan DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ThanhToan tt = mapRow(rs);
                tt.setTongTien(rs.getBigDecimal("TongTien"));
                tt.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                tt.setTenKhachHang(rs.getString("TenKhachHang"));
                tt.setEmail(rs.getString("Email"));
                tt.setTrangThaiDonHang(rs.getString("TrangThaiDonHang"));
                list.add(tt);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /**
     * Lấy danh sách thanh toán của một User cụ thể
     */
    public List<ThanhToan> getPaymentsByUserId(int userId) {
        List<ThanhToan> list = new ArrayList<>();
        String sql = "SELECT tt.*, dh.TongTien, dh.TrangThaiDonHang, nd.MaNguoiDung, nd.HoTen AS TenKhachHang, nd.Email " +
                     "FROM THANH_TOAN tt " +
                     "JOIN DON_HANG dh ON tt.MaDonHang = dh.MaDonHang " +
                     "JOIN NGUOI_DUNG nd ON dh.MaNguoiDung = nd.MaNguoiDung " +
                     "WHERE dh.MaNguoiDung = ? " +
                     "ORDER BY tt.ThoiGianThanhToan DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ThanhToan tt = mapRow(rs);
                    tt.setTongTien(rs.getBigDecimal("TongTien"));
                tt.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                    tt.setTenKhachHang(rs.getString("TenKhachHang"));
                    tt.setEmail(rs.getString("Email"));
                    tt.setTrangThaiDonHang(rs.getString("TrangThaiDonHang"));
                    list.add(tt);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /**
     * Lấy thanh toán theo mã đơn hàng
     */
    public ThanhToan getPaymentByOrderId(int maDonHang) {
        String sql = "SELECT tt.*, dh.TongTien, dh.TrangThaiDonHang, nd.MaNguoiDung, nd.HoTen AS TenKhachHang, nd.Email " +
                     "FROM THANH_TOAN tt " +
                     "JOIN DON_HANG dh ON tt.MaDonHang = dh.MaDonHang " +
                     "JOIN NGUOI_DUNG nd ON dh.MaNguoiDung = nd.MaNguoiDung " +
                     "WHERE tt.MaDonHang = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, maDonHang);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                ThanhToan tt = mapRow(rs);
                tt.setTongTien(rs.getBigDecimal("TongTien"));
                tt.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                tt.setTenKhachHang(rs.getString("TenKhachHang"));
                tt.setEmail(rs.getString("Email"));
                tt.setTrangThaiDonHang(rs.getString("TrangThaiDonHang"));
                return tt;
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return null;
    }

    /** Lấy thanh toán theo mã đơn hàng (alias cho getPaymentByOrderId) */
    public ThanhToan getThanhToanByMaDonHang(int maDonHang) {
        return getPaymentByOrderId(maDonHang);
    }

    /**
     * Lấy thanh toán theo mã giao dịch (ID)
     */
    public ThanhToan getPaymentById(int maThanhToan) {
        String sql = "SELECT tt.*, dh.TongTien, dh.TrangThaiDonHang, nd.MaNguoiDung, nd.HoTen AS TenKhachHang, nd.Email " +
                     "FROM THANH_TOAN tt " +
                     "JOIN DON_HANG dh ON tt.MaDonHang = dh.MaDonHang " +
                     "JOIN NGUOI_DUNG nd ON dh.MaNguoiDung = nd.MaNguoiDung " +
                     "WHERE tt.MaThanhToan = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, maThanhToan);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                ThanhToan tt = mapRow(rs);
                tt.setTongTien(rs.getBigDecimal("TongTien"));
                tt.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                tt.setTenKhachHang(rs.getString("TenKhachHang"));
                tt.setEmail(rs.getString("Email"));
                tt.setTrangThaiDonHang(rs.getString("TrangThaiDonHang"));
                return tt;
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return null;
    }

    /**
     * Ghi bản ghi thanh toán mới khi khách đặt hàng
     */
    public boolean insertThanhToan(ThanhToan tt) {
        String sql = "INSERT INTO THANH_TOAN (MaDonHang, MaGiaoDich, PhuongThucThanhToan, TrangThai, ThoiGianThanhToan) " +
                     "VALUES (?, ?, ?, ?, GETDATE())";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, tt.getMaDonHang());
            ps.setString(2, tt.getMaGiaoDich());
            ps.setString(3, tt.getPhuongThucThanhToan());
            ps.setString(4, tt.getTrangThai());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    /**
     * Admin duyệt / từ chối thanh toán.
     * Khi duyệt: cập nhật TrangThai THANH_TOAN + TrangThaiThanhToan DON_HANG + TrangThaiDonHang DON_HANG
     */
    public boolean updatePaymentStatus(int maThanhToan, String newStatus) {
        ThanhToan tt = getPaymentById(maThanhToan);
        if (tt == null) return false;

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // 1. Cập nhật trạng thái bảng THANH_TOAN
            String sql1 = "UPDATE THANH_TOAN SET TrangThai = ? WHERE MaThanhToan = ?";
            try (PreparedStatement ps = conn.prepareStatement(sql1)) {
                ps.setString(1, newStatus);
                ps.setInt(2, maThanhToan);
                ps.executeUpdate();
            }

            // 2. Cập nhật trạng thái thanh toán và trạng thái đơn hàng trong bảng DON_HANG
            String ttThanhToan = com.javaweb.constant.PaymentStatus.PAID.getValue().equalsIgnoreCase(newStatus) || "Da thanh toan".equalsIgnoreCase(newStatus) 
                    ? com.javaweb.constant.PaymentStatus.PAID.getValue() 
                    : com.javaweb.constant.PaymentStatus.UNPAID.getValue();
            String ttDonHang = com.javaweb.constant.PaymentStatus.PAID.getValue().equalsIgnoreCase(newStatus) || "Da thanh toan".equalsIgnoreCase(newStatus) 
                    ? com.javaweb.constant.OrderStatus.PROCESSING.getValue() 
                    : (com.javaweb.constant.PaymentStatus.REJECTED.getValue().equalsIgnoreCase(newStatus) || "Tu choi".equalsIgnoreCase(newStatus)
                        ? com.javaweb.constant.OrderStatus.CANCELLED.getValue() 
                        : com.javaweb.constant.OrderStatus.PENDING.getValue());
            String sql2 = "UPDATE DON_HANG SET TrangThaiThanhToan = ?, TrangThaiDonHang = ? WHERE MaDonHang = ?";
            try (PreparedStatement ps = conn.prepareStatement(sql2)) {
                ps.setString(1, ttThanhToan);
                ps.setString(2, ttDonHang);
                ps.setInt(3, tt.getMaDonHang());
                ps.executeUpdate();
            }

            conn.commit();
            return true;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
            try { if (conn != null) conn.rollback(); } catch (SQLException ex) { LOGGER.log(Level.SEVERE, "Loi rollback/close ThanhToanDAO: " + ex.getMessage(), ex); }
        } finally {
            try { if (conn != null) conn.setAutoCommit(true); conn.close(); } catch (Exception ex) { LOGGER.log(Level.SEVERE, "Loi rollback/close ThanhToanDAO: " + ex.getMessage(), ex); }
        }
        return false;
    }

    /**
     * Xóa giao dịch thanh toán
     */
    public boolean deletePayment(int maThanhToan) {
        String sql = "DELETE FROM THANH_TOAN WHERE MaThanhToan = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, maThanhToan);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    /**
     * Đếm số lượng thanh toán đang chờ duyệt
     */
    public int countPendingPayments() {
        String sql = "SELECT COUNT(*) FROM THANH_TOAN WHERE TrangThai = 'Cho xac nhan' OR TrangThai = N'Chờ xác nhận'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return 0;
    }

    private ThanhToan mapRow(ResultSet rs) throws SQLException {
        ThanhToan tt = new ThanhToan();
        tt.setMaThanhToan(rs.getInt("MaThanhToan"));
        tt.setMaDonHang(rs.getInt("MaDonHang"));
        tt.setMaGiaoDich(rs.getString("MaGiaoDich"));
        tt.setPhuongThucThanhToan(rs.getString("PhuongThucThanhToan"));
        tt.setTrangThai(rs.getString("TrangThai"));
        tt.setThoiGianThanhToan(rs.getTimestamp("ThoiGianThanhToan"));
        return tt;
    }
}
