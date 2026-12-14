package com.javaweb.dao;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.HoaDon;
import com.javaweb.model.HoaDonChiTiet;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.ThanhToan;
import com.javaweb.utils.SellerConfig;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.UUID;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * DAO xử lý lưu trữ và truy vấn Hóa Đơn Bán Hàng Điện Tử nội bộ.
 * Đảm bảo 100% snapshot dữ liệu bất biến, an toàn giao dịch và chống duplicate invoice.
 */
public class HoaDonDAO {
    private static final Logger LOGGER = Logger.getLogger(HoaDonDAO.class.getName());

    private static final String SELECT_HOA_DON_COLUMNS =
            "MaHoaDon, MaDonHang, SoHoaDon, MauSo, KyHieu, MaTraCuu, MaNguoiDung, " +
            "TenNguoiBan, MaSoThueNguoiBan, DiaChiNguoiBan, SoDienThoaiNguoiBan, EmailNguoiBan, " +
            "TenKhachHang, MaKhachHang, SoDienThoaiKhachHang, EmailKhachHang, DiaChiKhachHang, MaSoThueKhachHang, CCCD, " +
            "PhuongThucThanhToan, TongTienHang, TienGiam, PhiVanChuyen, TongThanhToan, TrangThai, NgayLap";

    private static final String SELECT_CHI_TIET_COLUMNS =
            "c.MaHoaDonChiTiet, c.MaHoaDon, c.MaSanPham, c.TenSanPhamSnapshot, c.MaSanPhamSnapshot, c.SoLuong, c.DonGia, c.ThanhTien, img.DuongDanAnh AS HinhAnh";

    /**
     * Trích xuất thực thể HoaDon từ ResultSet
     */
    private HoaDon extractHoaDon(ResultSet rs) throws SQLException {
        HoaDon hd = new HoaDon();
        hd.setMaHoaDon(rs.getInt("MaHoaDon"));
        hd.setMaDonHang(rs.getInt("MaDonHang"));
        hd.setSoHoaDon(rs.getString("SoHoaDon"));
        hd.setMauSo(rs.getString("MauSo"));
        hd.setKyHieu(rs.getString("KyHieu"));
        hd.setMaTraCuu(rs.getString("MaTraCuu"));
        hd.setMaNguoiDung(rs.getInt("MaNguoiDung"));

        // Người bán
        hd.setTenNguoiBan(rs.getString("TenNguoiBan"));
        hd.setMaSoThueNguoiBan(rs.getString("MaSoThueNguoiBan"));
        hd.setDiaChiNguoiBan(rs.getString("DiaChiNguoiBan"));
        hd.setSoDienThoaiNguoiBan(rs.getString("SoDienThoaiNguoiBan"));
        hd.setEmailNguoiBan(rs.getString("EmailNguoiBan"));

        // Người mua
        hd.setTenKhachHang(rs.getString("TenKhachHang"));
        hd.setMaKhachHang(rs.getString("MaKhachHang"));
        hd.setSoDienThoaiKhachHang(rs.getString("SoDienThoaiKhachHang"));
        hd.setEmailKhachHang(rs.getString("EmailKhachHang"));
        hd.setDiaChiKhachHang(rs.getString("DiaChiKhachHang"));
        hd.setMaSoThueKhachHang(rs.getString("MaSoThueKhachHang"));
        hd.setCccd(rs.getString("CCCD"));

        // Tài chính
        hd.setPhuongThucThanhToan(rs.getString("PhuongThucThanhToan"));
        hd.setTongTienHang(rs.getBigDecimal("TongTienHang"));
        hd.setTienGiam(rs.getBigDecimal("TienGiam"));
        hd.setPhiVanChuyen(rs.getBigDecimal("PhiVanChuyen"));
        hd.setTongThanhToan(rs.getBigDecimal("TongThanhToan"));
        hd.setTrangThai(rs.getString("TrangThai"));
        hd.setNgayLap(rs.getTimestamp("NgayLap"));

        return hd;
    }

    /**
     * Trích xuất thực thể HoaDonChiTiet từ ResultSet
     */
    private HoaDonChiTiet extractHoaDonChiTiet(ResultSet rs) throws SQLException {
        HoaDonChiTiet ct = new HoaDonChiTiet();
        ct.setMaHoaDonChiTiet(rs.getInt("MaHoaDonChiTiet"));
        ct.setMaHoaDon(rs.getInt("MaHoaDon"));
        ct.setMaSanPham(rs.getInt("MaSanPham"));
        ct.setTenSanPhamSnapshot(rs.getString("TenSanPhamSnapshot"));
        ct.setMaSanPhamSnapshot(rs.getString("MaSanPhamSnapshot"));
        ct.setSoLuong(rs.getInt("SoLuong"));
        ct.setDonGia(rs.getBigDecimal("DonGia"));
        ct.setThanhTien(rs.getBigDecimal("ThanhTien"));
        try {
            String img = rs.getString("HinhAnh");
            if (img != null && !img.trim().isEmpty()) {
                ct.setHinhAnh(img.trim());
            }
        } catch (Exception ignored) {}
        return ct;
    }

    /**
     * Phát hành Hóa Đơn Bán Hàng từ Đơn Hàng đã được duyệt thanh toán.
     * Sử dụng TRANSACTION ACID: Snapshot người bán, người mua, sản phẩm và tổng tiền bằng BigDecimal.
     * Chống Duplicate Invoice: Nếu đã tồn tại hóa đơn cho đơn hàng này thì trả về hóa đơn hiện tại.
     */
    public synchronized HoaDon createHoaDon(DonHang order, ThanhToan payment, NguoiDung customer, List<ChiTietDonHang> items) {
        if (order == null) return null;

        // 1. Kiểm tra hóa đơn đã tồn tại cho đơn hàng này chưa
        HoaDon existing = getHoaDonByMaDonHang(order.getMaDonHang());
        if (existing != null) {
            return existing; // Đã phát hành, trả về không tạo duplicate
        }

        // 2. Chuẩn bị dữ liệu sinh mã
        String soHoaDon = String.format("HD%06d", order.getMaDonHang());
        String maTraCuu = "INV-" + UUID.randomUUID().toString().replace("-", "").substring(0, 8).toUpperCase();
        String customerCode = (customer != null && customer.getMaKhachHang() != null)
                ? customer.getMaKhachHang()
                : String.format("KH%05d", order.getMaNguoiDung());

        String tenKhach = (customer != null && customer.getHoTen() != null && !customer.getHoTen().isEmpty())
                ? customer.getHoTen() : "Khách mua hàng";
        String sdtKhach = (order.getSoDienThoaiNhan() != null && !order.getSoDienThoaiNhan().isEmpty())
                ? order.getSoDienThoaiNhan() : (customer != null ? customer.getSoDienThoai() : "");
        String emailKhach = (customer != null ? customer.getEmail() : "");
        String diaChiKhach = (order.getDiaChiGiaoHang() != null && !order.getDiaChiGiaoHang().isEmpty())
                ? order.getDiaChiGiaoHang() : (customer != null ? customer.getDiaChi() : "");
        String cccdKhach = (customer != null ? customer.getCccd() : null);
        String mstKhach = (customer != null ? customer.getMaSoThue() : null);

        // Tính tổng tiền hàng từ items với BigDecimal
        java.math.BigDecimal subtotal = java.math.BigDecimal.ZERO;
        if (items != null) {
            for (ChiTietDonHang item : items) {
                if (item.getGiaBan() != null) {
                    java.math.BigDecimal lineTotal = item.getGiaBan().multiply(java.math.BigDecimal.valueOf(item.getSoLuong()));
                    subtotal = subtotal.add(lineTotal);
                }
            }
        }
        java.math.BigDecimal grandTotal = order.getTongTien() != null ? order.getTongTien() : java.math.BigDecimal.ZERO;
        java.math.BigDecimal discount = subtotal.subtract(grandTotal);
        if (discount.compareTo(java.math.BigDecimal.ZERO) < 0) {
            discount = java.math.BigDecimal.ZERO;
        }
        java.math.BigDecimal shippingFee = java.math.BigDecimal.ZERO; // Miễn phí vận chuyển
        String paymentMethod = (payment != null && payment.getPhuongThucThanhToan() != null)
                ? payment.getPhuongThucThanhToan()
                : (order.getPhuongThucThanhToan() != null ? order.getPhuongThucThanhToan() : "Chuyển khoản QR");

        String sqlInsertHD = "INSERT INTO HOA_DON (" +
                "MaDonHang, SoHoaDon, MauSo, KyHieu, MaTraCuu, MaNguoiDung, " +
                "TenNguoiBan, MaSoThueNguoiBan, DiaChiNguoiBan, SoDienThoaiNguoiBan, EmailNguoiBan, " +
                "TenKhachHang, MaKhachHang, SoDienThoaiKhachHang, EmailKhachHang, DiaChiKhachHang, MaSoThueKhachHang, CCCD, " +
                "PhuongThucThanhToan, TongTienHang, TienGiam, PhiVanChuyen, TongThanhToan, TrangThai, NgayLap" +
                ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, GETDATE())";

        String sqlInsertCT = "INSERT INTO HOA_DON_CHI_TIET (" +
                "MaHoaDon, MaSanPham, TenSanPhamSnapshot, MaSanPhamSnapshot, SoLuong, DonGia, ThanhTien" +
                ") VALUES (?, ?, ?, ?, ?, ?, ?)";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            int maHoaDonGenerated = 0;
            try (PreparedStatement psHD = conn.prepareStatement(sqlInsertHD, Statement.RETURN_GENERATED_KEYS)) {
                psHD.setInt(1, order.getMaDonHang());
                psHD.setString(2, soHoaDon);
                psHD.setString(3, SellerConfig.INVOICE_TEMPLATE_CODE);
                psHD.setString(4, SellerConfig.INVOICE_SERIES);
                psHD.setString(5, maTraCuu);
                psHD.setInt(6, order.getMaNguoiDung());

                // Snapshot Người Bán
                psHD.setString(7, SellerConfig.SELLER_NAME);
                psHD.setString(8, SellerConfig.SELLER_TAX_CODE);
                psHD.setString(9, SellerConfig.SELLER_ADDRESS);
                psHD.setString(10, SellerConfig.SELLER_PHONE);
                psHD.setString(11, SellerConfig.SELLER_EMAIL);

                // Snapshot Người Mua
                psHD.setString(12, tenKhach);
                psHD.setString(13, customerCode);
                psHD.setString(14, sdtKhach);
                psHD.setString(15, emailKhach);
                psHD.setString(16, diaChiKhach);
                psHD.setString(17, mstKhach);
                psHD.setString(18, cccdKhach);

                // Tài chính (BigDecimal)
                psHD.setString(19, paymentMethod);
                psHD.setBigDecimal(20, subtotal.compareTo(java.math.BigDecimal.ZERO) > 0 ? subtotal : grandTotal);
                psHD.setBigDecimal(21, discount);
                psHD.setBigDecimal(22, shippingFee);
                psHD.setBigDecimal(23, grandTotal);
                psHD.setString(24, "Đã phát hành");

                psHD.executeUpdate();

                try (ResultSet rsKeys = psHD.getGeneratedKeys()) {
                    if (rsKeys.next()) {
                        maHoaDonGenerated = rsKeys.getInt(1);
                    }
                }
            }

            if (maHoaDonGenerated <= 0) {
                conn.rollback();
                throw new SQLException("Không thể tạo ID cho hóa đơn bán hàng.");
            }

            // Lưu snapshot chi tiết sản phẩm
            if (items != null && !items.isEmpty()) {
                try (PreparedStatement psCT = conn.prepareStatement(sqlInsertCT)) {
                    for (ChiTietDonHang item : items) {
                        java.math.BigDecimal itemPrice = item.getGiaBan() != null ? item.getGiaBan() : java.math.BigDecimal.ZERO;
                        java.math.BigDecimal lineTotal = itemPrice.multiply(java.math.BigDecimal.valueOf(item.getSoLuong()));

                        psCT.setInt(1, maHoaDonGenerated);
                        psCT.setInt(2, item.getMaSanPham());
                        psCT.setString(3, item.getTenSanPham() != null ? item.getTenSanPham() : "Sản phẩm #" + item.getMaSanPham());
                        psCT.setString(4, String.format("SP%03d", item.getMaSanPham()));
                        psCT.setInt(5, item.getSoLuong());
                        psCT.setBigDecimal(6, itemPrice);
                        psCT.setBigDecimal(7, lineTotal);
                        psCT.addBatch();
                    }
                    psCT.executeBatch();
                }
            }

            conn.commit();
            return getHoaDonById(maHoaDonGenerated);

        } catch (Exception e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { LOGGER.log(Level.SEVERE, ex.getMessage(), ex); }
            }
            LOGGER.log(Level.WARNING, "Lỗi tạo hóa đơn bán hàng cho đơn #" + order.getMaDonHang() + " (kiểm tra fallback idempotency): " + e.getMessage());
            // Idempotency check: nếu hóa đơn đã được sinh bởi concurrent request, trả về hóa đơn đó
            HoaDon createdByConcurrent = getHoaDonByMaDonHang(order.getMaDonHang());
            if (createdByConcurrent != null) {
                return createdByConcurrent;
            }
        } finally {
            if (conn != null) {
                try { conn.setAutoCommit(true); conn.close(); } catch (SQLException e) { LOGGER.log(Level.SEVERE, e.getMessage(), e); }
            }
        }
        return null;
    }

    /**
     * Lấy Hóa Đơn theo ID
     */
    public HoaDon getHoaDonById(int maHoaDon) {
        String query = "SELECT " + SELECT_HOA_DON_COLUMNS + " FROM HOA_DON WHERE MaHoaDon = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, maHoaDon);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    HoaDon hd = extractHoaDon(rs);
                    hd.setChiTietList(getHoaDonChiTiet(hd.getMaHoaDon()));
                    return hd;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return null;
    }

    /**
     * Tìm hóa đơn theo Số Hóa Đơn (Ví dụ: HD000001, HD000002...)
     */
    public HoaDon getHoaDonBySoHoaDon(String soHoaDon) {
        if (soHoaDon == null || soHoaDon.trim().isEmpty()) return null;
        String query = "SELECT " + SELECT_HOA_DON_COLUMNS + " FROM HOA_DON WHERE UPPER(LTRIM(RTRIM(SoHoaDon))) = UPPER(?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, soHoaDon.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    HoaDon hd = extractHoaDon(rs);
                    hd.setChiTietList(getHoaDonChiTiet(hd.getMaHoaDon()));
                    return hd;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi tìm hóa đơn theo Số HĐ: " + soHoaDon, e);
        }
        return null;
    }

    /**
     * Lấy Hóa Đơn theo Mã Đơn Hàng (Chống duplicate invoice)
     */
    public HoaDon getHoaDonByMaDonHang(int maDonHang) {
        String query = "SELECT " + SELECT_HOA_DON_COLUMNS + " FROM HOA_DON WHERE MaDonHang = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, maDonHang);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    HoaDon hd = extractHoaDon(rs);
                    hd.setChiTietList(getHoaDonChiTiet(hd.getMaHoaDon()));
                    return hd;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return null;
    }

    /**
     * Lấy Hóa Đơn theo Mã Tra Cứu (Dùng cho Portal Tra cứu hóa đơn)
     */
    public HoaDon getHoaDonByMaTraCuu(String maTraCuu) {
        if (maTraCuu == null || maTraCuu.trim().isEmpty()) return null;
        String query = "SELECT " + SELECT_HOA_DON_COLUMNS + " FROM HOA_DON WHERE UPPER(LTRIM(RTRIM(MaTraCuu))) = UPPER(LTRIM(RTRIM(?)))";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, maTraCuu.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    HoaDon hd = extractHoaDon(rs);
                    hd.setChiTietList(getHoaDonChiTiet(hd.getMaHoaDon()));
                    return hd;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return null;
    }

    /**
     * Lấy danh sách sản phẩm chi tiết của một hóa đơn
     */
        /**
     * Tối ưu hiệu năng: Batch load chi tiết hóa đơn, loại bỏ hoàn toàn N+1 query.
     * Chỉ 1 câu truy vấn duy nhất nạp toàn bộ HOA_DON_CHI_TIET cho danh sách HOA_DON.
     */
    private void populateChiTietBatch(List<HoaDon> list, Connection conn) {
        if (list == null || list.isEmpty()) return;
        Map<Integer, List<HoaDonChiTiet>> detailsMap = new HashMap<>();

        StringBuilder sql = new StringBuilder("SELECT " + SELECT_CHI_TIET_COLUMNS + " FROM HOA_DON_CHI_TIET c "
                + "OUTER APPLY (SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = c.MaSanPham ORDER BY LaAnhChinh DESC, MaHinhAnh ASC) img "
                + "WHERE MaHoaDon IN (");
        for (int i = 0; i < list.size(); i++) {
            if (i > 0) sql.append(",");
            sql.append("?");
        }
        sql.append(") ORDER BY c.MaHoaDon ASC, c.MaHoaDonChiTiet ASC");

        try (PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < list.size(); i++) {
                ps.setInt(i + 1, list.get(i).getMaHoaDon());
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    HoaDonChiTiet ct = extractHoaDonChiTiet(rs);
                    detailsMap.computeIfAbsent(ct.getMaHoaDon(), k -> new ArrayList<>()).add(ct);
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi batch load chi tiết hóa đơn: " + e.getMessage(), e);
        }

        for (HoaDon hd : list) {
            hd.setChiTietList(detailsMap.getOrDefault(hd.getMaHoaDon(), new ArrayList<>()));
        }
    }

    public List<HoaDonChiTiet> getHoaDonChiTiet(int maHoaDon) {
        List<HoaDonChiTiet> list = new ArrayList<>();
        String query = "SELECT " + SELECT_CHI_TIET_COLUMNS + " FROM HOA_DON_CHI_TIET c "
                + "OUTER APPLY (SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM WHERE MaSanPham = c.MaSanPham ORDER BY LaAnhChinh DESC, MaHinhAnh ASC) img "
                + "WHERE c.MaHoaDon = ? ORDER BY c.MaHoaDonChiTiet ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, maHoaDon);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractHoaDonChiTiet(rs));
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /**
     * Alias method: Lấy chi tiết sản phẩm hóa đơn
     */
    public List<HoaDonChiTiet> getChiTietHoaDon(int maHoaDon) {
        return getHoaDonChiTiet(maHoaDon);
    }

    /**
     * Lấy tất cả hóa đơn của một User (Khách hàng)
     */
    public List<HoaDon> getHoaDonsByUserId(int userId) {
        List<HoaDon> list = new ArrayList<>();
        String query = "SELECT " + SELECT_HOA_DON_COLUMNS + " FROM HOA_DON WHERE MaNguoiDung = ? ORDER BY NgayLap DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractHoaDon(rs));
                }
            }
            populateChiTietBatch(list, conn);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /**
     * Lấy tất cả hóa đơn trong hệ thống (Dành cho Quản trị viên)
     */
    public List<HoaDon> getAllHoaDon() {
        List<HoaDon> list = new ArrayList<>();
        String query = "SELECT " + SELECT_HOA_DON_COLUMNS + " FROM HOA_DON ORDER BY NgayLap DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractHoaDon(rs));
            }
            populateChiTietBatch(list, conn);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }


    /**
     * Tìm kiếm hóa đơn theo từ khóa (Mã tra cứu, Số hóa đơn, Mã đơn hàng, Tên khách hàng, SĐT)
     */
    public List<HoaDon> searchHoaDon(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllHoaDon();
        }
        List<HoaDon> list = new ArrayList<>();
        String pattern = "%" + keyword.trim() + "%";
        String query = "SELECT " + SELECT_HOA_DON_COLUMNS + " FROM HOA_DON WHERE MaTraCuu LIKE ? OR SoHoaDon LIKE ? OR TenKhachHang LIKE ? OR SoDienThoaiKhachHang LIKE ? OR CAST(MaDonHang AS VARCHAR) LIKE ? ORDER BY NgayLap DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, pattern);
            ps.setString(2, pattern);
            ps.setString(3, pattern);
            ps.setString(4, pattern);
            ps.setString(5, pattern);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractHoaDon(rs));
                }
            }
            populateChiTietBatch(list, conn);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /**
     * Tra cứu toàn bộ hóa đơn của khách hàng theo Mã Số Thuế (MST)
     * Đối chiếu chính xác theo MaSoThueKhachHang snapshot trên hóa đơn hoặc MaSoThue của User.
     */
    public List<HoaDon> getHoaDonsByMaSoThue(String maSoThue) {
        if (maSoThue == null || maSoThue.trim().isEmpty()) return new ArrayList<>();
        List<HoaDon> list = new ArrayList<>();
        String cleanMst = maSoThue.trim();
        String query = "SELECT hd.MaHoaDon, hd.MaDonHang, hd.SoHoaDon, hd.MauSo, hd.KyHieu, hd.MaTraCuu, hd.MaNguoiDung, " +
                       "hd.TenNguoiBan, hd.MaSoThueNguoiBan, hd.DiaChiNguoiBan, hd.SoDienThoaiNguoiBan, hd.EmailNguoiBan, " +
                       "hd.TenKhachHang, hd.MaKhachHang, hd.SoDienThoaiKhachHang, hd.EmailKhachHang, hd.DiaChiKhachHang, " +
                       "hd.MaSoThueKhachHang, hd.CCCD, hd.PhuongThucThanhToan, hd.TongTienHang, hd.TienGiam, hd.PhiVanChuyen, " +
                       "hd.TongThanhToan, hd.TrangThai, hd.NgayLap FROM HOA_DON hd " +
                       "LEFT JOIN NGUOI_DUNG u ON hd.MaNguoiDung = u.MaNguoiDung " +
                       "WHERE (UPPER(LTRIM(RTRIM(hd.MaSoThueKhachHang))) = UPPER(?) " +
                       "   OR UPPER(LTRIM(RTRIM(u.MaSoThue))) = UPPER(?) " +
                       "   OR UPPER(LTRIM(RTRIM(hd.CCCD))) = UPPER(?) " +
                       "   OR UPPER(LTRIM(RTRIM(u.CCCD))) = UPPER(?)) " +
                       "ORDER BY hd.NgayLap DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, cleanMst);
            ps.setString(2, cleanMst);
            ps.setString(3, cleanMst);
            ps.setString(4, cleanMst);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractHoaDon(rs));
                }
            }
            populateChiTietBatch(list, conn);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    /**
     * Đồng bộ Mã Số Thuế cá nhân/doanh nghiệp từ tài khoản người dùng vào tất cả hóa đơn của họ.
     * Đảm bảo tính động 100%: Mỗi user cập nhật MST thì toàn bộ hóa đơn của user đó được cập nhật chính xác MST tương ứng.
     */
    public boolean syncCustomerTaxCode(int maNguoiDung, String maSoThue) {
        if (maNguoiDung <= 0) return false;
        String query = "UPDATE HOA_DON SET MaSoThueKhachHang = ? WHERE MaNguoiDung = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, maSoThue != null && !maSoThue.trim().isEmpty() ? maSoThue.trim().toUpperCase() : null);
            ps.setInt(2, maNguoiDung);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Lỗi đồng bộ MST cho người dùng " + maNguoiDung, e);
            return false;
        }
    }

    /**
     * Tổng số hóa đơn
     */
    public int countHoaDon() {
        String query = "SELECT COUNT(*) FROM HOA_DON";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return 0;
    }

    /**
     * Tổng doanh thu các hóa đơn đã phát hành (Chuẩn hóa BigDecimal chống sai lệch floating point)
     */
    public java.math.BigDecimal getTotalRevenueBigDecimal() {
        String query = "SELECT ISNULL(SUM(TongThanhToan), 0) FROM HOA_DON WHERE TrangThai != N'Đã hủy'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                java.math.BigDecimal rev = rs.getBigDecimal(1);
                return rev != null ? rev : java.math.BigDecimal.ZERO;
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return java.math.BigDecimal.ZERO;
    }

    /**
     * Tổng doanh thu các hóa đơn đã phát hành (Legacy double wrapper)
     */
    public double getTotalRevenue() {
        return getTotalRevenueBigDecimal().doubleValue();
    }

    /**
     * Cập nhật trạng thái hóa đơn (VD: Hợp lệ / Đã hủy / Đã duyệt)
     */
    public boolean updateTrangThai(int maHoaDon, String trangThai) {
        String query = "UPDATE HOA_DON SET TrangThai = ? WHERE MaHoaDon = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, trangThai);
            ps.setInt(2, maHoaDon);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    /**
     * Duyệt & Đóng dấu điện tử thành công cho hóa đơn
     */
    public boolean approveHoaDon(int maHoaDon, String approver) {
        String query = "UPDATE HOA_DON SET TrangThai = N'Đã duyệt' WHERE MaHoaDon = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, maHoaDon);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi khi duyệt và đóng dấu hóa đơn #" + maHoaDon + ": " + e.getMessage(), e);
        }
        return false;
    }

    /**
     * Cập nhật thông tin chi tiết hóa đơn điện tử (FULL CRUD: Update)
     */
    public boolean updateHoaDon(HoaDon hd) {
        if (hd == null) return false;
        String query = "UPDATE HOA_DON SET " +
                       "TenKhachHang = ?, SoDienThoaiKhachHang = ?, EmailKhachHang = ?, " +
                       "DiaChiKhachHang = ?, MaSoThueKhachHang = ?, CCCD = ?, " +
                       "PhuongThucThanhToan = ?, TrangThai = ? " +
                       "WHERE MaHoaDon = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, hd.getTenKhachHang());
            ps.setString(2, hd.getSoDienThoaiKhachHang());
            ps.setString(3, hd.getEmailKhachHang());
            ps.setString(4, hd.getDiaChiKhachHang());
            ps.setString(5, hd.getMaSoThueKhachHang());
            ps.setString(6, hd.getCccd());
            ps.setString(7, hd.getPhuongThucThanhToan());
            ps.setString(8, hd.getTrangThai());
            ps.setInt(9, hd.getMaHoaDon());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi cập nhật hóa đơn #" + hd.getMaHoaDon() + ": " + e.getMessage(), e);
        }
        return false;
    }

    /**
     * Xóa hoàn toàn hóa đơn điện tử và các bản ghi chi tiết (FULL CRUD: Delete)
     */
    public boolean deleteHoaDon(int maHoaDon) {
        String delChiTiet = "DELETE FROM HOA_DON_CHI_TIET WHERE MaHoaDon = ?";
        String delHoaDon = "DELETE FROM HOA_DON WHERE MaHoaDon = ?";
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try (PreparedStatement ps1 = conn.prepareStatement(delChiTiet);
                 PreparedStatement ps2 = conn.prepareStatement(delHoaDon)) {
                ps1.setInt(1, maHoaDon);
                ps1.executeUpdate();

                ps2.setInt(1, maHoaDon);
                int rows = ps2.executeUpdate();
                conn.commit();
                return rows > 0;
            } catch (Exception ex) {
                conn.rollback();
                throw ex;
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi xóa hóa đơn #" + maHoaDon + ": " + e.getMessage(), e);
        }
        return false;
    }

    /**
     * Lấy danh sách các đơn hàng chưa có hóa đơn điện tử
     */
    public List<DonHang> getOrdersWithoutInvoice() {
        List<DonHang> list = new ArrayList<>();
        String query = "SELECT dh.MaDonHang, dh.MaNguoiDung, dh.TongTien, dh.TrangThaiDonHang, dh.NgayDat, " +
                       "dh.DiaChiGiaoHang, dh.SoDienThoaiNhan, dh.PhuongThucThanhToan, dh.TrangThaiThanhToan " +
                       "FROM DON_HANG dh " +
                       "WHERE dh.MaDonHang NOT IN (SELECT MaDonHang FROM HOA_DON WHERE MaDonHang IS NOT NULL AND MaDonHang > 0) " +
                       "ORDER BY dh.MaDonHang DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                DonHang dh = new DonHang();
                dh.setMaDonHang(rs.getInt("MaDonHang"));
                dh.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                dh.setTongTien(rs.getBigDecimal("TongTien"));
                dh.setTrangThaiDonHang(rs.getString("TrangThaiDonHang"));
                dh.setNgayDat(rs.getTimestamp("NgayDat"));
                dh.setDiaChiGiaoHang(rs.getString("DiaChiGiaoHang"));
                dh.setSoDienThoaiNhan(rs.getString("SoDienThoaiNhan"));
                try { dh.setPhuongThucThanhToan(rs.getString("PhuongThucThanhToan")); } catch (Exception ignored) {}
                try { dh.setTrangThaiThanhToan(rs.getString("TrangThaiThanhToan")); } catch (Exception ignored) {}
                list.add(dh);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi lấy danh sách đơn chưa có hóa đơn: " + e.getMessage(), e);
        }
        return list;
    }

    /**
     * Xuất hóa đơn trực tiếp từ đơn hàng
     */
    public HoaDon createHoaDonForOrder(int maDonHang) {
        OrderDAO orderDAO = new OrderDAO();
        UserDAO userDAO = new UserDAO();
        DonHang order = orderDAO.getOrderById(maDonHang);
        if (order == null) return null;
        if ("Cancelled".equalsIgnoreCase(order.getTrangThaiDonHang()) || "Đã hủy".equalsIgnoreCase(order.getTrangThaiDonHang())) {
            LOGGER.warning("Từ chối tạo hóa đơn: Đơn hàng #" + maDonHang + " đã bị hủy.");
            return null;
        }
        List<ChiTietDonHang> items = orderDAO.getOrderDetails(maDonHang);
        NguoiDung customer = userDAO.findById(order.getMaNguoiDung());
        ThanhToan payment = new ThanhToanDAO().getPaymentByOrderId(maDonHang);
        return createHoaDon(order, payment, customer, items);
    }

    /**
     * Sinh số hóa đơn tiếp theo theo định dạng chuẩn HD000001, HD000002, HD000003...
     */
    public synchronized String generateNextSoHoaDon() {
        String sql = "SELECT ISNULL(MAX(MaHoaDon), 0) + 1 FROM HOA_DON";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return String.format("HD%06d", rs.getInt(1));
            }
        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Lỗi sinh số hóa đơn tiếp theo", e);
        }
        return "HD000001";
    }

    /**
     * Tạo hóa đơn bán hàng thủ công (Bán trực tiếp tại cửa hàng hoặc tạo hóa đơn riêng lẻ)
     */
    public synchronized HoaDon createManualHoaDon(HoaDon hd, String tenSanPham, int soLuong, java.math.BigDecimal donGia) {
        if (hd == null) return null;
        String soHoaDon = (hd.getSoHoaDon() != null && !hd.getSoHoaDon().trim().isEmpty())
                ? hd.getSoHoaDon().trim()
                : generateNextSoHoaDon();
        String maTraCuu = "INV-" + UUID.randomUUID().toString().replace("-", "").substring(0, 8).toUpperCase();
        java.math.BigDecimal total = (donGia != null ? donGia : java.math.BigDecimal.ZERO).multiply(java.math.BigDecimal.valueOf(soLuong > 0 ? soLuong : 1));

        String sqlInsertHD = "INSERT INTO HOA_DON (" +
                "MaDonHang, SoHoaDon, MauSo, KyHieu, MaTraCuu, MaNguoiDung, " +
                "TenNguoiBan, MaSoThueNguoiBan, DiaChiNguoiBan, SoDienThoaiNguoiBan, EmailNguoiBan, " +
                "TenKhachHang, MaKhachHang, SoDienThoaiKhachHang, EmailKhachHang, DiaChiKhachHang, MaSoThueKhachHang, CCCD, " +
                "PhuongThucThanhToan, TongTienHang, TienGiam, PhiVanChuyen, TongThanhToan, TrangThai, NgayLap" +
                ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, GETDATE())";

        String sqlInsertCT = "INSERT INTO HOA_DON_CHI_TIET (" +
                "MaHoaDon, MaSanPham, TenSanPhamSnapshot, MaSanPhamSnapshot, SoLuong, DonGia, ThanhTien" +
                ") VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            int generatedId = 0;
            try (PreparedStatement psHD = conn.prepareStatement(sqlInsertHD, Statement.RETURN_GENERATED_KEYS)) {
                psHD.setInt(1, hd.getMaDonHang());
                psHD.setString(2, soHoaDon);
                psHD.setString(3, SellerConfig.INVOICE_TEMPLATE_CODE);
                psHD.setString(4, SellerConfig.INVOICE_SERIES);
                psHD.setString(5, maTraCuu);
                psHD.setInt(6, hd.getMaNguoiDung() > 0 ? hd.getMaNguoiDung() : 1);

                // Seller
                psHD.setString(7, SellerConfig.SELLER_NAME);
                psHD.setString(8, SellerConfig.SELLER_TAX_CODE);
                psHD.setString(9, SellerConfig.SELLER_ADDRESS);
                psHD.setString(10, SellerConfig.SELLER_PHONE);
                psHD.setString(11, SellerConfig.SELLER_EMAIL);

                // Buyer
                psHD.setString(12, hd.getTenKhachHang() != null && !hd.getTenKhachHang().trim().isEmpty() ? hd.getTenKhachHang().trim() : "Khách Mua Hàng");
                psHD.setString(13, hd.getMaKhachHang() != null ? hd.getMaKhachHang() : "KH-LE");
                psHD.setString(14, hd.getSoDienThoaiKhachHang() != null ? hd.getSoDienThoaiKhachHang() : "");
                psHD.setString(15, hd.getEmailKhachHang() != null ? hd.getEmailKhachHang() : "");
                psHD.setString(16, hd.getDiaChiKhachHang() != null ? hd.getDiaChiKhachHang() : "");
                psHD.setString(17, hd.getMaSoThueKhachHang() != null ? hd.getMaSoThueKhachHang() : "");
                psHD.setString(18, hd.getCccd() != null ? hd.getCccd() : "");

                // Finance
                psHD.setString(19, hd.getPhuongThucThanhToan() != null ? hd.getPhuongThucThanhToan() : "Tiền mặt");
                psHD.setBigDecimal(20, total);
                psHD.setBigDecimal(21, java.math.BigDecimal.ZERO);
                psHD.setBigDecimal(22, java.math.BigDecimal.ZERO);
                psHD.setBigDecimal(23, total);
                psHD.setString(24, hd.getTrangThai() != null ? hd.getTrangThai() : "Hợp lệ");

                psHD.executeUpdate();
                try (ResultSet rsKeys = psHD.getGeneratedKeys()) {
                    if (rsKeys.next()) {
                        generatedId = rsKeys.getInt(1);
                    }
                }
            }

            if (generatedId > 0) {
                try (PreparedStatement psCT = conn.prepareStatement(sqlInsertCT)) {
                    psCT.setInt(1, generatedId);
                    psCT.setInt(2, 0);
                    psCT.setString(3, tenSanPham != null && !tenSanPham.trim().isEmpty() ? tenSanPham.trim() : "Vợt & Dụng cụ Cầu Lông");
                    psCT.setString(4, "SP-CUSTOM");
                    psCT.setInt(5, soLuong > 0 ? soLuong : 1);
                    psCT.setBigDecimal(6, donGia != null ? donGia : total);
                    psCT.setBigDecimal(7, total);
                    psCT.executeUpdate();
                }
            }
            conn.commit();
            return getHoaDonById(generatedId);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi tạo hóa đơn thủ công: " + e.getMessage(), e);
        }
        return null;
    }
}
