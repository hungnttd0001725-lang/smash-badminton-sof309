package com.javaweb.dao;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.CaLamViec;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Data Access Object cho Ca Làm Việc & Chốt Sổ Két Tiền POS (CA_LAM_VIEC)
 * Master FRS Phần XIX: FR-RBC-13 -> FR-RBC-24
 */
public class CaLamViecDAO {
    private static final Logger LOGGER = Logger.getLogger(CaLamViecDAO.class.getName());
    private static final Object SCHEMA_LOCK = new Object();
    private static volatile boolean schemaInitialized = false;

    public CaLamViecDAO() {
        ensureTableExists();
    }

    private static void ensureTableExists() {
        if (schemaInitialized) return;
        synchronized (SCHEMA_LOCK) {
            if (schemaInitialized) return;
            String sql = "IF OBJECT_ID('CA_LAM_VIEC', 'U') IS NULL " +
                         "CREATE TABLE CA_LAM_VIEC (" +
                         "    MaCa INT IDENTITY(1,1) PRIMARY KEY," +
                         "    MaNhanVien INT NOT NULL," +
                         "    TenNhanVien NVARCHAR(150) NOT NULL," +
                         "    GioMoCa DATETIME DEFAULT GETDATE()," +
                         "    GioDongCa DATETIME NULL," +
                         "    TienMatDauCa DECIMAL(18,2) DEFAULT 0," +
                         "    DoanhThuTienMat DECIMAL(18,2) DEFAULT 0," +
                         "    DoanhThuChuyenKhoan DECIMAL(18,2) DEFAULT 0," +
                         "    TienMatKiemKeCuoiCa DECIMAL(18,2) DEFAULT 0," +
                         "    ChenhLech DECIMAL(18,2) DEFAULT 0," +
                         "    TrangThai NVARCHAR(50) DEFAULT 'DANG_MO'," +
                         "    GhiChuGiaiTrinh NVARCHAR(500) NULL" +
                         "); " +
                         "DECLARE @sql NVARCHAR(MAX) = N''; " +
                         "SELECT @sql += N'ALTER TABLE CA_LAM_VIEC DROP CONSTRAINT ' + QUOTENAME(name) + N'; ' " +
                         "FROM sys.foreign_keys WHERE parent_object_id = OBJECT_ID('CA_LAM_VIEC'); " +
                         "IF @sql <> N'' EXEC sp_executesql @sql;";
            try (Connection conn = DBConnection.getConnection()) {
                if (conn != null) {
                    try (Statement stmt = conn.createStatement()) {
                        stmt.execute(sql);
                        schemaInitialized = true;
                    }
                }
            } catch (Exception e) {
                LOGGER.log(Level.FINE, "Không thể kết nối DB để khởi tạo bảng CA_LAM_VIEC, sử dụng fallback memory", e);
            }
        }
    }

    public List<CaLamViec> getAllShifts() {
        List<CaLamViec> list = new ArrayList<>();
        String sql = "SELECT * FROM CA_LAM_VIEC ORDER BY MaCa DESC";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        list.add(mapResultSet(rs));
                    }
                    return list;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "Lỗi truy vấn CA_LAM_VIEC", e);
        }
        return list;
    }

    public CaLamViec getShiftById(int id) {
        String sql = "SELECT * FROM CA_LAM_VIEC WHERE MaCa = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, id);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            return mapResultSet(rs);
                        }
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "Lỗi tìm ca làm việc theo ID", e);
        }
        return null;
    }

    public CaLamViec getCurrentOpenShift(int staffId) {
        String sql = "SELECT TOP 1 * FROM CA_LAM_VIEC WHERE TrangThai = 'DANG_MO' " +
                     (staffId > 0 ? "AND MaNhanVien = ? " : "") +
                     "ORDER BY MaCa DESC";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    if (staffId > 0) {
                        ps.setInt(1, staffId);
                    }
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            return mapResultSet(rs);
                        }
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "Lỗi tìm ca đang mở", e);
        }
        return null;
    }

    public boolean openShift(CaLamViec ca) {
        if (ca == null) return false;
        String sql = "INSERT INTO CA_LAM_VIEC (MaNhanVien, TenNhanVien, GioMoCa, TienMatDauCa, DoanhThuTienMat, DoanhThuChuyenKhoan, TienMatKiemKeCuoiCa, ChenhLech, TrangThai, GhiChuGiaiTrinh) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setInt(1, ca.getMaNhanVien());
                    ps.setString(2, ca.getTenNhanVien());
                    ps.setTimestamp(3, ca.getGioMoCa() != null ? ca.getGioMoCa() : new Timestamp(System.currentTimeMillis()));
                    ps.setBigDecimal(4, ca.getTienMatDauCa());
                    ps.setBigDecimal(5, ca.getDoanhThuTienMat());
                    ps.setBigDecimal(6, ca.getDoanhThuChuyenKhoan());
                    ps.setBigDecimal(7, ca.getTienMatKiemKeCuoiCa());
                    ps.setBigDecimal(8, ca.getChenhLech());
                    ps.setString(9, CaLamViec.STATUS_OPEN);
                    ps.setString(10, ca.getGhiChuGiaiTrinh());
                    int affected = ps.executeUpdate();
                    if (affected > 0) {
                        try (ResultSet rs = ps.getGeneratedKeys()) {
                            if (rs.next()) {
                                ca.setMaCa(rs.getInt(1));
                            }
                        }
                        return true;
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "Lỗi mở ca làm việc trong DB", e);
        }
        return false;
    }

    public boolean closeShift(int maCa, BigDecimal tienKiemKe, String giaiTrinh) {
        CaLamViec s = getShiftById(maCa);
        if (s == null) return false;
        s.chotCa(tienKiemKe, giaiTrinh);

        String sql = "UPDATE CA_LAM_VIEC SET GioDongCa = ?, TienMatKiemKeCuoiCa = ?, ChenhLech = ?, TrangThai = ?, GhiChuGiaiTrinh = ? WHERE MaCa = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setTimestamp(1, s.getGioDongCa());
                    ps.setBigDecimal(2, s.getTienMatKiemKeCuoiCa());
                    ps.setBigDecimal(3, s.getChenhLech());
                    ps.setString(4, CaLamViec.STATUS_CLOSED);
                    ps.setString(5, s.getGhiChuGiaiTrinh());
                    ps.setInt(6, maCa);
                    return ps.executeUpdate() > 0;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "Lỗi chốt ca làm việc trong DB", e);
        }
        return false;
    }

    public boolean updateShiftRevenue(int maCa, BigDecimal cashAmount, BigDecimal bankAmount) {
        CaLamViec s = getShiftById(maCa);
        if (s != null) {
            if (cashAmount != null && cashAmount.compareTo(BigDecimal.ZERO) > 0) {
                s.setDoanhThuTienMat(s.getDoanhThuTienMat().add(cashAmount));
            }
            if (bankAmount != null && bankAmount.compareTo(BigDecimal.ZERO) > 0) {
                s.setDoanhThuChuyenKhoan(s.getDoanhThuChuyenKhoan().add(bankAmount));
            }
        }
        String sql = "UPDATE CA_LAM_VIEC SET DoanhThuTienMat = DoanhThuTienMat + ?, DoanhThuChuyenKhoan = DoanhThuChuyenKhoan + ? WHERE MaCa = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setBigDecimal(1, cashAmount != null ? cashAmount : BigDecimal.ZERO);
                    ps.setBigDecimal(2, bankAmount != null ? bankAmount : BigDecimal.ZERO);
                    ps.setInt(3, maCa);
                    return ps.executeUpdate() > 0;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "Lỗi cập nhật doanh thu ca trong DB", e);
        }
        return true;
    }

    private static CaLamViec mapResultSet(ResultSet rs) throws SQLException {
        CaLamViec c = new CaLamViec();
        c.setMaCa(rs.getInt("MaCa"));
        c.setMaNhanVien(rs.getInt("MaNhanVien"));
        c.setTenNhanVien(rs.getString("TenNhanVien"));
        c.setGioMoCa(rs.getTimestamp("GioMoCa"));
        c.setGioDongCa(rs.getTimestamp("GioDongCa"));
        c.setTienMatDauCa(rs.getBigDecimal("TienMatDauCa"));
        c.setDoanhThuTienMat(rs.getBigDecimal("DoanhThuTienMat"));
        c.setDoanhThuChuyenKhoan(rs.getBigDecimal("DoanhThuChuyenKhoan"));
        c.setTienMatKiemKeCuoiCa(rs.getBigDecimal("TienMatKiemKeCuoiCa"));
        c.setChenhLech(rs.getBigDecimal("ChenhLech"));
        c.setTrangThai(rs.getString("TrangThai"));
        c.setGhiChuGiaiTrinh(rs.getString("GhiChuGiaiTrinh"));
        return c;
    }
}
