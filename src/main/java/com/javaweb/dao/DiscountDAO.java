package com.javaweb.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.MaGiamGia;

public class DiscountDAO {
    private static final Logger LOGGER = Logger.getLogger(DiscountDAO.class.getName());

    static {
        ensureSchema();
    }

    /**
     * Tự động kiểm tra và thêm 2 cột IsFlashSale và NgayBatDau nếu chưa có trong DB
     */
    public static void ensureSchema() {
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement()) {
            st.executeUpdate("IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('MA_GIAM_GIA') AND name = 'IsFlashSale') " +
                             "ALTER TABLE MA_GIAM_GIA ADD IsFlashSale BIT DEFAULT 0");
            st.executeUpdate("IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('MA_GIAM_GIA') AND name = 'NgayBatDau') " +
                             "ALTER TABLE MA_GIAM_GIA ADD NgayBatDau DATETIME NULL");
            st.executeUpdate("IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('MA_GIAM_GIA') AND name = 'DonToiThieu') " +
                             "ALTER TABLE MA_GIAM_GIA ADD DonToiThieu DECIMAL(18,2) DEFAULT 0");
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "Schema check MA_GIAM_GIA completed or skipped: " + e.getMessage());
        }
    }

    private MaGiamGia mapResultSet(ResultSet rs) throws Exception {
        MaGiamGia mg = new MaGiamGia();
        mg.setMaGiamGia(rs.getInt("MaGiamGia"));
        mg.setMaCode(rs.getString("MaCode"));
        mg.setGiaTriGiam(rs.getBigDecimal("GiaTriGiam"));
        mg.setNgayHetHan(rs.getTimestamp("NgayHetHan"));
        mg.setSoLuongDung(rs.getInt("SoLuongDung"));
        mg.setLoaiGiamGia(rs.getInt("LoaiGiamGia"));

        try {
            mg.setFlashSale(rs.getBoolean("IsFlashSale"));
        } catch (Exception ignored) {
            mg.setFlashSale(false);
        }

        try {
            mg.setNgayBatDau(rs.getTimestamp("NgayBatDau"));
        } catch (Exception ignored) {
            mg.setNgayBatDau(null);
        }

        try {
            mg.setDonToiThieu(rs.getBigDecimal("DonToiThieu"));
        } catch (Exception ignored) {
            mg.setDonToiThieu(java.math.BigDecimal.ZERO);
        }
        return mg;
    }

    public MaGiamGia getDiscountByCode(String code) {
        String query = "SELECT MaGiamGia, MaCode, GiaTriGiam, NgayHetHan, SoLuongDung, LoaiGiamGia, " +
                       "ISNULL(IsFlashSale, 0) AS IsFlashSale, NgayBatDau " +
                       "FROM MA_GIAM_GIA WHERE MaCode = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, code != null ? code.trim() : "");
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSet(rs);
            }
        } catch (Exception e) {
            // Fallback nếu câu query trên bị lỗi cột
            return getDiscountByCodeLegacy(code);
        }
        return null;
    }

    public MaGiamGia getDiscountById(int id) {
        String query = "SELECT MaGiamGia, MaCode, GiaTriGiam, NgayHetHan, SoLuongDung, LoaiGiamGia, " +
                       "ISNULL(IsFlashSale, 0) AS IsFlashSale, NgayBatDau " +
                       "FROM MA_GIAM_GIA WHERE MaGiamGia = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSet(rs);
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Error getting discount by ID: " + e.getMessage());
        }
        return null;
    }

    private MaGiamGia getDiscountByCodeLegacy(String code) {
        String query = "SELECT MaGiamGia, MaCode, GiaTriGiam, NgayHetHan, SoLuongDung, LoaiGiamGia " +
                       "FROM MA_GIAM_GIA WHERE MaCode = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, code != null ? code.trim() : "");
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                MaGiamGia mg = new MaGiamGia();
                mg.setMaGiamGia(rs.getInt("MaGiamGia"));
                mg.setMaCode(rs.getString("MaCode"));
                mg.setGiaTriGiam(rs.getBigDecimal("GiaTriGiam"));
                mg.setNgayHetHan(rs.getTimestamp("NgayHetHan"));
                mg.setSoLuongDung(rs.getInt("SoLuongDung"));
                mg.setLoaiGiamGia(rs.getInt("LoaiGiamGia"));
                return mg;
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return null;
    }

    public List<MaGiamGia> getAllDiscounts() {
        List<MaGiamGia> list = new ArrayList<>();
        String query = "SELECT MaGiamGia, MaCode, GiaTriGiam, NgayHetHan, SoLuongDung, LoaiGiamGia, " +
                       "ISNULL(IsFlashSale, 0) AS IsFlashSale, NgayBatDau " +
                       "FROM MA_GIAM_GIA ORDER BY MaGiamGia ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapResultSet(rs));
            }
        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Falling back to legacy getAllDiscounts: " + e.getMessage());
            return getAllDiscountsLegacy();
        }
        return list;
    }

    private List<MaGiamGia> getAllDiscountsLegacy() {
        List<MaGiamGia> list = new ArrayList<>();
        String query = "SELECT MaGiamGia, MaCode, GiaTriGiam, NgayHetHan, SoLuongDung, LoaiGiamGia " +
                       "FROM MA_GIAM_GIA ORDER BY MaGiamGia ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                MaGiamGia mg = new MaGiamGia();
                mg.setMaGiamGia(rs.getInt("MaGiamGia"));
                mg.setMaCode(rs.getString("MaCode"));
                mg.setGiaTriGiam(rs.getBigDecimal("GiaTriGiam"));
                mg.setNgayHetHan(rs.getTimestamp("NgayHetHan"));
                mg.setSoLuongDung(rs.getInt("SoLuongDung"));
                mg.setLoaiGiamGia(rs.getInt("LoaiGiamGia"));
                list.add(mg);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /**
     * Lấy chương trình Flash Sale hợp lệ (đang diễn ra hoặc sắp bắt đầu gần nhất)
     * để hiển thị trên Trang chủ. Nếu không có thì trả về null.
     */
    public MaGiamGia getActiveFlashSale() {
        String query = "SELECT TOP 1 MaGiamGia, MaCode, GiaTriGiam, NgayHetHan, SoLuongDung, LoaiGiamGia, " +
                       "ISNULL(IsFlashSale, 0) AS IsFlashSale, NgayBatDau " +
                       "FROM MA_GIAM_GIA " +
                       "WHERE IsFlashSale = 1 AND NgayHetHan > GETDATE() AND SoLuongDung > 0 " +
                       "ORDER BY CASE WHEN NgayBatDau <= GETDATE() THEN 0 ELSE 1 END ASC, NgayBatDau ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return mapResultSet(rs);
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "No active Flash Sale or columns not yet ready: " + e.getMessage());
        }
        return null;
    }

    public boolean insertDiscount(MaGiamGia mg) {
        String query = "INSERT INTO MA_GIAM_GIA (MaCode, GiaTriGiam, NgayHetHan, SoLuongDung, LoaiGiamGia, IsFlashSale, NgayBatDau) " +
                       "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, mg.getMaCode());
            ps.setBigDecimal(2, mg.getGiaTriGiam());
            ps.setTimestamp(3, mg.getNgayHetHan());
            ps.setInt(4, mg.getSoLuongDung());
            ps.setInt(5, mg.getLoaiGiamGia());
            ps.setBoolean(6, mg.isFlashSale());
            ps.setTimestamp(7, mg.getNgayBatDau());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Retrying insert with legacy columns: " + e.getMessage());
            return insertDiscountLegacy(mg);
        }
    }

    private boolean insertDiscountLegacy(MaGiamGia mg) {
        String query = "INSERT INTO MA_GIAM_GIA (MaCode, GiaTriGiam, NgayHetHan, SoLuongDung, LoaiGiamGia) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, mg.getMaCode());
            ps.setBigDecimal(2, mg.getGiaTriGiam());
            ps.setTimestamp(3, mg.getNgayHetHan());
            ps.setInt(4, mg.getSoLuongDung());
            ps.setInt(5, mg.getLoaiGiamGia());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    public boolean updateDiscount(MaGiamGia mg) {
        String query = "UPDATE MA_GIAM_GIA SET MaCode=?, GiaTriGiam=?, NgayHetHan=?, SoLuongDung=?, LoaiGiamGia=?, IsFlashSale=?, NgayBatDau=? " +
                       "WHERE MaGiamGia=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, mg.getMaCode());
            ps.setBigDecimal(2, mg.getGiaTriGiam());
            ps.setTimestamp(3, mg.getNgayHetHan());
            ps.setInt(4, mg.getSoLuongDung());
            ps.setInt(5, mg.getLoaiGiamGia());
            ps.setBoolean(6, mg.isFlashSale());
            ps.setTimestamp(7, mg.getNgayBatDau());
            ps.setInt(8, mg.getMaGiamGia());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Retrying update with legacy columns: " + e.getMessage());
            return updateDiscountLegacy(mg);
        }
    }

    private boolean updateDiscountLegacy(MaGiamGia mg) {
        String query = "UPDATE MA_GIAM_GIA SET MaCode=?, GiaTriGiam=?, NgayHetHan=?, SoLuongDung=?, LoaiGiamGia=? WHERE MaGiamGia=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, mg.getMaCode());
            ps.setBigDecimal(2, mg.getGiaTriGiam());
            ps.setTimestamp(3, mg.getNgayHetHan());
            ps.setInt(4, mg.getSoLuongDung());
            ps.setInt(5, mg.getLoaiGiamGia());
            ps.setInt(6, mg.getMaGiamGia());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    public boolean deleteDiscount(int maGiamGia) {
        String query = "DELETE FROM MA_GIAM_GIA WHERE MaGiamGia=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, maGiamGia);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }
}
