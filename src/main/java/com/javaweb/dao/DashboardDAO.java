package com.javaweb.dao;

import com.javaweb.connect.DBConnection;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Enterprise Dashboard & Analytics DAO.
 * 100% Real Database Queries, Index-friendly conditions, No SELECT *, No full-dataset in-memory loads.
 */
public class DashboardDAO {
    private static final Logger LOGGER = Logger.getLogger(DashboardDAO.class.getName());

    /**
     * Lấy thống kê tổng quan theo khoảng thời gian trực tiếp từ database.
     */
    public Map<String, Object> getFilteredGeneralStats(Timestamp start, Timestamp end) {
        Map<String, Object> stats = new HashMap<>();

        // Default zero values
        stats.put("TongDoanhThu", BigDecimal.ZERO);
        stats.put("TongDonHang", 0);
        stats.put("DonHoanThanh", 0);
        stats.put("DonChoXacNhan", 0);
        stats.put("DonDangXuLy", 0);
        stats.put("DonDangGiao", 0);
        stats.put("DonDaHuy", 0);
        stats.put("GiaTriDonTrungBinh", BigDecimal.ZERO);
        stats.put("TongKhachHangMoi", 0);
        stats.put("TongSanPham", 0);
        stats.put("SoLuongTonThap", 0);

        String sqlOrders = "SELECT " +
                "ISNULL(SUM(CASE WHEN TrangThaiDonHang = N'Hoàn thành' THEN TongTien ELSE 0 END), 0) AS TongDoanhThu, " +
                "COUNT(MaDonHang) AS TongDonHang, " +
                "COUNT(CASE WHEN TrangThaiDonHang = N'Hoàn thành' THEN 1 END) AS DonHoanThanh, " +
                "COUNT(CASE WHEN TrangThaiDonHang = N'Chờ xác nhận' THEN 1 END) AS DonChoXacNhan, " +
                "COUNT(CASE WHEN TrangThaiDonHang = N'Đang xử lý' THEN 1 END) AS DonDangXuLy, " +
                "COUNT(CASE WHEN TrangThaiDonHang = N'Đang giao hàng' THEN 1 END) AS DonDangGiao, " +
                "COUNT(CASE WHEN TrangThaiDonHang = N'Đã hủy' THEN 1 END) AS DonDaHuy, " +
                "ISNULL(AVG(CASE WHEN TrangThaiDonHang = N'Hoàn thành' THEN TongTien ELSE NULL END), 0) AS AOV " +
                "FROM DON_HANG " +
                "WHERE (? IS NULL OR NgayDat >= ?) AND (? IS NULL OR NgayDat <= ?)";

        String sqlCustomers = "SELECT COUNT(MaNguoiDung) AS TongKhachHangMoi FROM NGUOI_DUNG " +
                "WHERE (VaiTro IS NULL OR VaiTro != 'Admin') AND (? IS NULL OR NgayTao >= ?) AND (? IS NULL OR NgayTao <= ?)";

        String sqlProducts = "SELECT COUNT(MaSanPham) AS TongSanPham, " +
                "COUNT(CASE WHEN SoLuongTon <= 10 THEN 1 END) AS SoLuongTonThap " +
                "FROM SAN_PHAM WHERE TrangThai IS NULL OR TrangThai != 'Deleted'";

        try (Connection conn = DBConnection.getConnection()) {
            // 1. Order stats
            try (PreparedStatement ps = conn.prepareStatement(sqlOrders)) {
                ps.setTimestamp(1, start);
                ps.setTimestamp(2, start);
                ps.setTimestamp(3, end);
                ps.setTimestamp(4, end);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        BigDecimal tongDoanhThu = rs.getBigDecimal("TongDoanhThu");
                        stats.put("TongDoanhThu", tongDoanhThu != null ? tongDoanhThu : BigDecimal.ZERO);
                        stats.put("TongDonHang", rs.getInt("TongDonHang"));
                        stats.put("DonHoanThanh", rs.getInt("DonHoanThanh"));
                        stats.put("DonChoXacNhan", rs.getInt("DonChoXacNhan"));
                        stats.put("DonDangXuLy", rs.getInt("DonDangXuLy"));
                        stats.put("DonDangGiao", rs.getInt("DonDangGiao"));
                        stats.put("DonDaHuy", rs.getInt("DonDaHuy"));
                        BigDecimal aov = rs.getBigDecimal("AOV");
                        stats.put("GiaTriDonTrungBinh", aov != null ? aov : BigDecimal.ZERO);
                    }
                }
            }

            // 2. New Customers count in range
            try (PreparedStatement ps = conn.prepareStatement(sqlCustomers)) {
                ps.setTimestamp(1, start);
                ps.setTimestamp(2, start);
                ps.setTimestamp(3, end);
                ps.setTimestamp(4, end);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        stats.put("TongKhachHangMoi", rs.getInt("TongKhachHangMoi"));
                    }
                }
            }

            // 3. Products & low stock count
            try (PreparedStatement ps = conn.prepareStatement(sqlProducts);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("TongSanPham", rs.getInt("TongSanPham"));
                    stats.put("SoLuongTonThap", rs.getInt("SoLuongTonThap"));
                }
            }

        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi truy vấn Dashboard stats: " + e.getMessage(), e);
        }

        return stats;
    }

    /**
     * Lấy chuỗi doanh thu theo thời gian (theo ngày hoặc theo tháng tùy khoảng filter).
     */
    public List<Map<String, Object>> getRevenueOverTime(Timestamp start, Timestamp end, boolean byDay) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql;
        if (byDay) {
            sql = "SELECT CAST(NgayDat AS DATE) AS ThoiGian, " +
                  "ISNULL(SUM(TongTien), 0) AS DoanhThu, " +
                  "COUNT(MaDonHang) AS SoDon " +
                  "FROM DON_HANG " +
                  "WHERE TrangThaiDonHang = N'Hoàn thành' " +
                  "  AND (? IS NULL OR NgayDat >= ?) AND (? IS NULL OR NgayDat <= ?) " +
                  "GROUP BY CAST(NgayDat AS DATE) " +
                  "ORDER BY ThoiGian ASC";
        } else {
            sql = "SELECT CONVERT(VARCHAR(7), NgayDat, 120) AS ThoiGian, " +
                  "ISNULL(SUM(TongTien), 0) AS DoanhThu, " +
                  "COUNT(MaDonHang) AS SoDon " +
                  "FROM DON_HANG " +
                  "WHERE TrangThaiDonHang = N'Hoàn thành' " +
                  "  AND (? IS NULL OR NgayDat >= ?) AND (? IS NULL OR NgayDat <= ?) " +
                  "GROUP BY CONVERT(VARCHAR(7), NgayDat, 120) " +
                  "ORDER BY ThoiGian ASC";
        }

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, start);
            ps.setTimestamp(2, start);
            ps.setTimestamp(3, end);
            ps.setTimestamp(4, end);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("ThoiGian", rs.getString("ThoiGian"));
                    BigDecimal doanhThu = rs.getBigDecimal("DoanhThu");
                    row.put("DoanhThu", doanhThu != null ? doanhThu : BigDecimal.ZERO);
                    row.put("SoDon", rs.getInt("SoDon"));
                    list.add(row);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getRevenueOverTime: " + e.getMessage(), e);
        }
        return list;
    }

    /**
     * Top sản phẩm bán chạy nhất trong khoảng thời gian.
     */
    public List<Map<String, Object>> getTopSellingProducts(Timestamp start, Timestamp end, int limit) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT TOP (?) s.MaSanPham, s.TenSanPham, s.Gia, " +
                     "ISNULL(SUM(c.SoLuong), 0) AS TongBan, " +
                     "ISNULL(SUM(c.SoLuong * c.GiaBan), 0) AS DoanhThu " +
                     "FROM CHI_TIET_DON_HANG c " +
                     "JOIN SAN_PHAM s ON c.MaSanPham = s.MaSanPham " +
                     "JOIN DON_HANG d ON c.MaDonHang = d.MaDonHang " +
                     "WHERE d.TrangThaiDonHang = N'Hoàn thành' " +
                     "  AND (? IS NULL OR d.NgayDat >= ?) AND (? IS NULL OR d.NgayDat <= ?) " +
                     "GROUP BY s.MaSanPham, s.TenSanPham, s.Gia " +
                     "ORDER BY TongBan DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit > 0 ? limit : 10);
            ps.setTimestamp(2, start);
            ps.setTimestamp(3, start);
            ps.setTimestamp(4, end);
            ps.setTimestamp(5, end);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("MaSanPham", rs.getInt("MaSanPham"));
                    row.put("TenSanPham", rs.getString("TenSanPham"));
                    BigDecimal gia = rs.getBigDecimal("Gia");
                    row.put("Gia", gia != null ? gia : BigDecimal.ZERO);
                    row.put("TongBan", rs.getInt("TongBan"));
                    BigDecimal doanhThu = rs.getBigDecimal("DoanhThu");
                    row.put("DoanhThu", doanhThu != null ? doanhThu : BigDecimal.ZERO);
                    list.add(row);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getTopSellingProducts: " + e.getMessage(), e);
        }
        return list;
    }

    /**
     * Lấy danh sách sản phẩm tồn kho thấp (Cảnh báo quản trị).
     */
    public List<Map<String, Object>> getLowStockProducts(int threshold, int limit) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT TOP (?) MaSanPham, TenSanPham, Gia, SoLuongTon, ThuongHieu, TrangThai " +
                     "FROM SAN_PHAM " +
                     "WHERE SoLuongTon <= ? AND (TrangThai IS NULL OR TrangThai != 'Deleted') " +
                     "ORDER BY SoLuongTon ASC, MaSanPham ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit > 0 ? limit : 10);
            ps.setInt(2, threshold > 0 ? threshold : 10);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("MaSanPham", rs.getInt("MaSanPham"));
                    row.put("TenSanPham", rs.getString("TenSanPham"));
                    BigDecimal gia = rs.getBigDecimal("Gia");
                    row.put("Gia", gia != null ? gia : BigDecimal.ZERO);
                    row.put("SoLuongTon", rs.getInt("SoLuongTon"));
                    row.put("ThuongHieu", rs.getString("ThuongHieu"));
                    row.put("TrangThai", rs.getString("TrangThai"));
                    list.add(row);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getLowStockProducts: " + e.getMessage(), e);
        }
        return list;
    }

    /**
     * Thống kê sử dụng Coupon / Mã giảm giá trong khoảng thời gian.
     */
    public Map<String, Object> getCouponUsageStats(Timestamp start, Timestamp end) {
        Map<String, Object> stats = new HashMap<>();
        stats.put("SoDonCoCoupon", 0);
        stats.put("TongTienGiam", BigDecimal.ZERO);
        stats.put("SoMaDaDung", 0);

        String sql = "SELECT " +
                "COUNT(DISTINCT d.MaDonHang) AS SoDonCoCoupon, " +
                "ISNULL(SUM(m.GiaTriGiam), 0) AS TongTienGiam, " +
                "COUNT(DISTINCT d.MaGiamGia) AS SoMaDaDung " +
                "FROM DON_HANG d " +
                "JOIN MA_GIAM_GIA m ON d.MaGiamGia = m.MaGiamGia " +
                "WHERE (? IS NULL OR d.NgayDat >= ?) AND (? IS NULL OR d.NgayDat <= ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, start);
            ps.setTimestamp(2, start);
            ps.setTimestamp(3, end);
            ps.setTimestamp(4, end);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("SoDonCoCoupon", rs.getInt("SoDonCoCoupon"));
                    BigDecimal tongTienGiam = rs.getBigDecimal("TongTienGiam");
                    stats.put("TongTienGiam", tongTienGiam != null ? tongTienGiam : BigDecimal.ZERO);
                    stats.put("SoMaDaDung", rs.getInt("SoMaDaDung"));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getCouponUsageStats: " + e.getMessage(), e);
        }
        return stats;
    }

    /**
     * Thống kê phương thức thanh toán trong khoảng thời gian.
     */
    public List<Map<String, Object>> getPaymentMethodStats(Timestamp start, Timestamp end) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT " +
                "ISNULL(PhuongThucThanhToan, N'Khác') AS PhuongThuc, " +
                "COUNT(MaDonHang) AS SoDon, " +
                "ISNULL(SUM(TongTien), 0) AS TongGiaTri, " +
                "COUNT(CASE WHEN TrangThaiThanhToan = N'Đã thanh toán' THEN 1 END) AS SoDonDaThanhToan " +
                "FROM DON_HANG " +
                "WHERE (? IS NULL OR NgayDat >= ?) AND (? IS NULL OR NgayDat <= ?) " +
                "GROUP BY PhuongThucThanhToan " +
                "ORDER BY SoDon DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, start);
            ps.setTimestamp(2, start);
            ps.setTimestamp(3, end);
            ps.setTimestamp(4, end);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("PhuongThuc", rs.getString("PhuongThuc"));
                    row.put("SoDon", rs.getInt("SoDon"));
                    BigDecimal tongGiaTri = rs.getBigDecimal("TongGiaTri");
                    row.put("TongGiaTri", tongGiaTri != null ? tongGiaTri : BigDecimal.ZERO);
                    row.put("SoDonDaThanhToan", rs.getInt("SoDonDaThanhToan"));
                    list.add(row);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getPaymentMethodStats: " + e.getMessage(), e);
        }
        return list;
    }

    /**
     * Thống kê Hóa Đơn trong khoảng thời gian.
     */
    public Map<String, Object> getInvoiceStats(Timestamp start, Timestamp end) {
        Map<String, Object> stats = new HashMap<>();
        stats.put("TongHoaDon", 0);
        stats.put("TongGiaTriHoaDon", BigDecimal.ZERO);
        stats.put("DaPhatHanh", 0);
        stats.put("DaHuy", 0);

        String sql = "SELECT " +
                "COUNT(MaHoaDon) AS TongHoaDon, " +
                "ISNULL(SUM(TongThanhToan), 0) AS TongGiaTriHoaDon, " +
                "COUNT(CASE WHEN TrangThai = N'Đã phát hành' THEN 1 END) AS DaPhatHanh, " +
                "COUNT(CASE WHEN TrangThai = N'Đã hủy' THEN 1 END) AS DaHuy " +
                "FROM HOA_DON " +
                "WHERE (? IS NULL OR NgayLap >= ?) AND (? IS NULL OR NgayLap <= ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, start);
            ps.setTimestamp(2, start);
            ps.setTimestamp(3, end);
            ps.setTimestamp(4, end);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("TongHoaDon", rs.getInt("TongHoaDon"));
                    BigDecimal tongGiaTriHoaDon = rs.getBigDecimal("TongGiaTriHoaDon");
                    stats.put("TongGiaTriHoaDon", tongGiaTriHoaDon != null ? tongGiaTriHoaDon : BigDecimal.ZERO);
                    stats.put("DaPhatHanh", rs.getInt("DaPhatHanh"));
                    stats.put("DaHuy", rs.getInt("DaHuy"));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getInvoiceStats: " + e.getMessage(), e);
        }
        return stats;
    }

    // ── Backward Compatibility Methods ─────────────────────────────────────
    public Map<String, Object> getGeneralStats() {
        return getFilteredGeneralStats(null, null);
    }

    public List<Map<String, Object>> getTopSellingProducts() {
        return getTopSellingProducts(null, null, 10);
    }

    public List<Map<String, Object>> getMonthlyRevenue() {
        return getRevenueOverTime(null, null, false);
    }

    /**
     * Lấy danh sách đơn hàng thực tế từ database (Bảng DON_HANG & NGUOI_DUNG).
     * Tuyệt đối không dùng dữ liệu mẫu ảo.
     */
    public List<Map<String, Object>> getRecentOrders(int limit) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT TOP (?) d.MaDonHang, ISNULL(u.HoTen, N'Khách vãng lai') AS KhachHang, " +
                     "d.TongTien, d.TrangThaiDonHang, d.NgayDat, " +
                     "ISNULL(d.PhuongThucThanhToan, N'COD') AS PhuongThucThanhToan, " +
                     "ISNULL(d.TrangThaiThanhToan, N'Chưa thanh toán') AS TrangThaiThanhToan " +
                     "FROM DON_HANG d " +
                     "LEFT JOIN NGUOI_DUNG u ON d.MaNguoiDung = u.MaNguoiDung " +
                     "ORDER BY d.NgayDat DESC, d.MaDonHang DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit > 0 ? limit : 20);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("MaDonHang", rs.getInt("MaDonHang"));
                    row.put("KhachHang", rs.getString("KhachHang"));
                    BigDecimal tongTien = rs.getBigDecimal("TongTien");
                    row.put("TongTien", tongTien != null ? tongTien : BigDecimal.ZERO);
                    row.put("TrangThaiDonHang", rs.getString("TrangThaiDonHang"));
                    Timestamp ngayDat = rs.getTimestamp("NgayDat");
                    row.put("NgayDat", ngayDat != null ? ngayDat.toString() : "");
                    row.put("PhuongThucThanhToan", rs.getString("PhuongThucThanhToan"));
                    row.put("TrangThaiThanhToan", rs.getString("TrangThaiThanhToan"));
                    list.add(row);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getRecentOrders: " + e.getMessage(), e);
        }
        return list;
    }
}
