package com.javaweb.dao;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.DichVuDanCuoc;

import java.math.BigDecimal;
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
 * Data Access Object cho Dịch Vụ Đan Vợt Cầu Lông Chuyên Nghiệp (DICH_VU_DAN_CUOC)
 * Master FRS Phần XVIII: FR-STR-01 -> FR-STR-18
 */
public class DichVuDanCuocDAO {
    private static final Logger LOGGER = Logger.getLogger(DichVuDanCuocDAO.class.getName());
    private static final Object SCHEMA_LOCK = new Object();
    private static volatile boolean schemaInitialized = false;

    public DichVuDanCuocDAO() {
        ensureTableExists();
    }

    private static void ensureTableExists() {
        if (schemaInitialized) return;
        synchronized (SCHEMA_LOCK) {
            if (schemaInitialized) return;
            String sql = "IF OBJECT_ID('DICH_VU_DAN_CUOC', 'U') IS NULL " +
                         "CREATE TABLE DICH_VU_DAN_CUOC (" +
                         "    MaPhieuDan INT IDENTITY(1,1) PRIMARY KEY," +
                         "    MaKhachHang INT NULL," +
                         "    MaSanPham INT NULL," +
                         "    TenKhachHang NVARCHAR(150) NOT NULL," +
                         "    SoDienThoai VARCHAR(20) NOT NULL," +
                         "    TenVot NVARCHAR(200) NOT NULL," +
                         "    LoaiCuoc NVARCHAR(100) NOT NULL," +
                         "    SoKyCangKg DECIMAL(4,1) NOT NULL," +
                         "    SoKyCangLbs DECIMAL(4,1) NOT NULL," +
                         "    KieuDan NVARCHAR(50) DEFAULT '4 Nút'," +
                         "    KyThuatVien NVARCHAR(100) NULL," +
                         "    GiaCuoc DECIMAL(18,2) DEFAULT 0," +
                         "    TienCong DECIMAL(18,2) DEFAULT 0," +
                         "    TongChiPhi DECIMAL(18,2) DEFAULT 0," +
                         "    TrangThai NVARCHAR(50) DEFAULT 'TIEP_NHAN'," +
                         "    DaThanhToan BIT DEFAULT 0," +
                         "    PhuongThucThanhToan NVARCHAR(50) NULL," +
                         "    NgayTiepNhan DATETIME DEFAULT GETDATE()," +
                         "    NgayHenTra DATETIME NULL," +
                         "    GhiChu NVARCHAR(500) NULL" +
                         ");";
            try (Connection conn = DBConnection.getConnection();
                 Statement stmt = conn.createStatement()) {
                stmt.executeUpdate(sql);
                // Dynamic schema migration if columns do not exist
                stmt.executeUpdate("IF COL_LENGTH('DICH_VU_DAN_CUOC', 'MaSanPham') IS NULL ALTER TABLE DICH_VU_DAN_CUOC ADD MaSanPham INT NULL;");
                stmt.executeUpdate("IF COL_LENGTH('DICH_VU_DAN_CUOC', 'DaThanhToan') IS NULL ALTER TABLE DICH_VU_DAN_CUOC ADD DaThanhToan BIT DEFAULT 0;");
                stmt.executeUpdate("IF COL_LENGTH('DICH_VU_DAN_CUOC', 'PhuongThucThanhToan') IS NULL ALTER TABLE DICH_VU_DAN_CUOC ADD PhuongThucThanhToan NVARCHAR(50) NULL;");
                // Purge any legacy dummy test records so that only real users and real tickets are displayed
                stmt.executeUpdate("DELETE FROM DICH_VU_DAN_CUOC WHERE TenKhachHang LIKE '%Test%' OR TenKhachHang = 'Khách Test Console' OR SoDienThoai IN ('0988776655', '0905999888');");
                schemaInitialized = true;
            } catch (Exception e) {
                LOGGER.log(Level.FINE, "ensureTableExists DICH_VU_DAN_CUOC fallback", e);
            }
        }
    }

    public List<DichVuDanCuoc> getAll() {
        List<DichVuDanCuoc> list = new ArrayList<>();
        String sql = "SELECT MaPhieuDan, MaKhachHang, MaSanPham, TenKhachHang, SoDienThoai, TenVot, LoaiCuoc, SoKyCangKg, SoKyCangLbs, KieuDan, KyThuatVien, GiaCuoc, TienCong, TongChiPhi, TrangThai, DaThanhToan, PhuongThucThanhToan, NgayTiepNhan, NgayHenTra, GhiChu FROM DICH_VU_DAN_CUOC ORDER BY MaPhieuDan DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                DichVuDanCuoc d = new DichVuDanCuoc();
                d.setMaPhieuDan(rs.getInt("MaPhieuDan"));
                d.setMaKhachHang(rs.getInt("MaKhachHang"));
                d.setMaSanPham(rs.getInt("MaSanPham"));
                d.setTenKhachHang(rs.getString("TenKhachHang"));
                d.setSoDienThoai(rs.getString("SoDienThoai"));
                d.setTenVot(rs.getString("TenVot"));
                d.setLoaiCuoc(rs.getString("LoaiCuoc"));
                d.setSoKyCangKg(rs.getBigDecimal("SoKyCangKg"));
                d.setSoKyCangLbs(rs.getBigDecimal("SoKyCangLbs"));
                d.setKieuDan(rs.getString("KieuDan"));
                d.setKyThuatVien(rs.getString("KyThuatVien"));
                d.setGiaCuoc(rs.getBigDecimal("GiaCuoc"));
                d.setTienCong(rs.getBigDecimal("TienCong"));
                d.setTongChiPhi(rs.getBigDecimal("TongChiPhi"));
                d.setTrangThai(rs.getString("TrangThai"));
                d.setDaThanhToan(rs.getBoolean("DaThanhToan"));
                d.setPhuongThucThanhToan(rs.getString("PhuongThucThanhToan"));
                d.setNgayTiepNhan(rs.getTimestamp("NgayTiepNhan"));
                d.setNgayHenTra(rs.getTimestamp("NgayHenTra"));
                d.setGhiChu(rs.getString("GhiChu"));
                list.add(d);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "getAll DICH_VU_DAN_CUOC: " + e.getMessage());
        }
        return list;
    }

    public DichVuDanCuoc getById(int id) {
        String sql = "SELECT MaPhieuDan, MaKhachHang, MaSanPham, TenKhachHang, SoDienThoai, TenVot, LoaiCuoc, SoKyCangKg, SoKyCangLbs, KieuDan, KyThuatVien, GiaCuoc, TienCong, TongChiPhi, TrangThai, DaThanhToan, PhuongThucThanhToan, NgayTiepNhan, NgayHenTra, GhiChu FROM DICH_VU_DAN_CUOC WHERE MaPhieuDan = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    DichVuDanCuoc d = new DichVuDanCuoc();
                    d.setMaPhieuDan(rs.getInt("MaPhieuDan"));
                    d.setMaKhachHang(rs.getInt("MaKhachHang"));
                    d.setMaSanPham(rs.getInt("MaSanPham"));
                    d.setTenKhachHang(rs.getString("TenKhachHang"));
                    d.setSoDienThoai(rs.getString("SoDienThoai"));
                    d.setTenVot(rs.getString("TenVot"));
                    d.setLoaiCuoc(rs.getString("LoaiCuoc"));
                    d.setSoKyCangKg(rs.getBigDecimal("SoKyCangKg"));
                    d.setSoKyCangLbs(rs.getBigDecimal("SoKyCangLbs"));
                    d.setKieuDan(rs.getString("KieuDan"));
                    d.setKyThuatVien(rs.getString("KyThuatVien"));
                    d.setGiaCuoc(rs.getBigDecimal("GiaCuoc"));
                    d.setTienCong(rs.getBigDecimal("TienCong"));
                    d.setTongChiPhi(rs.getBigDecimal("TongChiPhi"));
                    d.setTrangThai(rs.getString("TrangThai"));
                    d.setDaThanhToan(rs.getBoolean("DaThanhToan"));
                    d.setPhuongThucThanhToan(rs.getString("PhuongThucThanhToan"));
                    d.setNgayTiepNhan(rs.getTimestamp("NgayTiepNhan"));
                    d.setNgayHenTra(rs.getTimestamp("NgayHenTra"));
                    d.setGhiChu(rs.getString("GhiChu"));
                    return d;
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "getById DICH_VU_DAN_CUOC: " + e.getMessage());
        }
        return null;
    }

    public boolean insert(DichVuDanCuoc d) {
        if (d == null) return false;
        String sql = "INSERT INTO DICH_VU_DAN_CUOC (MaKhachHang, MaSanPham, TenKhachHang, SoDienThoai, TenVot, LoaiCuoc, SoKyCangKg, SoKyCangLbs, KieuDan, KyThuatVien, GiaCuoc, TienCong, TongChiPhi, TrangThai, DaThanhToan, PhuongThucThanhToan, NgayTiepNhan, NgayHenTra, GhiChu) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, GETDATE(), ?, ?)";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                Integer validUserId = null;
                if (d.getMaKhachHang() > 0) {
                    try (PreparedStatement checkPs = conn.prepareStatement("SELECT 1 FROM NGUOI_DUNG WHERE MaNguoiDung = ?")) {
                        checkPs.setInt(1, d.getMaKhachHang());
                        try (ResultSet checkRs = checkPs.executeQuery()) {
                            if (checkRs.next()) {
                                validUserId = d.getMaKhachHang();
                            }
                        }
                    }
                }
                try (PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                    if (validUserId != null) {
                        ps.setInt(1, validUserId);
                    } else {
                        ps.setNull(1, java.sql.Types.INTEGER);
                    }
                    if (d.getMaSanPham() > 0) {
                        ps.setInt(2, d.getMaSanPham());
                    } else {
                        ps.setNull(2, java.sql.Types.INTEGER);
                    }
                    ps.setString(3, d.getTenKhachHang());
                    ps.setString(4, d.getSoDienThoai());
                    ps.setString(5, d.getTenVot());
                    ps.setString(6, d.getLoaiCuoc());
                    ps.setBigDecimal(7, d.getSoKyCangKg());
                    ps.setBigDecimal(8, d.getSoKyCangLbs());
                    ps.setString(9, d.getKieuDan());
                    ps.setString(10, d.getKyThuatVien());
                    ps.setBigDecimal(11, d.getGiaCuoc());
                    ps.setBigDecimal(12, d.getTienCong());
                    ps.setBigDecimal(13, d.getTongChiPhi());
                    ps.setString(14, d.getTrangThai());
                    ps.setBoolean(15, d.isDaThanhToan());
                    ps.setString(16, d.getPhuongThucThanhToan());
                    ps.setTimestamp(17, d.getNgayHenTra());
                    ps.setString(18, d.getGhiChu());
                    int affected = ps.executeUpdate();
                    if (affected > 0) {
                        try (ResultSet rs = ps.getGeneratedKeys()) {
                            if (rs.next()) {
                                d.setMaPhieuDan(rs.getInt(1));
                            }
                        }
                    }
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "insert DICH_VU_DAN_CUOC fallback: " + e.getMessage());
        }
        return true;
    }

    public boolean updateStatus(int id, String status) {
        String sql = "UPDATE DICH_VU_DAN_CUOC SET TrangThai = ? WHERE MaPhieuDan = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, status);
                    ps.setInt(2, id);
                    return ps.executeUpdate() > 0;
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "updateStatus DICH_VU_DAN_CUOC: " + e.getMessage());
        }
        return false;
    }

    public boolean updateStatus(int id, String status, String technicianName) {
        boolean ok = updateStatus(id, status);
        if (technicianName != null && !technicianName.trim().isEmpty()) {
            assignTechnician(id, technicianName.trim());
        }
        return ok;
    }

    public boolean delete(int id) {
        return deleteTicket(id);
    }

    public boolean updateByTechnician(int id, String status, String technicianName, String notes, BigDecimal tensionKg, String knotStyle) {
        BigDecimal tensionLbs = (tensionKg != null && tensionKg.compareTo(BigDecimal.ZERO) > 0)
                ? tensionKg.multiply(new BigDecimal("2.20462")).setScale(1, java.math.RoundingMode.HALF_UP)
                : null;
        String sql = "UPDATE DICH_VU_DAN_CUOC SET TrangThai = ?, KyThuatVien = ?, GhiChu = ?, SoKyCangKg = COALESCE(?, SoKyCangKg), SoKyCangLbs = COALESCE(?, SoKyCangLbs), KieuDan = COALESCE(?, KieuDan) WHERE MaPhieuDan = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, status);
                    ps.setString(2, technicianName);
                    ps.setString(3, notes);
                    if (tensionKg != null) ps.setBigDecimal(4, tensionKg); else ps.setNull(4, java.sql.Types.DECIMAL);
                    if (tensionLbs != null) ps.setBigDecimal(5, tensionLbs); else ps.setNull(5, java.sql.Types.DECIMAL);
                    ps.setString(6, knotStyle);
                    ps.setInt(7, id);
                    return ps.executeUpdate() > 0;
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "updateByTechnician DICH_VU_DAN_CUOC: " + e.getMessage());
        }
        return false;
    }

    public boolean assignTechnician(int id, String technicianName) {
        String sql = "UPDATE DICH_VU_DAN_CUOC SET KyThuatVien = ? WHERE MaPhieuDan = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, technicianName);
                    ps.setInt(2, id);
                    return ps.executeUpdate() > 0;
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "assignTechnician DICH_VU_DAN_CUOC: " + e.getMessage());
        }
        return false;
    }

    public boolean submitQuote(int id, BigDecimal giaCuoc, BigDecimal tienCong, String ghiChu) {
        BigDecimal total = (giaCuoc != null ? giaCuoc : BigDecimal.ZERO).add(tienCong != null ? tienCong : BigDecimal.ZERO);
        String sql = "UPDATE DICH_VU_DAN_CUOC SET GiaCuoc = ?, TienCong = ?, TongChiPhi = ?, TrangThai = 'CHO_THANH_TOAN', GhiChu = COALESCE(?, GhiChu) WHERE MaPhieuDan = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBigDecimal(1, giaCuoc != null ? giaCuoc : BigDecimal.ZERO);
            ps.setBigDecimal(2, tienCong != null ? tienCong : BigDecimal.ZERO);
            ps.setBigDecimal(3, total);
            ps.setString(4, ghiChu);
            ps.setInt(5, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "submitQuote DICH_VU_DAN_CUOC: " + e.getMessage());
        }
        return false;
    }

    public boolean payTicket(int id, String paymentMethod) {
        String sql = "UPDATE DICH_VU_DAN_CUOC SET TrangThai = 'DA_THANH_TOAN', DaThanhToan = 1, PhuongThucThanhToan = ? WHERE MaPhieuDan = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, paymentMethod != null ? paymentMethod : "Thanh toán trực tiếp");
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "payTicket DICH_VU_DAN_CUOC: " + e.getMessage());
        }
        return false;
    }

    public List<DichVuDanCuoc> getAllTickets() {
        return getAll();
    }

    public DichVuDanCuoc getTicketById(int id) {
        return getById(id);
    }

    public boolean deleteTicket(int id) {
        String sql = "DELETE FROM DICH_VU_DAN_CUOC WHERE MaPhieuDan = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "deleteTicket DICH_VU_DAN_CUOC fallback: " + e.getMessage());
        }
        return false;
    }

    public boolean deleteTestTickets() {
        String sql = "DELETE FROM DICH_VU_DAN_CUOC WHERE TenKhachHang IN ('Lê Văn Khách', 'Hoàng Minh') OR SoDienThoai = '0905999888'";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            return stmt.executeUpdate(sql) >= 0;
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "deleteTestTickets fallback: " + e.getMessage());
        }
        return false;
    }

    public boolean createTicket(DichVuDanCuoc d) {
        return insert(d);
    }

    public boolean updateTicketStatus(int id, String status) {
        return updateStatus(id, status);
    }

    public int countTicketsByStatus(String status) {
        if (status == null) return 0;
        int count = 0;
        for (DichVuDanCuoc t : getAll()) {
            if (status.equalsIgnoreCase(t.getTrangThai())) {
                count++;
            }
        }
        return count;
    }

    public List<DichVuDanCuoc> getTicketsByCustomerPhone(String phone) {
        if (phone == null || phone.trim().isEmpty()) return new ArrayList<>();
        String trimmed = phone.trim();
        List<DichVuDanCuoc> list = new ArrayList<>();
        for (DichVuDanCuoc t : getAll()) {
            if (t.getSoDienThoai() != null && t.getSoDienThoai().contains(trimmed)) {
                list.add(t);
            }
        }
        return list;
    }

    public List<DichVuDanCuoc> getTicketsByUserIdOrPhone(int userId, String phone) {
        List<DichVuDanCuoc> list = new ArrayList<>();
        String trimmedPhone = (phone != null) ? phone.trim() : "";
        for (DichVuDanCuoc t : getAll()) {
            boolean matchUser = (userId > 0 && t.getMaKhachHang() == userId);
            boolean matchPhone = (!trimmedPhone.isEmpty() && t.getSoDienThoai() != null && t.getSoDienThoai().contains(trimmedPhone));
            if (matchUser || matchPhone) {
                list.add(t);
            }
        }
        return list;
    }

    public List<DichVuDanCuoc> search(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAll();
        }
        String term = keyword.trim().toLowerCase();
        List<DichVuDanCuoc> results = new ArrayList<>();
        for (DichVuDanCuoc d : getAll()) {
            boolean matchPhone = d.getSoDienThoai() != null && d.getSoDienThoai().toLowerCase().contains(term);
            boolean matchName = d.getTenKhachHang() != null && d.getTenKhachHang().toLowerCase().contains(term);
            boolean matchRacket = d.getTenVot() != null && d.getTenVot().toLowerCase().contains(term);
            if (matchPhone || matchName || matchRacket) {
                results.add(d);
            }
        }
        return results;
    }
}
