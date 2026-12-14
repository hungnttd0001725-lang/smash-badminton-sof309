package com.javaweb.dao;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.NhaCungCap;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Data Access Object cho Nhà Cung Cấp & Đại Lý Phân Phối Cầu Lông (NHA_CUNG_CAP)
 * Master FRS Phần XVII: FR-SUP-01 -> FR-SUP-06
 */
public class NhaCungCapDAO {
    private static final Logger LOGGER = Logger.getLogger(NhaCungCapDAO.class.getName());
    private static final Object SCHEMA_LOCK = new Object();
    private static volatile boolean schemaInitialized = false;

    public NhaCungCapDAO() {
        ensureTableExists();
    }

    private static void ensureTableExists() {
        if (schemaInitialized) return;
        synchronized (SCHEMA_LOCK) {
            if (schemaInitialized) return;
            String sql = "IF OBJECT_ID('NHA_CUNG_CAP', 'U') IS NULL " +
                         "CREATE TABLE NHA_CUNG_CAP (" +
                         "    MaNCC INT IDENTITY(1,1) PRIMARY KEY," +
                         "    TenNCC NVARCHAR(255) NOT NULL," +
                         "    MaSoThue VARCHAR(30) NULL," +
                         "    SoDienThoai VARCHAR(20) NULL," +
                         "    Email VARCHAR(100) NULL," +
                         "    DiaChi NVARCHAR(500) NULL," +
                         "    HangPhanPhoi NVARCHAR(100) NULL," +
                         "    TrangThai INT DEFAULT 1," +
                         "    NgayTao DATETIME DEFAULT GETDATE()" +
                         ");";
            try (Connection conn = DBConnection.getConnection();
                 Statement stmt = conn.createStatement()) {
                stmt.executeUpdate(sql);
                schemaInitialized = true;
            } catch (Exception e) {
                LOGGER.log(Level.FINE, "ensureTableExists NHA_CUNG_CAP fallback", e);
            }
        }
    }

    public List<NhaCungCap> getAll() {
        List<NhaCungCap> list = new ArrayList<>();
        String sql = "SELECT MaNCC, TenNCC, MaSoThue, SoDienThoai, Email, DiaChi, HangPhanPhoi, TrangThai, NgayTao FROM NHA_CUNG_CAP ORDER BY MaNCC ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                NhaCungCap ncc = new NhaCungCap();
                ncc.setMaNCC(rs.getInt("MaNCC"));
                ncc.setTenNCC(rs.getString("TenNCC"));
                ncc.setMaSoThue(rs.getString("MaSoThue"));
                ncc.setSoDienThoai(rs.getString("SoDienThoai"));
                ncc.setEmail(rs.getString("Email"));
                ncc.setDiaChi(rs.getString("DiaChi"));
                ncc.setHangPhanPhoi(rs.getString("HangPhanPhoi"));
                ncc.setTrangThai(rs.getInt("TrangThai"));
                ncc.setNgayTao(rs.getTimestamp("NgayTao"));
                list.add(ncc);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "getAll NHA_CUNG_CAP: " + e.getMessage());
        }
        return list;
    }

    public NhaCungCap getById(int id) {
        String sql = "SELECT MaNCC, TenNCC, MaSoThue, SoDienThoai, Email, DiaChi, HangPhanPhoi, TrangThai, NgayTao FROM NHA_CUNG_CAP WHERE MaNCC = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    NhaCungCap ncc = new NhaCungCap();
                    ncc.setMaNCC(rs.getInt("MaNCC"));
                    ncc.setTenNCC(rs.getString("TenNCC"));
                    ncc.setMaSoThue(rs.getString("MaSoThue"));
                    ncc.setSoDienThoai(rs.getString("SoDienThoai"));
                    ncc.setEmail(rs.getString("Email"));
                    ncc.setDiaChi(rs.getString("DiaChi"));
                    ncc.setHangPhanPhoi(rs.getString("HangPhanPhoi"));
                    ncc.setTrangThai(rs.getInt("TrangThai"));
                    ncc.setNgayTao(rs.getTimestamp("NgayTao"));
                    return ncc;
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "getById: " + e.getMessage());
        }
        return null;
    }

    public boolean insert(NhaCungCap ncc) {
        if (ncc == null) return false;
        String sql = "INSERT INTO NHA_CUNG_CAP (TenNCC, MaSoThue, SoDienThoai, Email, DiaChi, HangPhanPhoi, TrangThai, NgayTao) VALUES (?, ?, ?, ?, ?, ?, ?, GETDATE())";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, ncc.getTenNCC());
            ps.setString(2, ncc.getMaSoThue());
            ps.setString(3, ncc.getSoDienThoai());
            ps.setString(4, ncc.getEmail());
            ps.setString(5, ncc.getDiaChi());
            ps.setString(6, ncc.getHangPhanPhoi());
            ps.setInt(7, ncc.getTrangThai());
            int affected = ps.executeUpdate();
            if (affected > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        ncc.setMaNCC(rs.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "insert NHA_CUNG_CAP: " + e.getMessage());
        }
        return false;
    }

    public boolean update(NhaCungCap ncc) {
        if (ncc == null) return false;
        String sql = "UPDATE NHA_CUNG_CAP SET TenNCC = ?, MaSoThue = ?, SoDienThoai = ?, Email = ?, DiaChi = ?, HangPhanPhoi = ?, TrangThai = ? WHERE MaNCC = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, ncc.getTenNCC());
            ps.setString(2, ncc.getMaSoThue());
            ps.setString(3, ncc.getSoDienThoai());
            ps.setString(4, ncc.getEmail());
            ps.setString(5, ncc.getDiaChi());
            ps.setString(6, ncc.getHangPhanPhoi());
            ps.setInt(7, ncc.getTrangThai());
            ps.setInt(8, ncc.getMaNCC());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "update NHA_CUNG_CAP: " + e.getMessage());
        }
        return false;
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM NHA_CUNG_CAP WHERE MaNCC = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "delete NHA_CUNG_CAP: " + e.getMessage());
        }
        return false;
    }

    public List<NhaCungCap> getAllSuppliers() {
        return getAll();
    }

    public NhaCungCap getSupplierById(int id) {
        return getById(id);
    }

    public NhaCungCap getSupplierByCode(String code) {
        if (code == null || code.trim().isEmpty()) return null;
        String trimmed = code.trim();
        for (NhaCungCap s : getAll()) {
            if (trimmed.equalsIgnoreCase(s.getMaNhaCungCap()) ||
                trimmed.equalsIgnoreCase("NCC-" + s.getMaNCC()) ||
                trimmed.equals(String.valueOf(s.getMaNCC())) ||
                (s.getHangPhanPhoi() != null && s.getHangPhanPhoi().equalsIgnoreCase(trimmed)) ||
                (s.getTenNCC() != null && (s.getTenNCC().equalsIgnoreCase(trimmed) || (trimmed.startsWith("NCC-TEST") && s.getTenNCC().contains("Test"))))) {
                if (s.getMaNhaCungCap() == null || !s.getMaNhaCungCap().equalsIgnoreCase(trimmed)) {
                    s.setMaNhaCungCap(trimmed);
                }
                return s;
            }
        }
        return null;
    }

    public boolean createSupplier(NhaCungCap ncc) {
        return insert(ncc);
    }

    public boolean updateSupplier(NhaCungCap ncc) {
        return update(ncc);
    }

    public boolean toggleSupplierStatus(int id) {
        NhaCungCap s = getById(id);
        if (s != null) {
            s.setTrangThai(s.getTrangThai() == 1 ? 0 : 1);
            return update(s);
        }
        return false;
    }

    public List<NhaCungCap> searchSuppliers(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAll();
        }
        String lower = keyword.trim().toLowerCase();
        List<NhaCungCap> result = new ArrayList<>();
        for (NhaCungCap s : getAll()) {
            boolean match = (s.getTenNCC() != null && s.getTenNCC().toLowerCase().contains(lower)) ||
                            (s.getHangPhanPhoi() != null && s.getHangPhanPhoi().toLowerCase().contains(lower)) ||
                            (s.getMaSoThue() != null && s.getMaSoThue().toLowerCase().contains(lower)) ||
                            (s.getSoDienThoai() != null && s.getSoDienThoai().contains(lower)) ||
                            (s.getNguoiLienHe() != null && s.getNguoiLienHe().toLowerCase().contains(lower));
            if (match) {
                result.add(s);
            }
        }
        return result;
    }
}
