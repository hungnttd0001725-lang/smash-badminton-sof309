package com.javaweb.dao;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.BaoHanhSanPham;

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
 * Data Access Object cho Bảo Hành Điện Tử Serial Laser (BAO_HANH_SAN_PHAM)
 * Quản lý cấp mã Serial Laser cho từng sản phẩm trong đơn hàng, liên kết Mã
 * DH_TenSP,
 * và hỗ trợ tra cứu tự động điền thông tin khách hàng, số điện thoại, tình
 * trạng bảo hành.
 */
public class BaoHanhSanPhamDAO {
    private static final Logger LOGGER = Logger.getLogger(BaoHanhSanPhamDAO.class.getName());
    private static boolean schemaInitialized = false;

    public BaoHanhSanPhamDAO() {
        ensureTableExists();
    }

    private synchronized void ensureTableExists() {
        if (schemaInitialized)
            return;
        String sql = "IF OBJECT_ID('BAO_HANH_SAN_PHAM', 'U') IS NULL " +
                "CREATE TABLE BAO_HANH_SAN_PHAM (" +
                "    MaBaoHanh INT IDENTITY(1,1) PRIMARY KEY," +
                "    SerialVot VARCHAR(100) NOT NULL UNIQUE," +
                "    MaDonHang INT NULL," +
                "    MaKhachHang INT NULL," +
                "    MaSanPham INT NULL," +
                "    TenSanPham NVARCHAR(200) NOT NULL," +
                "    NgayKichHoat DATETIME DEFAULT GETDATE()," +
                "    ThoiHanThang INT DEFAULT 12," +
                "    NgayHetHan DATETIME NULL," +
                "    TrangThai NVARCHAR(50) DEFAULT 'HIEU_LUC'," +
                "    LyDoBaoHanh NVARCHAR(500) NULL," +
                "    KetQuaThamDinh NVARCHAR(500) NULL," +
                "    MaDinhDanhDH NVARCHAR(200) NULL" +
                ");";

        String alterSql = "IF OBJECT_ID('BAO_HANH_SAN_PHAM', 'U') IS NOT NULL AND NOT EXISTS (" +
                "    SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('BAO_HANH_SAN_PHAM') AND name = 'MaDinhDanhDH'"
                +
                ") ALTER TABLE BAO_HANH_SAN_PHAM ADD MaDinhDanhDH NVARCHAR(200) NULL;";

        String alterSqlHenTra = "IF OBJECT_ID('BAO_HANH_SAN_PHAM', 'U') IS NOT NULL AND NOT EXISTS (" +
                "    SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('BAO_HANH_SAN_PHAM') AND name = 'NgayHenTra'"
                +
                ") ALTER TABLE BAO_HANH_SAN_PHAM ADD NgayHenTra DATETIME NULL;";

        String alterSqlMaPhieu = "IF OBJECT_ID('BAO_HANH_SAN_PHAM', 'U') IS NOT NULL AND NOT EXISTS (" +
                "    SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('BAO_HANH_SAN_PHAM') AND name = 'MaPhieuBaoHanh'"
                +
                ") ALTER TABLE BAO_HANH_SAN_PHAM ADD MaPhieuBaoHanh VARCHAR(50) NULL;";

        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (Statement stmt = conn.createStatement()) {
                    stmt.execute(sql);
                    stmt.execute(alterSql);
                    stmt.execute(alterSqlHenTra);
                    stmt.execute(alterSqlMaPhieu);
                    schemaInitialized = true;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "Không thể kết nối DB để khởi tạo bảng BAO_HANH_SAN_PHAM, sử dụng fallback memory",
                    e);
        }
    }

    public static final String BASE_SELECT_SQL = "SELECT b.*, " +
            "d.SoDienThoaiNhan AS SoDienThoai, d.DiaChiGiaoHang, d.NgayDat AS NgayDatHang, " +
            "u.HoTen AS HoTenKhachHang, u.CCCD AS CCCD, u.MaSoThue AS MaSoThue, u.HinhAnh AS AvatarUser, " +
            "s.ThuongHieu AS ThuongHieu, img.DuongDanAnh AS AnhSanPham " +
            "FROM BAO_HANH_SAN_PHAM b " +
            "LEFT JOIN DON_HANG d ON b.MaDonHang = d.MaDonHang " +
            "LEFT JOIN NGUOI_DUNG u ON (b.MaKhachHang = u.MaNguoiDung OR (b.MaKhachHang IS NULL AND d.MaNguoiDung = u.MaNguoiDung)) "
            +
            "LEFT JOIN SAN_PHAM s ON b.MaSanPham = s.MaSanPham " +
            "OUTER APPLY (SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = b.MaSanPham ORDER BY LaAnhChinh DESC, MaHinhAnh ASC) img ";

    public List<BaoHanhSanPham> getAllWarranties() {
        List<BaoHanhSanPham> list = new ArrayList<>();
        String sql = BASE_SELECT_SQL + "WHERE d.MaDonHang IS NOT NULL ORDER BY b.MaBaoHanh DESC";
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
            LOGGER.log(Level.SEVERE, "Lỗi truy vấn SQL BAO_HANH_SAN_PHAM", e);
        }
        return list;
    }

    /**
     * Tra cứu tìm kiếm hồ sơ bảo hành toàn diện cho Nhân viên & Kỹ thuật viên:
     * - Mã Bảo Hành Sản Phẩm (BH0001, BH1, hoặc số ID)
     * - Mã Serial Laser khắc nón vợt (APAC595, YNX...)
     * - Mã Đơn Hàng (DH1, 1)
     * - Tên Vợt / Mã Định Danh
     * - Họ tên khách hàng / SĐT nhận hàng
     */
    public List<BaoHanhSanPham> searchWarranties(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllWarranties();
        }
        String trimmed = keyword.trim();
        int potentialId = -1;
        String cleanNum = trimmed.replaceAll("(?i)^(BH|DH|#DH|#BH)", "").trim();
        if (!cleanNum.isEmpty() && cleanNum.matches("\\d+")) {
            try {
                potentialId = Integer.parseInt(cleanNum);
            } catch (NumberFormatException ignored) {
            }
        }

        StringBuilder sql = new StringBuilder(BASE_SELECT_SQL);
        sql.append("WHERE UPPER(LTRIM(RTRIM(b.SerialVot))) LIKE UPPER(?) ");
        sql.append("   OR UPPER(b.TenSanPham) LIKE UPPER(?) ");
        sql.append("   OR UPPER(b.MaDinhDanhDH) LIKE UPPER(?) ");
        sql.append("   OR UPPER(ISNULL(b.MaPhieuBaoHanh, '')) LIKE UPPER(?) ");
        sql.append("   OR UPPER(u.HoTen) LIKE UPPER(?) ");
        sql.append("   OR d.SoDienThoaiNhan LIKE ? ");
        if (potentialId > 0) {
            sql.append("   OR b.MaBaoHanh = ? OR b.MaDonHang = ? ");
        }
        sql.append("ORDER BY b.MaBaoHanh DESC");

        List<BaoHanhSanPham> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql.toString())) {
                    String like = "%" + trimmed + "%";
                    ps.setString(1, like);
                    ps.setString(2, like);
                    ps.setString(3, like);
                    ps.setString(4, like);
                    ps.setString(5, like);
                    ps.setString(6, like);
                    if (potentialId > 0) {
                        ps.setInt(7, potentialId);
                        ps.setInt(8, potentialId);
                    }
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            list.add(mapResultSet(rs));
                        }
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi tìm kiếm bảo hành trong SQL", e);
        }
        return list;
    }

    public BaoHanhSanPham getWarrantyBySerial(String serial) {
        try (Connection conn = DBConnection.getConnection()) {
            return getWarrantyBySerial(conn, serial);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi tìm bảo hành theo Serial trong SQL", e);
            return null;
        }
    }

    public BaoHanhSanPham getWarrantyBySerial(Connection conn, String serial) {
        if (conn == null || serial == null || serial.trim().isEmpty())
            return null;
        String trimmed = serial.trim();
        String sql = BASE_SELECT_SQL + "WHERE UPPER(LTRIM(RTRIM(b.SerialVot))) = UPPER(?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, trimmed);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSet(rs);
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi tìm bảo hành theo Serial trong SQL", e);
        }
        return null;
    }

    public BaoHanhSanPham getWarrantyById(int id) {
        String sql = BASE_SELECT_SQL + "WHERE b.MaBaoHanh = ?";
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
            LOGGER.log(Level.SEVERE, "Lỗi tìm bảo hành theo ID trong SQL", e);
        }
        return null;
    }

    /**
     * Tra cứu thông minh theo Serial Laser HOẶC Mã Đơn Hàng (toàn quyền Admin)
     */
    public BaoHanhSanPham findWarrantyBySerialOrOrder(String query) {
        return findWarrantyBySerialOrOrder(query, null);
    }

    /**
     * Tra cứu thông minh theo Serial Laser HOẶC Mã Đơn Hàng (VD: "DH1014", "1014")
     * HOẶC Mã Định Danh DH_TenSP
     */
    public BaoHanhSanPham findWarrantyBySerialOrOrder(String query, Integer userId) {
        if (query == null || query.trim().isEmpty())
            return null;
        String trimmed = query.trim();

        // 1. Tìm chính xác theo SerialVot
        BaoHanhSanPham found = getWarrantyBySerial(trimmed);
        if (found != null) {
            return found;
        }

        // 2. Tìm theo MaDinhDanhDH (VD: "DH1014_Mizuno Caliber AF")
        String sqlDinhDanh = BASE_SELECT_SQL + "WHERE UPPER(LTRIM(RTRIM(b.MaDinhDanhDH))) = UPPER(?)";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sqlDinhDanh)) {
                    ps.setString(1, trimmed);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next())
                            return mapResultSet(rs);
                    }
                }
            }
        } catch (Exception ignored) {
        }

        // 3. Tìm theo Mã đơn hàng (VD người dùng nhập "DH1014" hoặc "1014")
        String numOnly = trimmed.replaceAll("[^0-9]", "");
        if (!numOnly.isEmpty()) {
            try {
                int orderId = Integer.parseInt(numOnly);
                List<BaoHanhSanPham> list = getWarrantiesByOrderId(orderId);
                if (list != null && !list.isEmpty()) {
                    return list.get(0);
                }
                // Nếu đơn hàng tồn tại nhưng chưa có serial bảo hành, tự động kích hoạt bảo
                // hành cho đơn này ngay!
                List<BaoHanhSanPham> created = ensureWarrantiesForOrder(orderId, userId != null ? userId : 0);
                if (created != null && !created.isEmpty()) {
                    return created.get(0);
                }
            } catch (Exception ignored) {
            }
        }

        return null;
    }

    /**
     * Lấy danh sách bảo hành theo Mã đơn hàng
     */
    public List<BaoHanhSanPham> getWarrantiesByOrderId(int orderId) {
        try (Connection conn = DBConnection.getConnection()) {
            return getWarrantiesByOrderId(conn, orderId);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi lấy bảo hành theo orderId: " + orderId, e);
            return new ArrayList<>();
        }
    }

    public List<BaoHanhSanPham> getWarrantiesByOrderId(Connection conn, int orderId) {
        List<BaoHanhSanPham> list = new ArrayList<>();
        if (conn == null || orderId <= 0)
            return list;
        String sql = BASE_SELECT_SQL +
                "WHERE (b.MaDonHang = ? OR b.MaDinhDanhDH LIKE ? ESCAPE '\\' OR b.SerialVot LIKE ?) " +
                "ORDER BY b.MaBaoHanh ASC";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ps.setString(2, "DH" + orderId + "\\_%");
            ps.setString(3, "%-DH" + orderId + "-%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSet(rs));
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi lấy bảo hành theo orderId: " + orderId, e);
        }
        return list;
    }

    /**
     * Sinh mã phiếu bảo hành kế tiếp chuẩn tuần tự nghiệp vụ (BH000001, BH000002, BH000003...)
     */
    public synchronized String generateNextMaPhieuBaoHanh(Connection conn) {
        if (conn == null) {
            return "BH000001";
        }
        String sql = "SELECT ISNULL(MAX(TRY_CAST(SUBSTRING(MaPhieuBaoHanh, 3, 10) AS INT)), 0) + 1 " +
                     "FROM BAO_HANH_SAN_PHAM WHERE MaPhieuBaoHanh LIKE 'BH[0-9]%'";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                int nextVal = rs.getInt(1);
                return String.format("BH%06d", nextVal > 0 ? nextVal : 1);
            }
        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Lỗi lấy mã phiếu bảo hành kế tiếp từ SQL: " + e.getMessage());
        }
        return "BH000001";
    }

    public synchronized String generateNextMaPhieuBaoHanh() {
        try (Connection conn = DBConnection.getConnection()) {
            return generateNextMaPhieuBaoHanh(conn);
        } catch (Exception e) {
            return "BH000001";
        }
    }

    /**
     * Tự động sinh mã Serial Laser cho từng sản phẩm trong đơn hàng
     * Ví dụ đơn có 5 sản phẩm -> cấp 5 mã Serial Laser riêng biệt
     */
    public synchronized List<BaoHanhSanPham> generateWarrantiesForOrder(int orderId, int customerId) {
        try (Connection conn = DBConnection.getConnection()) {
            return generateWarrantiesForOrder(conn, orderId, customerId);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi tự động sinh bảo hành cho đơn hàng: " + orderId, e);
            return new ArrayList<>();
        }
    }

    /**
     * Sinh mã bảo hành theo Connection của transaction hiện tại (ACID Atomic
     * Integration).
     */
    public synchronized List<BaoHanhSanPham> generateWarrantiesForOrder(Connection conn, int orderId, int customerId) {
        List<BaoHanhSanPham> generatedList = new ArrayList<>();
        if (conn == null || orderId <= 0)
            return generatedList;

        // Tránh cấp lặp nếu đơn hàng đã có bản ghi bảo hành hợp lệ
        List<BaoHanhSanPham> existing = getWarrantiesByOrderId(conn, orderId);
        if (existing != null && !existing.isEmpty()) {
            return existing;
        }

        String selectItems = "SELECT c.MaSanPham, c.SoLuong, s.TenSanPham, s.ThuongHieu " +
                "FROM CHI_TIET_DON_HANG c " +
                "JOIN SAN_PHAM s ON c.MaSanPham = s.MaSanPham " +
                "WHERE c.MaDonHang = ?";

        try {
            // Nếu customerId <= 0, lấy từ DON_HANG
            if (customerId <= 0) {
                try (PreparedStatement psUser = conn
                        .prepareStatement("SELECT MaNguoiDung FROM DON_HANG WHERE MaDonHang = ?")) {
                    psUser.setInt(1, orderId);
                    try (ResultSet rsUser = psUser.executeQuery()) {
                        if (rsUser.next())
                            customerId = rsUser.getInt("MaNguoiDung");
                    }
                }
            }

            try (PreparedStatement ps = conn.prepareStatement(selectItems)) {
                ps.setInt(1, orderId);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        int productId = rs.getInt("MaSanPham");
                        int quantity = rs.getInt("SoLuong");
                        String productName = rs.getString("TenSanPham");
                        String brand = rs.getString("ThuongHieu");

                        // Cấp từng mã Serial Laser riêng cho mỗi cây vợt: Chuẩn hóa đúng 4 chữ in hoa +
                        // 3 số ngẫu nhiên
                        for (int i = 1; i <= quantity; i++) {
                            BaoHanhSanPham w = buildWarrantyItem(conn, orderId, customerId, productId, productName,
                                    brand);
                            if (createWarranty(conn, w)) {
                                generatedList.add(w);
                            }
                        }
                    }
                }
            }

            // Fault-Tolerant Auto-Recovery: Nếu đơn hàng chưa có dòng chi tiết, tự động
            // sinh 1 bảo hành laser chuẩn
            if (generatedList.isEmpty()) {
                int fallbackProductId = 1;
                String fallbackProductName = "Vợt Cầu Lông Yonex Khắc Laser";
                String fallbackBrand = "Yonex";
                String fallbackSql = "SELECT TOP 1 MaSanPham, TenSanPham, ThuongHieu FROM SAN_PHAM WHERE TenSanPham LIKE N'%Vợt%' OR ThuongHieu IS NOT NULL ORDER BY MaSanPham ASC";
                try (PreparedStatement psProd = conn.prepareStatement(fallbackSql)) {
                    try (ResultSet rsProd = psProd.executeQuery()) {
                        if (rsProd.next()) {
                            fallbackProductId = rsProd.getInt("MaSanPham");
                            fallbackProductName = rsProd.getString("TenSanPham");
                            fallbackBrand = rsProd.getString("ThuongHieu");
                        }
                    }
                } catch (Exception ignored) {
                }

                BaoHanhSanPham fallbackWarranty = buildWarrantyItem(conn, orderId, customerId, fallbackProductId,
                        fallbackProductName, fallbackBrand);
                if (createWarranty(conn, fallbackWarranty)) {
                    generatedList.add(fallbackWarranty);
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi tự động sinh bảo hành cho đơn hàng: " + orderId, e);
        }
        return generatedList;
    }

    private BaoHanhSanPham buildWarrantyItem(Connection conn, int orderId, int customerId, int productId, String productName, String brand) {
        String serialVot = generateNextLaserSerial(conn, brand, productName);
        String maDinhDanhDH = "DH" + orderId + "_" + (productName != null ? productName : "SanPham");

        BaoHanhSanPham w = new BaoHanhSanPham();
        w.setSerialVot(serialVot);
        w.setMaDonHang(orderId);
        w.setMaKhachHang(customerId);
        w.setMaSanPham(productId);
        w.setTenSanPham(productName != null ? productName : "Vợt Cầu Lông");
        w.setThuongHieu(brand);
        w.setMaDinhDanhDH(maDinhDanhDH);
        w.setThoiHanThang(12);
        w.setTrangThai(BaoHanhSanPham.STATUS_ACTIVE);
        w.setNgayKichHoat(new Timestamp(System.currentTimeMillis()));
        long expireMs = System.currentTimeMillis() + (12L * 30L * 24L * 3600L * 1000L);
        w.setNgayHetHan(new Timestamp(expireMs));
        return w;
    }

    // Đảm bảo đơn hàng luôn có mã bảo hành. Nếu chưa có thì sinh mới.
    public List<BaoHanhSanPham> ensureWarrantiesForOrder(int orderId, int customerId) {
        List<BaoHanhSanPham> existing = getWarrantiesByOrderId(orderId);
        if (existing != null && !existing.isEmpty()) {
            return existing;
        }
        return generateWarrantiesForOrder(orderId, customerId);
    }

    public boolean createWarranty(BaoHanhSanPham w) {
        try (Connection conn = DBConnection.getConnection()) {
            return createWarranty(conn, w);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi thêm bảo hành vào CSDL SQL", e);
            return false;
        }
    }

    public boolean createWarranty(Connection conn, BaoHanhSanPham w) {
        if (conn == null || w == null)
            return false;
        if (w.getMaPhieuBaoHanh() == null || w.getMaPhieuBaoHanh().trim().isEmpty()) {
            w.setMaPhieuBaoHanh(generateNextMaPhieuBaoHanh(conn));
        }
        if (w.getSerialVot() == null || w.getSerialVot().trim().isEmpty()) {
            w.setSerialVot(generateNextLaserSerial(conn, w.getThuongHieu(), w.getTenSanPham()));
        }
        String sql = "INSERT INTO BAO_HANH_SAN_PHAM (SerialVot, MaDonHang, MaKhachHang, MaSanPham, TenSanPham, NgayKichHoat, ThoiHanThang, NgayHetHan, TrangThai, LyDoBaoHanh, KetQuaThamDinh, MaDinhDanhDH, MaPhieuBaoHanh) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, w.getSerialVot());
            if (w.getMaDonHang() > 0 && orderExists(conn, w.getMaDonHang()))
                ps.setInt(2, w.getMaDonHang());
            else
                ps.setNull(2, java.sql.Types.INTEGER);
            if (w.getMaKhachHang() > 0 && userExists(conn, w.getMaKhachHang()))
                ps.setInt(3, w.getMaKhachHang());
            else
                ps.setNull(3, java.sql.Types.INTEGER);
            if (w.getMaSanPham() > 0 && productExists(conn, w.getMaSanPham()))
                ps.setInt(4, w.getMaSanPham());
            else
                ps.setNull(4, java.sql.Types.INTEGER);
            ps.setString(5, w.getTenSanPham());
            ps.setTimestamp(6, w.getNgayKichHoat() != null ? w.getNgayKichHoat()
                    : new Timestamp(System.currentTimeMillis()));
            ps.setInt(7, w.getThoiHanThang() > 0 ? w.getThoiHanThang() : 12);
            ps.setTimestamp(8, w.getNgayHetHan());
            ps.setString(9, w.getTrangThai() != null ? w.getTrangThai() : BaoHanhSanPham.STATUS_ACTIVE);
            ps.setString(10, w.getLyDoBaoHanh());
            ps.setString(11, w.getKetQuaThamDinh());
            ps.setString(12, w.getMaDinhDanhDH());
            ps.setString(13, w.getMaPhieuBaoHanh());
            int affected = ps.executeUpdate();
            if (affected > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        w.setMaBaoHanh(rs.getInt(1));
                    }
                }
                return true;
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi thêm bảo hành vào CSDL SQL", e);
        }
        return false;
    }

    public boolean insertWarranty(BaoHanhSanPham w) {
        return createWarranty(w);
    }

    public boolean updateWarrantyStatus(int id, String status, String assessment) {
        return updateWarrantyStatus(id, status, assessment, null);
    }

    public boolean updateWarrantyStatus(int id, String status, String assessment, Timestamp ngayHenTra) {
        String sql = "UPDATE BAO_HANH_SAN_PHAM SET TrangThai = ?, KetQuaThamDinh = ?, NgayHenTra = ? WHERE MaBaoHanh = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, status);
                    ps.setString(2, assessment);
                    ps.setTimestamp(3, ngayHenTra);
                    ps.setInt(4, id);
                    return ps.executeUpdate() > 0;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi cập nhật trạng thái bảo hành trong SQL", e);
        }
        return false;
    }

    public boolean deleteWarranty(int id) {
        String sql = "DELETE FROM BAO_HANH_SAN_PHAM WHERE MaBaoHanh = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "deleteWarranty fallback: " + e.getMessage());
        }
        return false;
    }

    public boolean deleteTestWarranties() {
        String sql = "DELETE FROM BAO_HANH_SAN_PHAM WHERE SerialVot LIKE 'TEST-LASER-%' OR SerialVot LIKE 'YNX-%' OR SerialVot LIKE 'VCT-%' OR SerialVot LIKE 'VIC-%' OR SerialVot LIKE 'LNG-%' OR SerialVot LIKE 'MZN-%'";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement()) {
            return stmt.executeUpdate(sql) >= 0;
        } catch (SQLException e) {
            LOGGER.log(Level.FINE, "deleteTestWarranties fallback: " + e.getMessage());
        }
        return false;
    }

    public int countWarrantiesByStatus(String status) {
        int count = 0;
        for (BaoHanhSanPham w : getAllWarranties()) {
            if (status != null && status.equalsIgnoreCase(w.getTrangThai())) {
                count++;
            }
        }
        return count;
    }

    public List<BaoHanhSanPham> getWarrantiesByCustomerId(int customerId) {
        return getWarrantiesByUserId(customerId);
    }

    public List<BaoHanhSanPham> getWarrantiesByUserId(int userId) {
        List<BaoHanhSanPham> list = new ArrayList<>();
        if (userId <= 0)
            return list;
        String sql = BASE_SELECT_SQL +
                "WHERE (b.MaKhachHang = ? OR d.MaNguoiDung = ?) " +
                "ORDER BY b.MaBaoHanh DESC";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, userId);
                    ps.setInt(2, userId);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            list.add(mapResultSet(rs));
                        }
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi lấy danh sách bảo hành của user: " + userId, e);
        }
        return list;
    }

    private BaoHanhSanPham mapResultSet(ResultSet rs) throws SQLException {
        BaoHanhSanPham w = new BaoHanhSanPham();
        w.setMaBaoHanh(rs.getInt("MaBaoHanh"));
        w.setSerialVot(rs.getString("SerialVot"));
        w.setMaDonHang(rs.getInt("MaDonHang"));
        w.setMaKhachHang(rs.getInt("MaKhachHang"));
        w.setMaSanPham(rs.getInt("MaSanPham"));
        w.setTenSanPham(rs.getString("TenSanPham"));
        w.setNgayKichHoat(rs.getTimestamp("NgayKichHoat"));
        w.setThoiHanThang(rs.getInt("ThoiHanThang"));
        w.setNgayHetHan(rs.getTimestamp("NgayHetHan"));
        w.setTrangThai(rs.getString("TrangThai"));
        w.setLyDoBaoHanh(rs.getString("LyDoBaoHanh"));
        w.setKetQuaThamDinh(rs.getString("KetQuaThamDinh"));

        try {
            w.setMaDinhDanhDH(rs.getString("MaDinhDanhDH"));
        } catch (Exception ignored) {
        }
        try {
            w.setHoTenKhachHang(rs.getString("HoTenKhachHang"));
        } catch (Exception ignored) {
        }
        try {
            w.setSoDienThoai(rs.getString("SoDienThoai"));
        } catch (Exception ignored) {
        }
        try {
            w.setDiaChiGiaoHang(rs.getString("DiaChiGiaoHang"));
        } catch (Exception ignored) {
        }
        try {
            w.setNgayDatHang(rs.getTimestamp("NgayDatHang"));
        } catch (Exception ignored) {
        }

        // Trích xuất thông tin cá nhân mở rộng (CCCD, MST, Avatar, Thương hiệu, Ảnh sản
        // phẩm)
        try {
            w.setCccd(rs.getString("CCCD"));
        } catch (Exception ignored) {
        }
        try {
            w.setMaSoThue(rs.getString("MaSoThue"));
        } catch (Exception ignored) {
        }
        try {
            w.setAvatarKhachHang(rs.getString("AvatarUser"));
        } catch (Exception ignored) {
        }
        try {
            w.setThuongHieu(rs.getString("ThuongHieu"));
        } catch (Exception ignored) {
        }
        try {
            w.setAnhSanPham(rs.getString("AnhSanPham"));
        } catch (Exception ignored) {
        }
        try {
            w.setNgayHenTra(rs.getTimestamp("NgayHenTra"));
        } catch (Exception ignored) {
        }
        try {
            w.setMaPhieuBaoHanh(rs.getString("MaPhieuBaoHanh"));
        } catch (Exception ignored) {
        }

        return w;
    }

    private boolean userExists(Connection conn, int userId) {
        String sql = "SELECT 1 FROM NGUOI_DUNG WHERE MaNguoiDung = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            return false;
        }
    }

    private boolean orderExists(Connection conn, int orderId) {
        String sql = "SELECT 1 FROM DON_HANG WHERE MaDonHang = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            return false;
        }
    }

    private boolean productExists(Connection conn, int productId) {
        String sql = "SELECT 1 FROM SAN_PHAM WHERE MaSanPham = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            return false;
        }
    }

    // Chuẩn hóa tiền tố thương hiệu/danh mục 4 ký tự in hoa (APAC, YNEX, VICT, LNIN, MIZU...)
    public static String getBrandPrefix(String brand, String productName) {
        String target = "";
        if (brand != null && !brand.trim().isEmpty()) {
            target += brand.trim().toLowerCase() + " ";
        }
        if (productName != null && !productName.trim().isEmpty()) {
            target += productName.trim().toLowerCase();
        }

        if (target.contains("apac")) {
            return "APAC";
        } else if (target.contains("yonex") || target.contains("ynx")) {
            return "YNEX";
        } else if (target.contains("victor") || target.contains("vct")) {
            return "VICT";
        } else if (target.contains("li-ning") || target.contains("lining") || target.contains("lnin")) {
            return "LNIN";
        } else if (target.contains("mizuno") || target.contains("mzn")) {
            return "MIZU";
        }

        // Dự phòng cho danh mục hoặc thương hiệu khác: Lấy 4 chữ cái đầu viết hoa
        String clean = target.replaceAll("[^a-zA-Z]", "").toUpperCase();
        if (clean.length() >= 4) {
            return clean.substring(0, 4);
        } else if (!clean.isEmpty()) {
            return String.format("%-4s", clean).replace(' ', 'X');
        }
        return "SMAS";
    }

    // Sinh Mã Tra Cứu Thời Hạn Bảo Hành (Serial Laser) tuần tự tuyệt đối theo thương hiệu / danh mục (APAC0001, YNEX0001, VICT0001...)
    public synchronized String generateNextLaserSerial(Connection conn, String brand, String productName) {
        String prefix = getBrandPrefix(brand, productName);
        if (conn == null) {
            return prefix + "0001";
        }
        String sql = "SELECT ISNULL(MAX(TRY_CAST(SUBSTRING(SerialVot, 5, 10) AS INT)), 0) + 1 " +
                     "FROM BAO_HANH_SAN_PHAM WHERE SerialVot LIKE ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, prefix + "[0-9]%");
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int nextVal = rs.getInt(1);
                    return String.format("%s%04d", prefix, nextVal > 0 ? nextVal : 1);
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Lỗi sinh mã Serial Laser tuần tự: " + e.getMessage());
        }
        return prefix + "0001";
    }

    public synchronized String generateNextLaserSerial(String brand, String productName) {
        try (Connection conn = DBConnection.getConnection()) {
            return generateNextLaserSerial(conn, brand, productName);
        } catch (Exception e) {
            return getBrandPrefix(brand, productName) + "0001";
        }
    }

    // Sinh mã bảo hành điện tử khắc laser độc bản legacy (hỗ trợ kiểm thử tương thích 4 chữ + 3 số)
    public static String generateLaserSerial4Letters3Digits(String brand, String productName) {
        String letters = getBrandPrefix(brand, productName);
        int digits = (int) (100 + Math.random() * 900); // 3 chữ số ngẫu nhiên 100-999
        return letters + digits;
    }
}
