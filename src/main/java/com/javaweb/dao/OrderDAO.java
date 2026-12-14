package com.javaweb.dao;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {
    private static final Logger LOGGER = Logger.getLogger(OrderDAO.class.getName());

    public List<DonHang> getAllOrders() {
        List<DonHang> list = new ArrayList<>();
        String query = "SELECT MaDonHang, MaNguoiDung, MaGiamGia, TongTien, TrangThaiDonHang, NgayDat, " +
                       "DiaChiGiaoHang, SoDienThoaiNhan, GhiChu, LyDoHuy, PhuongThucThanhToan, TrangThaiThanhToan " +
                       "FROM DON_HANG ORDER BY MaDonHang ASC";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                DonHang dh = new DonHang();
                dh.setMaDonHang(rs.getInt("MaDonHang"));
                dh.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                dh.setMaGiamGia(rs.getInt("MaGiamGia"));
                dh.setTongTien(rs.getBigDecimal("TongTien"));
                dh.setTrangThaiDonHang(rs.getString("TrangThaiDonHang"));
                dh.setNgayDat(rs.getTimestamp("NgayDat"));
                dh.setDiaChiGiaoHang(rs.getString("DiaChiGiaoHang"));
                dh.setSoDienThoaiNhan(rs.getString("SoDienThoaiNhan"));
                dh.setGhiChu(rs.getString("GhiChu"));
                dh.setLyDoHuy(rs.getString("LyDoHuy"));
                try {
                    dh.setPhuongThucThanhToan(rs.getString("PhuongThucThanhToan"));
                } catch (Exception ignored) {
                }
                try {
                    dh.setTrangThaiThanhToan(rs.getString("TrangThaiThanhToan"));
                } catch (Exception ignored) {
                }
                list.add(dh);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    public boolean updateOrderStatus(int maDonHang, String newStatus) {
        DonHang dh = getOrderById(maDonHang);
        if (dh == null) return false;
        String curStatus = dh.getTrangThaiDonHang() != null ? dh.getTrangThaiDonHang().trim() : "";

        // Chuẩn hóa State Machine qua com.javaweb.constant.OrderStatus:
        if (!com.javaweb.constant.OrderStatus.canTransition(curStatus, newStatus)) {
            LOGGER.log(Level.WARNING, "Chuyển trạng thái không hợp lệ từ [{0}] sang [{1}] cho đơn hàng #{2}",
                    new Object[]{curStatus, newStatus, maDonHang});
            return false;
        }

        com.javaweb.constant.OrderStatus target = com.javaweb.constant.OrderStatus.fromString(newStatus);
        if (target == com.javaweb.constant.OrderStatus.CANCELLED) {
            return cancelOrder(maDonHang, "Admin chuyển trạng thái Đã hủy");
        }

        String query = "UPDATE DON_HANG SET TrangThaiDonHang = ? WHERE MaDonHang = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, target.getValue());
            ps.setInt(2, maDonHang);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi cập nhật trạng thái đơn hàng: " + e.getMessage(), e);
        }
        return false;
    }

    public boolean placeOrder(DonHang order, List<ChiTietDonHang> details) {
        return placeOrder(order, details, null, order.getMaGiamGia());
    }

    /**
     * ACID Atomic Single-Transaction Checkout:
     * 1. Trừ tồn kho kiểm tra số lượng (concurrency safe: SoLuongTon >= ?)
     * 2. Trừ lượt mã giảm giá nếu có (concurrency safe: SoLuongDung > 0)
     * 3. Insert DON_HANG với BigDecimal
     * 4. Batch Insert CHI_TIET_DON_HANG với BigDecimal
     * 5. Insert THANH_TOAN trong cùng transaction
     * Rollback toàn bộ nếu bất kỳ bước nào thất bại.
     */
    public boolean placeOrder(DonHang order, List<ChiTietDonHang> details, com.javaweb.model.ThanhToan payment, Integer couponId) {
        String sqlStock = "UPDATE SAN_PHAM SET SoLuongTon = SoLuongTon - ? WHERE MaSanPham = ? AND SoLuongTon >= ?";
        String sqlCoupon = "UPDATE MA_GIAM_GIA SET SoLuongDung = SoLuongDung - 1 WHERE MaGiamGia = ? AND SoLuongDung > 0";
        String sqlDonHang = "INSERT INTO DON_HANG (MaNguoiDung, MaGiamGia, TongTien, DiaChiGiaoHang, SoDienThoaiNhan, GhiChu, PhuongThucThanhToan, TrangThaiThanhToan) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        String sqlChiTiet = "INSERT INTO CHI_TIET_DON_HANG (MaDonHang, MaSanPham, SoLuong, GiaBan) VALUES (?, ?, ?, ?)";
        String sqlPayment = "INSERT INTO THANH_TOAN (MaDonHang, MaGiaoDich, PhuongThucThanhToan, TrangThai, ThoiGianThanhToan) VALUES (?, ?, ?, ?, ?)";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // 1. Atomic Stock Update (Ngăn overselling)
            try (PreparedStatement psStock = conn.prepareStatement(sqlStock)) {
                for (ChiTietDonHang detail : details) {
                    psStock.setInt(1, detail.getSoLuong());
                    psStock.setInt(2, detail.getMaSanPham());
                    psStock.setInt(3, detail.getSoLuong());
                    int updated = psStock.executeUpdate();
                    if (updated == 0) {
                        throw new SQLException("Insufficient stock for product ID: " + detail.getMaSanPham());
                    }
                }
            }

            // 2. Atomic Coupon Usage Update
            if (couponId != null && couponId > 0) {
                try (PreparedStatement psCoupon = conn.prepareStatement(sqlCoupon)) {
                    psCoupon.setInt(1, couponId);
                    int updated = psCoupon.executeUpdate();
                    if (updated == 0) {
                        throw new SQLException("Coupon code is no longer available or exhausted: " + couponId);
                    }
                }
            }

            // 3. Insert Order
            int maDonHang = 0;
            try (PreparedStatement psDonHang = conn.prepareStatement(sqlDonHang, Statement.RETURN_GENERATED_KEYS)) {
                psDonHang.setInt(1, order.getMaNguoiDung());
                if (couponId != null && couponId > 0) {
                    psDonHang.setInt(2, couponId);
                } else {
                    psDonHang.setNull(2, java.sql.Types.INTEGER);
                }
                psDonHang.setBigDecimal(3, order.getTongTien());
                psDonHang.setString(4, order.getDiaChiGiaoHang());
                psDonHang.setString(5, order.getSoDienThoaiNhan());
                psDonHang.setString(6, order.getGhiChu());
                psDonHang.setString(7, order.getPhuongThucThanhToan() != null ? order.getPhuongThucThanhToan() : "COD");
                psDonHang.setString(8,
                        order.getTrangThaiThanhToan() != null ? order.getTrangThaiThanhToan() : "Chưa thanh toán");

                int affectedRows = psDonHang.executeUpdate();
                if (affectedRows == 0) {
                    throw new SQLException("Creating order failed, no rows affected.");
                }

                try (ResultSet generatedKeys = psDonHang.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        maDonHang = generatedKeys.getInt(1);
                        order.setMaDonHang(maDonHang);
                    } else {
                        throw new SQLException("Creating order failed, no ID obtained.");
                    }
                }
            }

            // 4. Insert Order Details
            try (PreparedStatement psChiTiet = conn.prepareStatement(sqlChiTiet)) {
                for (ChiTietDonHang detail : details) {
                    psChiTiet.setInt(1, maDonHang);
                    psChiTiet.setInt(2, detail.getMaSanPham());
                    psChiTiet.setInt(3, detail.getSoLuong());
                    psChiTiet.setBigDecimal(4, detail.getGiaBan());
                    psChiTiet.addBatch();
                }
                psChiTiet.executeBatch();
            }

            // 5. Insert Payment record inside the same transaction
            if (payment != null) {
                payment.setMaDonHang(maDonHang);
                try (PreparedStatement psPay = conn.prepareStatement(sqlPayment)) {
                    psPay.setInt(1, maDonHang);
                    psPay.setString(2, payment.getMaGiaoDich());
                    psPay.setString(3, payment.getPhuongThucThanhToan());
                    psPay.setString(4, payment.getTrangThai());
                    psPay.setTimestamp(5, payment.getThoiGianThanhToan() != null ? payment.getThoiGianThanhToan() : new java.sql.Timestamp(System.currentTimeMillis()));
                    psPay.executeUpdate();
                }
            }

            // 6. Tự động cấp mã bảo hành Laser tuần tự (BH000001...) nguyên tử trong transaction
            try {
                BaoHanhSanPhamDAO warrantyDAO = new BaoHanhSanPhamDAO();
                warrantyDAO.generateWarrantiesForOrder(conn, maDonHang, order.getMaNguoiDung());
            } catch (Exception exWarranty) {
                LOGGER.log(Level.WARNING, "Lỗi cấp mã bảo hành trong transaction: " + exWarranty.getMessage(), exWarranty);
            }

            conn.commit();
            return true;
        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (Exception ex) {
                    LOGGER.log(Level.SEVERE, "Loi rollback hoac query OrderDAO: " + ex.getMessage(), ex);
                }
            }
            LOGGER.log(Level.SEVERE, "Lỗi tạo đơn hàng trong transaction: " + e.getMessage(), e);
            return false;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (Exception e) {
                    LOGGER.log(Level.SEVERE, e.getMessage(), e);
                }
            }
        }
    }

    /**
     * Tạo đơn hàng dịch vụ căng cước đan vợt phát sinh công nợ cho khách hàng.
     * Tự động khởi tạo bản ghi THANH_TOAN ở trạng thái "Chưa thanh toán" để khách thanh toán qua Quản lý công nợ.
     */
    public int createStringingOrder(DonHang order) {
        if (order == null) return 0;
        String sqlDonHang = "INSERT INTO DON_HANG (MaNguoiDung, MaGiamGia, TongTien, DiaChiGiaoHang, SoDienThoaiNhan, GhiChu, PhuongThucThanhToan, TrangThaiThanhToan, TrangThaiDonHang, NgayDat) " +
                            "VALUES (?, NULL, ?, ?, ?, ?, ?, ?, ?, GETDATE())";
        String sqlPayment = "INSERT INTO THANH_TOAN (MaDonHang, MaGiaoDich, PhuongThucThanhToan, TrangThai, ThoiGianThanhToan) " +
                            "VALUES (?, ?, ?, ?, GETDATE())";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            if (conn == null) return 0;
            conn.setAutoCommit(false);

            int maDonHang = 0;
            try (PreparedStatement psDonHang = conn.prepareStatement(sqlDonHang, Statement.RETURN_GENERATED_KEYS)) {
                psDonHang.setInt(1, order.getMaNguoiDung());
                psDonHang.setBigDecimal(2, order.getTongTien() != null ? order.getTongTien() : BigDecimal.ZERO);
                psDonHang.setString(3, order.getDiaChiGiaoHang() != null ? order.getDiaChiGiaoHang() : "Nhận tại xưởng căng cước SMASH (BadmintonShop)");
                psDonHang.setString(4, order.getSoDienThoaiNhan() != null ? order.getSoDienThoaiNhan() : "");
                psDonHang.setString(5, order.getGhiChu() != null ? order.getGhiChu() : "Dịch vụ căng cước đan vợt");
                psDonHang.setString(6, order.getPhuongThucThanhToan() != null ? order.getPhuongThucThanhToan() : "Chuyển khoản QR");
                psDonHang.setString(7, "Chưa thanh toán");
                psDonHang.setString(8, "Chờ xử lý");

                int affected = psDonHang.executeUpdate();
                if (affected > 0) {
                    try (ResultSet rs = psDonHang.getGeneratedKeys()) {
                        if (rs.next()) {
                            maDonHang = rs.getInt(1);
                            order.setMaDonHang(maDonHang);
                        }
                    }
                }
            }

            if (maDonHang > 0) {
                try (PreparedStatement psPay = conn.prepareStatement(sqlPayment)) {
                    psPay.setInt(1, maDonHang);
                    psPay.setString(2, "CK_STR_" + maDonHang + "_" + System.currentTimeMillis());
                    psPay.setString(3, order.getPhuongThucThanhToan() != null ? order.getPhuongThucThanhToan() : "Chuyển khoản QR");
                    psPay.setString(4, "Chưa thanh toán");
                    psPay.executeUpdate();
                }
            }

            conn.commit();
            return maDonHang;
        } catch (Exception e) {
            if (conn != null) {
                try { conn.rollback(); } catch (Exception ignored) {}
            }
            LOGGER.log(Level.SEVERE, "Lỗi tạo đơn hàng căng cước: " + e.getMessage(), e);
            return 0;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (Exception ignored) {}
            }
        }
    }

    public List<DonHang> getOrdersByUserId(int userId) {
        List<DonHang> list = new ArrayList<>();
        String query = "SELECT MaDonHang, MaNguoiDung, MaGiamGia, TongTien, TrangThaiDonHang, NgayDat, " +
                       "DiaChiGiaoHang, SoDienThoaiNhan, GhiChu, LyDoHuy, PhuongThucThanhToan, TrangThaiThanhToan " +
                       "FROM DON_HANG WHERE MaNguoiDung = ? ORDER BY NgayDat DESC";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                DonHang dh = new DonHang();
                dh.setMaDonHang(rs.getInt("MaDonHang"));
                dh.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                dh.setMaGiamGia(rs.getInt("MaGiamGia"));
                dh.setTongTien(rs.getBigDecimal("TongTien"));
                dh.setTrangThaiDonHang(rs.getString("TrangThaiDonHang"));
                dh.setNgayDat(rs.getTimestamp("NgayDat"));
                dh.setDiaChiGiaoHang(rs.getString("DiaChiGiaoHang"));
                dh.setSoDienThoaiNhan(rs.getString("SoDienThoaiNhan"));
                dh.setGhiChu(rs.getString("GhiChu"));
                dh.setLyDoHuy(rs.getString("LyDoHuy"));
                try {
                    dh.setPhuongThucThanhToan(rs.getString("PhuongThucThanhToan"));
                } catch (Exception ignored) {
                }
                try {
                    dh.setTrangThaiThanhToan(rs.getString("TrangThaiThanhToan"));
                } catch (Exception ignored) {
                }
                list.add(dh);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    public DonHang getOrderById(int orderId) {
        String query = "SELECT MaDonHang, MaNguoiDung, MaGiamGia, TongTien, TrangThaiDonHang, NgayDat, " +
                       "DiaChiGiaoHang, SoDienThoaiNhan, GhiChu, LyDoHuy, PhuongThucThanhToan, TrangThaiThanhToan " +
                       "FROM DON_HANG WHERE MaDonHang = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                DonHang dh = new DonHang();
                dh.setMaDonHang(rs.getInt("MaDonHang"));
                dh.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                dh.setMaGiamGia(rs.getInt("MaGiamGia"));
                dh.setTongTien(rs.getBigDecimal("TongTien"));
                dh.setTrangThaiDonHang(rs.getString("TrangThaiDonHang"));
                dh.setNgayDat(rs.getTimestamp("NgayDat"));
                dh.setDiaChiGiaoHang(rs.getString("DiaChiGiaoHang"));
                dh.setSoDienThoaiNhan(rs.getString("SoDienThoaiNhan"));
                dh.setGhiChu(rs.getString("GhiChu"));
                dh.setLyDoHuy(rs.getString("LyDoHuy"));
                try {
                    dh.setPhuongThucThanhToan(rs.getString("PhuongThucThanhToan"));
                } catch (Exception ignored) {
                }
                try {
                    dh.setTrangThaiThanhToan(rs.getString("TrangThaiThanhToan"));
                } catch (Exception ignored) {
                }
                return dh;
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return null;
    }

    public List<ChiTietDonHang> getOrderDetails(int orderId) {
        List<ChiTietDonHang> list = new ArrayList<>();
        String query = "SELECT c.MaChiTietDonHang, c.MaDonHang, c.MaSanPham, c.SoLuong, c.GiaBan, " +
                "s.TenSanPham, s.ThuongHieu, " +
                "(SELECT TOP 1 DuongDanAnh FROM HINH_ANH_SAN_PHAM h WHERE h.MaSanPham = s.MaSanPham ORDER BY LaAnhChinh DESC, MaHinhAnh ASC) as AnhSanPham " +
                "FROM CHI_TIET_DON_HANG c " +
                "JOIN SAN_PHAM s ON c.MaSanPham = s.MaSanPham " +
                "WHERE c.MaDonHang = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ChiTietDonHang detail = new ChiTietDonHang();
                try {
                    detail.setMaChiTietDonHang(rs.getInt("MaChiTietDonHang"));
                } catch (Exception ignored) {
                }
                detail.setMaDonHang(rs.getInt("MaDonHang"));
                detail.setMaSanPham(rs.getInt("MaSanPham"));
                detail.setSoLuong(rs.getInt("SoLuong"));
                detail.setGiaBan(rs.getBigDecimal("GiaBan"));

                detail.setTenSanPham(rs.getString("TenSanPham"));
                detail.setThuongHieu(rs.getString("ThuongHieu"));
                String img = rs.getString("AnhSanPham");
                detail.setAnhSanPham(img != null ? img.trim() : "");

                list.add(detail);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    public boolean cancelOrder(int maDonHang, String reason) {
        String query = "UPDATE DON_HANG SET TrangThaiDonHang = N'Đã hủy', LyDoHuy = ? WHERE MaDonHang = ? AND TrangThaiDonHang != N'Hoàn thành' AND TrangThaiDonHang != N'Đã hủy'";
        return executeCancelOrderTransaction(maDonHang, reason, query);
    }

    /**
     * Khách hàng tự hủy đơn: Chỉ cho phép hủy khi đơn ở trạng thái "Chờ xác nhận"
     */
    public boolean cancelOrderByCustomer(int maDonHang, String reason) {
        String query = "UPDATE DON_HANG SET TrangThaiDonHang = N'Đã hủy', LyDoHuy = ? WHERE MaDonHang = ? AND (TrangThaiDonHang = N'Chờ xác nhận' OR TrangThaiDonHang = 'Pending')";
        return executeCancelOrderTransaction(maDonHang, reason, query);
    }

    private boolean executeCancelOrderTransaction(int maDonHang, String reason, String query) {
        String selectItems = "SELECT MaSanPham, SoLuong FROM CHI_TIET_DON_HANG WHERE MaDonHang = ?";
        String restock = "UPDATE SAN_PHAM SET SoLuongTon = SoLuongTon + ? WHERE MaSanPham = ?";
        String selectCoupon = "SELECT MaGiamGia FROM DON_HANG WHERE MaDonHang = ?";
        String rollbackCoupon = "UPDATE MA_GIAM_GIA SET SoLuongDung = SoLuongDung + 1 WHERE MaGiamGia = ?";
        String rejectPendingPayment = "UPDATE THANH_TOAN SET TrangThai = N'Từ chối' WHERE MaDonHang = ? AND TrangThai != N'Đã thanh toán'";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // 1. Kiểm tra và cập nhật trạng thái đơn hàng (Đảm bảo hủy duy nhất 1 lần)
            try (PreparedStatement ps = conn.prepareStatement(query)) {
                ps.setString(1, reason);
                ps.setInt(2, maDonHang);
                int updated = ps.executeUpdate();
                if (updated <= 0) {
                    conn.rollback();
                    return false;
                }
            }

            // 2. Hoàn lại tồn kho cho các sản phẩm trong đơn hàng (Restock đúng 1 lần)
            try (PreparedStatement psSelect = conn.prepareStatement(selectItems);
                 PreparedStatement psRestock = conn.prepareStatement(restock)) {
                psSelect.setInt(1, maDonHang);
                try (ResultSet rs = psSelect.executeQuery()) {
                    while (rs.next()) {
                        int maSp = rs.getInt("MaSanPham");
                        int soLuong = rs.getInt("SoLuong");
                        psRestock.setInt(1, soLuong);
                        psRestock.setInt(2, maSp);
                        psRestock.executeUpdate();
                    }
                }
            }

            // 3. Rollback coupon count nếu đơn có áp mã giảm giá
            try (PreparedStatement psSelectCoupon = conn.prepareStatement(selectCoupon)) {
                psSelectCoupon.setInt(1, maDonHang);
                try (ResultSet rsCoupon = psSelectCoupon.executeQuery()) {
                    if (rsCoupon.next()) {
                        int maGiamGia = rsCoupon.getInt("MaGiamGia");
                        if (!rsCoupon.wasNull() && maGiamGia > 0) {
                            try (PreparedStatement psRollback = conn.prepareStatement(rollbackCoupon)) {
                                psRollback.setInt(1, maGiamGia);
                                psRollback.executeUpdate();
                            }
                        }
                    }
                }
            }

            // 4. Từ chối các giao dịch thanh toán đang chờ duyệt cho đơn hàng bị hủy
            try (PreparedStatement psRejectPay = conn.prepareStatement(rejectPendingPayment)) {
                psRejectPay.setInt(1, maDonHang);
                psRejectPay.executeUpdate();
            }

            conn.commit();
            return true;
        } catch (Exception e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { LOGGER.log(Level.SEVERE, ex.getMessage(), ex); }
            }
            LOGGER.log(Level.SEVERE, "Lỗi hủy đơn hàng và hoàn tồn kho: " + e.getMessage(), e);
        } finally {
            if (conn != null) {
                try { conn.setAutoCommit(true); conn.close(); } catch (Exception ignored) {}
            }
        }
        return false;
    }

    /**
     * Lấy danh sách các đơn hàng còn công nợ cần thanh toán của khách hàng.
     * Điều kiện: không bị hủy và chưa thanh toán.
     */
    public List<DonHang> getUnpaidOrdersByUserId(int userId) {
        List<DonHang> list = new ArrayList<>();
        String query = "SELECT MaDonHang, MaNguoiDung, MaGiamGia, TongTien, TrangThaiDonHang, NgayDat, " +
                       "DiaChiGiaoHang, SoDienThoaiNhan, GhiChu, LyDoHuy, PhuongThucThanhToan, TrangThaiThanhToan " +
                       "FROM DON_HANG WHERE MaNguoiDung = ? " +
                       "AND TrangThaiDonHang NOT IN (N'Đã hủy', 'Cancelled', N'Da huy') " +
                       "AND (TrangThaiThanhToan IS NULL OR TrangThaiThanhToan != N'Đã thanh toán') " +
                       "ORDER BY NgayDat DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    DonHang dh = new DonHang();
                    dh.setMaDonHang(rs.getInt("MaDonHang"));
                    dh.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                    dh.setMaGiamGia(rs.getInt("MaGiamGia"));
                    dh.setTongTien(rs.getBigDecimal("TongTien"));
                    dh.setTrangThaiDonHang(rs.getString("TrangThaiDonHang"));
                    dh.setNgayDat(rs.getTimestamp("NgayDat"));
                    dh.setDiaChiGiaoHang(rs.getString("DiaChiGiaoHang"));
                    dh.setSoDienThoaiNhan(rs.getString("SoDienThoaiNhan"));
                    dh.setGhiChu(rs.getString("GhiChu"));
                    dh.setLyDoHuy(rs.getString("LyDoHuy"));
                    try { dh.setPhuongThucThanhToan(rs.getString("PhuongThucThanhToan")); } catch (Exception ignored) {}
                    try { dh.setTrangThaiThanhToan(rs.getString("TrangThaiThanhToan")); } catch (Exception ignored) {}
                    list.add(dh);
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi truy vấn công nợ khách hàng: " + e.getMessage(), e);
        }
        return list;
    }

    /**
     * Cập nhật trạng thái thanh toán của đơn hàng.
     */
    public boolean updatePaymentStatus(int orderId, String paymentStatus) {
        String query = "UPDATE DON_HANG SET TrangThaiThanhToan = ? WHERE MaDonHang = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, paymentStatus);
            ps.setInt(2, orderId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi cập nhật trạng thái thanh toán đơn hàng #" + orderId + ": " + e.getMessage(), e);
            return false;
        }
    }

    /**
     * Lấy tổng chi tiêu của các đơn hàng có trạng thái chính xác là 'Hoàn thành' của khách hàng.
     */
    public BigDecimal getTotalCompletedSpending(int userId) {
        String query = "SELECT COALESCE(SUM(TongTien), 0) FROM DON_HANG WHERE MaNguoiDung = ? AND TrangThaiDonHang = N'Hoàn thành'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    BigDecimal total = rs.getBigDecimal(1);
                    return total != null ? total : BigDecimal.ZERO;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi tính tổng chi tiêu hoàn thành user #" + userId + ": " + e.getMessage(), e);
        }
        return BigDecimal.ZERO;
    }

    /**
     * Lấy danh sách các đơn hàng đã thanh toán thành công của khách hàng.
     */
    public List<DonHang> getPaidOrdersByUserId(int userId) {
        List<DonHang> list = new ArrayList<>();
        String query = "SELECT MaDonHang, MaNguoiDung, MaGiamGia, TongTien, TrangThaiDonHang, NgayDat, " +
                       "DiaChiGiaoHang, SoDienThoaiNhan, GhiChu, LyDoHuy, PhuongThucThanhToan, TrangThaiThanhToan " +
                       "FROM DON_HANG WHERE MaNguoiDung = ? " +
                       "AND (TrangThaiThanhToan = N'Đã thanh toán' OR TrangThaiThanhToan = 'Paid' OR TrangThaiThanhToan = 'Completed') " +
                       "ORDER BY NgayDat DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    DonHang dh = new DonHang();
                    dh.setMaDonHang(rs.getInt("MaDonHang"));
                    dh.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                    dh.setMaGiamGia(rs.getInt("MaGiamGia"));
                    dh.setTongTien(rs.getBigDecimal("TongTien"));
                    dh.setTrangThaiDonHang(rs.getString("TrangThaiDonHang"));
                    dh.setNgayDat(rs.getTimestamp("NgayDat"));
                    dh.setDiaChiGiaoHang(rs.getString("DiaChiGiaoHang"));
                    dh.setSoDienThoaiNhan(rs.getString("SoDienThoaiNhan"));
                    dh.setGhiChu(rs.getString("GhiChu"));
                    dh.setLyDoHuy(rs.getString("LyDoHuy"));
                    try { dh.setPhuongThucThanhToan(rs.getString("PhuongThucThanhToan")); } catch (Exception ignored) {}
                    try { dh.setTrangThaiThanhToan(rs.getString("TrangThaiThanhToan")); } catch (Exception ignored) {}
                    list.add(dh);
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi truy vấn đơn hàng đã thanh toán user #" + userId + ": " + e.getMessage(), e);
        }
        return list;
    }

    /**
     * Lấy tổng tiền đã thanh toán của khách hàng.
     */
    public BigDecimal getTotalPaidByUserId(int userId) {
        String query = "SELECT COALESCE(SUM(TongTien), 0) FROM DON_HANG WHERE MaNguoiDung = ? " +
                       "AND (TrangThaiThanhToan = N'Đã thanh toán' OR TrangThaiThanhToan = 'Paid' OR TrangThaiThanhToan = 'Completed')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    BigDecimal total = rs.getBigDecimal(1);
                    return total != null ? total : BigDecimal.ZERO;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi tính tổng tiền đã thanh toán user #" + userId + ": " + e.getMessage(), e);
        }
        return BigDecimal.ZERO;
    }
}
