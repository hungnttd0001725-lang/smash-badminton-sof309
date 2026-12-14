package com.javaweb.dao;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.ChiTietPhieuNhap;
import com.javaweb.model.PhieuNhapKho;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Data Access Object cho Phiếu Nhập Kho & Chi Tiết Hàng Hóa (PHIEU_NHAP_KHO & CHI_TIET_PHIEU_NHAP)
 * Master FRS Phần XVII: FR-SUP-07 -> FR-SUP-24
 */
public class PhieuNhapKhoDAO {
    private static final Logger LOGGER = Logger.getLogger(PhieuNhapKhoDAO.class.getName());
    private static final Object SCHEMA_LOCK = new Object();
    private static volatile boolean schemaInitialized = false;

    public PhieuNhapKhoDAO() {
        ensureTableExists();
    }

    private static void ensureTableExists() {
        if (schemaInitialized) return;
        synchronized (SCHEMA_LOCK) {
            if (schemaInitialized) return;
            String sqlReceipt = "IF OBJECT_ID('PHIEU_NHAP_KHO', 'U') IS NULL " +
                                "CREATE TABLE PHIEU_NHAP_KHO (" +
                                "    MaPhieuNhap INT IDENTITY(1,1) PRIMARY KEY," +
                                "    MaNCC INT NOT NULL," +
                                "    TenNCC NVARCHAR(255) NULL," +
                                "    MaNguoiNhap INT NULL," +
                                "    NgayNhap DATETIME DEFAULT GETDATE()," +
                                "    TongTienNhap DECIMAL(18,2) DEFAULT 0," +
                                "    TrangThaiThanhToan VARCHAR(50) DEFAULT 'CHUA_THANH_TOAN'," +
                                "    GhiChu NVARCHAR(500) NULL" +
                                ");";
            String sqlItem = "IF OBJECT_ID('CHI_TIET_PHIEU_NHAP', 'U') IS NULL " +
                             "CREATE TABLE CHI_TIET_PHIEU_NHAP (" +
                             "    MaChiTiet INT IDENTITY(1,1) PRIMARY KEY," +
                             "    MaPhieuNhap INT NOT NULL," +
                             "    MaSanPham INT NOT NULL," +
                             "    TenSanPham NVARCHAR(255) NULL," +
                             "    SoLuongNhap INT NOT NULL," +
                             "    DonGiaNhap DECIMAL(18,2) NOT NULL," +
                             "    ThanhTien DECIMAL(18,2) NOT NULL," +
                             "    SoLo VARCHAR(50) NULL," +
                             "    NgaySanXuat DATE NULL" +
                             ");";
            try (Connection conn = DBConnection.getConnection()) {
                if (conn != null) {
                    try (Statement stmt = conn.createStatement()) {
                        stmt.executeUpdate(sqlReceipt);
                        stmt.executeUpdate(sqlItem);
                        schemaInitialized = true;
                    }
                }
            } catch (Exception e) {
                LOGGER.log(Level.FINE, "ensureTableExists PHIEU_NHAP_KHO fallback", e);
            }
        }
    }

    public List<PhieuNhapKho> getAll() {
        List<PhieuNhapKho> list = new ArrayList<>();
        String sql = "SELECT MaPhieuNhap, MaNCC, TenNCC, MaNguoiNhap, NgayNhap, TongTienNhap, TrangThaiThanhToan, GhiChu FROM PHIEU_NHAP_KHO ORDER BY MaPhieuNhap DESC";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        PhieuNhapKho p = new PhieuNhapKho();
                        p.setMaPhieuNhap(rs.getInt("MaPhieuNhap"));
                        p.setMaNCC(rs.getInt("MaNCC"));
                        p.setTenNCC(rs.getString("TenNCC"));
                        p.setMaNguoiNhap(rs.getInt("MaNguoiNhap"));
                        p.setNgayNhap(rs.getTimestamp("NgayNhap"));
                        p.setTongTienNhap(rs.getBigDecimal("TongTienNhap"));
                        p.setTrangThaiThanhToan(rs.getString("TrangThaiThanhToan"));
                        p.setGhiChu(rs.getString("GhiChu"));
                        list.add(p);
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "getAll PHIEU_NHAP_KHO", e);
        }
        return list;
    }

    public PhieuNhapKho getById(int id) {
        String sql = "SELECT MaPhieuNhap, MaNCC, TenNCC, MaNguoiNhap, NgayNhap, TongTienNhap, TrangThaiThanhToan, GhiChu FROM PHIEU_NHAP_KHO WHERE MaPhieuNhap = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, id);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            PhieuNhapKho p = new PhieuNhapKho();
                            p.setMaPhieuNhap(rs.getInt("MaPhieuNhap"));
                            p.setMaNCC(rs.getInt("MaNCC"));
                            p.setTenNCC(rs.getString("TenNCC"));
                            p.setMaNguoiNhap(rs.getInt("MaNguoiNhap"));
                            p.setNgayNhap(rs.getTimestamp("NgayNhap"));
                            p.setTongTienNhap(rs.getBigDecimal("TongTienNhap"));
                            p.setTrangThaiThanhToan(rs.getString("TrangThaiThanhToan"));
                            p.setGhiChu(rs.getString("GhiChu"));
                            return p;
                        }
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "getById PHIEU_NHAP_KHO", e);
        }
        return null;
    }

    public boolean insert(PhieuNhapKho pnk, List<ChiTietPhieuNhap> items) {
        if (pnk == null) return false;
        String sqlReceipt = "INSERT INTO PHIEU_NHAP_KHO (MaNCC, TenNCC, MaNguoiNhap, NgayNhap, TongTienNhap, TrangThaiThanhToan, GhiChu) VALUES (?, ?, ?, GETDATE(), ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sqlReceipt, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setInt(1, pnk.getMaNCC());
                    ps.setString(2, pnk.getTenNCC());
                    ps.setInt(3, pnk.getMaNguoiNhap());
                    ps.setBigDecimal(4, pnk.getTongTienNhap());
                    ps.setString(5, pnk.getTrangThaiThanhToan());
                    ps.setString(6, pnk.getGhiChu());
                    int affected = ps.executeUpdate();
                    if (affected > 0) {
                        try (ResultSet rs = ps.getGeneratedKeys()) {
                            if (rs.next()) {
                                pnk.setMaPhieuNhap(rs.getInt(1));
                            }
                        }
                        return true;
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "insert PHIEU_NHAP_KHO", e);
        }
        return false;
    }

    public List<ChiTietPhieuNhap> getChiTietByPhieuNhap(int maPhieuNhap) {
        List<ChiTietPhieuNhap> list = new ArrayList<>();
        String sql = "SELECT MaChiTiet, MaPhieuNhap, MaSanPham, TenSanPham, SoLuongNhap, DonGiaNhap, ThanhTien, SoLo, NgaySanXuat FROM CHI_TIET_PHIEU_NHAP WHERE MaPhieuNhap = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, maPhieuNhap);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            ChiTietPhieuNhap c = new ChiTietPhieuNhap();
                            c.setMaChiTiet(rs.getInt("MaChiTiet"));
                            c.setMaPhieuNhap(rs.getInt("MaPhieuNhap"));
                            c.setMaSanPham(rs.getInt("MaSanPham"));
                            c.setTenSanPham(rs.getString("TenSanPham"));
                            c.setSoLuongNhap(rs.getInt("SoLuongNhap"));
                            c.setDonGiaNhap(rs.getBigDecimal("DonGiaNhap"));
                            c.setThanhTien(rs.getBigDecimal("ThanhTien"));
                            c.setSoLo(rs.getString("SoLo"));
                            c.setNgaySanXuat(rs.getDate("NgaySanXuat"));
                            list.add(c);
                        }
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "getChiTietByPhieuNhap", e);
        }
        return list;
    }

    public boolean updatePaymentStatus(int id, String status) {
        String sql = "UPDATE PHIEU_NHAP_KHO SET TrangThaiThanhToan = ? WHERE MaPhieuNhap = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, status);
                    ps.setInt(2, id);
                    return ps.executeUpdate() > 0;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "updatePaymentStatus", e);
        }
        return false;
    }

    public List<PhieuNhapKho> getAllReceipts() {
        return getAll();
    }

    public PhieuNhapKho getReceiptById(int id) {
        return getById(id);
    }

    public boolean createReceipt(PhieuNhapKho r) {
        return insert(r, null);
    }

    public List<ChiTietPhieuNhap> getReceiptDetails(int id) {
        return getChiTietByPhieuNhap(id);
    }
}
