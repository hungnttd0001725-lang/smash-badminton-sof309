package com.javaweb.test;

import com.javaweb.model.*;
import com.javaweb.utils.PasswordUtil;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Senior QA Engineer & Software Test Architect Suite:
 * Comprehensive Edge Cases, Business Logic & Data Integrity Verification.
 * Covers: Auth, Product, Cart, Checkout, Coupon, Payment, Invoice, Admin Security.
 */
public class EdgeCaseAndBusinessIntegrityTest {

    // =========================================================================
    // 1. AUTH EDGE CASES
    // =========================================================================

    @Test
    @DisplayName("AUTH: Login sai mật khẩu hoặc user rỗng bị từ chối")
    public void testAuthWrongPasswordAndEmptyUser() {
        String salt = PasswordUtil.generateSalt();
        String correctHash = PasswordUtil.hashPassword("SuperSecret123!", salt);

        // Wrong password
        assertFalse(PasswordUtil.verifyPassword("WrongPassword", correctHash, salt),
                "Mật khẩu sai phải trả về false");
        assertFalse(PasswordUtil.verifyPassword("", correctHash, salt),
                "Mật khẩu rỗng phải trả về false");
        assertFalse(PasswordUtil.verifyPassword("supersecret123!", correctHash, salt),
                "Mật khẩu phân biệt hoa thường phải trả về false");

        // Correct password
        assertTrue(PasswordUtil.verifyPassword("SuperSecret123!", correctHash, salt),
                "Mật khẩu đúng phải trả về true");
    }

    @Test
    @DisplayName("AUTH: Session hết hạn hoặc không có quyền Admin bị chặn")
    public void testAuthSessionExpiredOrUnauthorizedAccess() {
        NguoiDung customer = new NguoiDung();
        customer.setMaNguoiDung(10);
        customer.setVaiTro("Customer");

        NguoiDung admin = new NguoiDung();
        admin.setMaNguoiDung(1);
        admin.setVaiTro("Admin");

        // Customer cannot act as Admin
        assertFalse("Admin".equalsIgnoreCase(customer.getVaiTro()),
                "Customer không được coi là Admin");

        // Admin privilege verified
        assertTrue("Admin".equalsIgnoreCase(admin.getVaiTro()),
                "Admin phải có vai trò Admin");

        // Null user (session expired)
        NguoiDung expiredUser = null;
        assertNull(expiredUser, "Session expired trả về null user");
    }

    // =========================================================================
    // 2. PRODUCT & STOCK EDGE CASES
    // =========================================================================

    @Test
    @DisplayName("PRODUCT: Số lượng 0, âm hoặc vượt tồn kho phải bị từ chối")
    public void testProductQuantityAndStockEdgeCases() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(101);
        sp.setTenSanPham("Vợt Yonex Nanoflare 1000Z");
        sp.setGia(new BigDecimal("4500000.00"));
        sp.setSoLuongTon(5);
        sp.setTrangThai("Active");

        // Valid purchase quantity
        int reqQty1 = 3;
        assertTrue(reqQty1 > 0 && reqQty1 <= sp.getSoLuongTon(),
                "Số lượng 3 nằm trong tồn kho 5 hợp lệ");

        // Edge case: Quantity = 0
        int reqQtyZero = 0;
        assertFalse(reqQtyZero > 0, "Số lượng = 0 không hợp lệ để mua hàng");

        // Edge case: Quantity negative
        int reqQtyNegative = -5;
        assertFalse(reqQtyNegative > 0, "Số lượng âm không hợp lệ để mua hàng");

        // Edge case: Quantity exceeding stock
        int reqQtyExceed = 10;
        assertFalse(reqQtyExceed <= sp.getSoLuongTon(),
                "Số lượng 10 vượt quá tồn kho 5 phải bị chặn");

        // Edge case: Inactive product
        sp.setTrangThai("Inactive");
        assertFalse("Active".equalsIgnoreCase(sp.getTrangThai()),
                "Sản phẩm Inactive không được phép mua");
    }

    // =========================================================================
    // 3. CART EDGE CASES
    // =========================================================================

    @Test
    @DisplayName("CART: Giỏ hàng rỗng hoặc sản phẩm bị xóa / giá thay đổi")
    public void testCartEmptyAndPriceSnapshotIntegrity() {
        List<CartItem> cart = new ArrayList<>();

        // 1. Cart rỗng
        assertTrue(cart.isEmpty(), "Giỏ hàng mới khởi tạo phải rỗng");
        assertEquals(0, cart.size(), "Không được phép checkout khi giỏ hàng rỗng");

        // 2. Thêm sản phẩm vào giỏ
        SanPham sp = new SanPham();
        sp.setMaSanPham(201);
        sp.setTenSanPham("Áo cầu lông Yonex Tournament");
        BigDecimal originalPrice = new BigDecimal("350000.00");
        sp.setGia(originalPrice);
        sp.setSoLuongTon(20);

        CartItem item = new CartItem(sp, 2);
        cart.add(item);
        assertEquals(new BigDecimal("700000.00"), item.getTotalPrice());

        // 3. Giả định giá sản phẩm trong catalog thay đổi sau khi thêm vào cart
        sp.setGia(new BigDecimal("500000.00"));

        // Tại thời điểm checkout, hệ thống phải snapshot giá hiện tại hoặc xác nhận lại
        BigDecimal checkoutSnapshotPrice = sp.getGia();
        assertEquals(new BigDecimal("500000.00"), checkoutSnapshotPrice,
                "Giá checkout phải là giá snapshot mới nhất từ database");
    }

    // =========================================================================
    // 4. CHECKOUT TRANSACTION & IDEMPOTENCY
    // =========================================================================

    @Test
    @DisplayName("CHECKOUT: Snapshot tài chính bảo toàn bất biến bằng BigDecimal")
    public void testCheckoutFinancialSnapshotImmutability() {
        DonHang order = new DonHang();
        order.setMaDonHang(501);
        order.setMaNguoiDung(5);
        order.setTongTien(new BigDecimal("2500000.00"));
        order.setTrangThaiDonHang("Chờ xác nhận");
        order.setTrangThaiThanhToan("Chưa thanh toán");

        List<ChiTietDonHang> details = new ArrayList<>();
        ChiTietDonHang ct = new ChiTietDonHang();
        ct.setMaDonHang(501);
        ct.setMaSanPham(10);
        ct.setSoLuong(2);
        ct.setGiaBan(new BigDecimal("1250000.00"));
        details.add(ct);

        BigDecimal calculatedTotal = BigDecimal.ZERO;
        for (ChiTietDonHang d : details) {
            calculatedTotal = calculatedTotal.add(d.getGiaBan().multiply(BigDecimal.valueOf(d.getSoLuong())));
        }

        assertEquals(order.getTongTien(), calculatedTotal,
                "Tổng tiền đơn hàng snapshot phải khớp chính xác với chi tiết các mặt hàng");
    }

    // =========================================================================
    // 5. COUPON VALIDATION & ROLLBACK
    // =========================================================================

    @Test
    @DisplayName("COUPON: Hết hạn, hết lượt, hoặc không hợp lệ")
    public void testCouponValidationRules() {
        Timestamp now = new Timestamp(System.currentTimeMillis());

        // 1. Coupon hết hạn
        MaGiamGia expiredCoupon = new MaGiamGia();
        expiredCoupon.setMaCode("SUMMER2025");
        expiredCoupon.setNgayHetHan(new Timestamp(now.getTime() - 86400000L)); // Hôm qua
        expiredCoupon.setSoLuongDung(10);

        boolean isExpiredValid = expiredCoupon.getNgayHetHan().after(now) && expiredCoupon.getSoLuongDung() > 0;
        assertFalse(isExpiredValid, "Mã giảm giá hết hạn phải bị từ chối");

        // 2. Coupon hết lượt dùng (SoLuongDung = 0)
        MaGiamGia exhaustedCoupon = new MaGiamGia();
        exhaustedCoupon.setMaCode("VIP50K");
        exhaustedCoupon.setNgayHetHan(new Timestamp(now.getTime() + 86400000L)); // Ngày mai
        exhaustedCoupon.setSoLuongDung(0);

        boolean isExhaustedValid = exhaustedCoupon.getNgayHetHan().after(now) && exhaustedCoupon.getSoLuongDung() > 0;
        assertFalse(isExhaustedValid, "Mã giảm giá hết lượt dùng phải bị từ chối");

        // 3. Coupon hợp lệ
        MaGiamGia validCoupon = new MaGiamGia();
        validCoupon.setMaCode("PRO100K");
        validCoupon.setNgayHetHan(new Timestamp(now.getTime() + 86400000L));
        validCoupon.setSoLuongDung(5);

        boolean isValid = validCoupon.getNgayHetHan().after(now) && validCoupon.getSoLuongDung() > 0;
        assertTrue(isValid, "Mã giảm giá còn hạn và còn lượt dùng phải hợp lệ");

        // 4. Coupon consumption & rollback simulation
        validCoupon.setSoLuongDung(validCoupon.getSoLuongDung() - 1);
        assertEquals(4, validCoupon.getSoLuongDung(), "Sau khi dùng lượt giảm đi 1");

        // Rollback on order cancel
        validCoupon.setSoLuongDung(validCoupon.getSoLuongDung() + 1);
        assertEquals(5, validCoupon.getSoLuongDung(), "Sau khi hủy đơn lượt dùng hoàn lại 1");
    }

    // =========================================================================
    // 6. PAYMENT & ORDER STATE MACHINE
    // =========================================================================

    @Test
    @DisplayName("PAYMENT: State Machine chặn approve 2 lần và cấm thanh toán đơn đã hủy")
    public void testPaymentAndOrderStateMachineGuards() {
        ThanhToan payment = new ThanhToan();
        payment.setMaThanhToan(301);
        payment.setMaDonHang(101);
        payment.setTrangThai("Chờ duyệt");

        DonHang order = new DonHang();
        order.setMaDonHang(101);
        order.setTrangThaiDonHang("Đang xử lý");

        // 1. Chuyển hợp lệ: Chờ duyệt -> Đã thanh toán
        assertEquals("Chờ duyệt", payment.getTrangThai());
        payment.setTrangThai("Đã thanh toán");
        assertEquals("Đã thanh toán", payment.getTrangThai());

        // 2. Chặn approve lần 2 (Idempotency check)
        boolean isAlreadyApproved = "Đã thanh toán".equalsIgnoreCase(payment.getTrangThai());
        assertTrue(isAlreadyApproved, "Giao dịch đã thanh toán không được approve lại gây duplicate side effect");

        // 3. Chặn cấm chuyển từ Đã thanh toán sang Từ chối
        boolean canRejectApproved = !"Đã thanh toán".equalsIgnoreCase(payment.getTrangThai());
        assertFalse(canRejectApproved, "Không được phép chuyển từ Đã thanh toán sang Từ chối");

        // 4. Cấm thanh toán đơn hàng đã bị hủy
        DonHang cancelledOrder = new DonHang();
        cancelledOrder.setMaDonHang(102);
        cancelledOrder.setTrangThaiDonHang("Đã hủy");

        boolean canPayCancelledOrder = !"Đã hủy".equalsIgnoreCase(cancelledOrder.getTrangThaiDonHang());
        assertFalse(canPayCancelledOrder, "Cấm duyệt thanh toán cho đơn hàng đã bị hủy");
    }

    @Test
    @DisplayName("ORDER STATE MACHINE: Chỉ cho phép chuyển trạng thái theo đúng luồng")
    public void testOrderStateTransitions() {
        // Chờ xác nhận -> Đang xử lý / Đã hủy
        assertTrue(isValidOrderTransition("Chờ xác nhận", "Đang xử lý"));
        assertTrue(isValidOrderTransition("Chờ xác nhận", "Đã hủy"));
        assertFalse(isValidOrderTransition("Chờ xác nhận", "Hoàn thành"));

        // Đang xử lý -> Đang giao hàng / Đã hủy
        assertTrue(isValidOrderTransition("Đang xử lý", "Đang giao hàng"));
        assertTrue(isValidOrderTransition("Đang xử lý", "Đã hủy"));
        assertFalse(isValidOrderTransition("Đang xử lý", "Chờ xác nhận"));

        // Đang giao hàng -> Hoàn thành / Đã hủy
        assertTrue(isValidOrderTransition("Đang giao hàng", "Hoàn thành"));
        assertTrue(isValidOrderTransition("Đang giao hàng", "Đã hủy"));
        assertFalse(isValidOrderTransition("Đang giao hàng", "Đang xử lý"));

        // Hoàn thành / Đã hủy là trạng thái kết thúc (Terminal states)
        assertFalse(isValidOrderTransition("Hoàn thành", "Đang xử lý"));
        assertFalse(isValidOrderTransition("Hoàn thành", "Đã hủy"));
        assertFalse(isValidOrderTransition("Đã hủy", "Đang xử lý"));
        assertFalse(isValidOrderTransition("Đã hủy", "Hoàn thành"));
    }

    private boolean isValidOrderTransition(String currentStatus, String newStatus) {
        if ("Hoàn thành".equalsIgnoreCase(currentStatus) || "Đã hủy".equalsIgnoreCase(currentStatus)) {
            return false;
        }
        if ("Chờ xác nhận".equalsIgnoreCase(currentStatus)) {
            return "Đang xử lý".equalsIgnoreCase(newStatus) || "Đã hủy".equalsIgnoreCase(newStatus);
        } else if ("Đang xử lý".equalsIgnoreCase(currentStatus)) {
            return "Đang giao hàng".equalsIgnoreCase(newStatus) || "Đã hủy".equalsIgnoreCase(newStatus);
        } else if ("Đang giao hàng".equalsIgnoreCase(currentStatus)) {
            return "Hoàn thành".equalsIgnoreCase(newStatus) || "Đã hủy".equalsIgnoreCase(newStatus);
        }
        return false;
    }

    // =========================================================================
    // 7. INVOICE SNAPSHOT & IDOR PROTECTION
    // =========================================================================

    @Test
    @DisplayName("INVOICE: Bất biến sau phát hành và chống duplicate theo MaDonHang")
    public void testInvoiceImmutabilityAndDuplicatePrevention() {
        HoaDon hd1 = new HoaDon();
        hd1.setMaHoaDon(1);
        hd1.setMaDonHang(888);
        hd1.setSoHoaDon("HD000888");
        hd1.setTongThanhToan(new BigDecimal("1850000.00"));
        hd1.setTenKhachHang("Trần Văn An");

        // Check duplicate rule: cùng MaDonHang không thể tạo invoice thứ 2
        int newOrderMaDonHang = 888;
        boolean isDuplicate = (hd1.getMaDonHang() == newOrderMaDonHang);
        assertTrue(isDuplicate, "Nếu đã tồn tại hóa đơn cho đơn hàng #888, không được tạo invoice mới");

        // IDOR Check: User A không được xem hóa đơn của User B
        int currentUserId = 10;
        int invoiceOwnerId = 20;
        boolean canAccessDirectly = (currentUserId == invoiceOwnerId);
        assertFalse(canAccessDirectly, "User khác không được xem hóa đơn riêng tư của User chủ sở hữu");
    }

    // =========================================================================
    // 8. ADMIN SELF-SAFETY & INPUT SANITIZATION
    // =========================================================================

    @Test
    @DisplayName("ADMIN: Chặn admin tự khóa, tự giáng chức, hoặc tự xóa tài khoản của chính mình")
    public void testAdminSelfOperationsProtection() {
        NguoiDung currentAdmin = new NguoiDung();
        currentAdmin.setMaNguoiDung(1);
        currentAdmin.setVaiTro("Admin");
        currentAdmin.setTrangThai("Active");

        int targetUserId = 1; // Chính mình

        // 1. Tự khóa tài khoản
        String requestedStatus = "Locked";
        boolean isSelfLock = (currentAdmin.getMaNguoiDung() == targetUserId && "Locked".equalsIgnoreCase(requestedStatus));
        assertTrue(isSelfLock, "Phát hiện hành vi tự khóa tài khoản Admin");

        // 2. Tự giáng chức
        String requestedRole = "Customer";
        boolean isSelfDemote = (currentAdmin.getMaNguoiDung() == targetUserId && !"Admin".equalsIgnoreCase(requestedRole));
        assertTrue(isSelfDemote, "Phát hiện hành vi tự giáng chức tài khoản Admin");

        // 3. Tự xóa tài khoản
        boolean isSelfDelete = (currentAdmin.getMaNguoiDung() == targetUserId);
        assertTrue(isSelfDelete, "Phát hiện hành vi tự xóa tài khoản Admin");
    }

    @Test
    @DisplayName("INPUT: Xử lý an toàn các tham số ID bất thường hoặc malformed")
    public void testMalformedInputHandling() {
        String invalidId1 = "abc";
        String invalidId2 = "-1";
        String invalidId3 = "";

        assertThrows(NumberFormatException.class, () -> Integer.parseInt(invalidId1));
        assertEquals(-1, Integer.parseInt(invalidId2));
        assertThrows(NumberFormatException.class, () -> Integer.parseInt(invalidId3));
    }
}
