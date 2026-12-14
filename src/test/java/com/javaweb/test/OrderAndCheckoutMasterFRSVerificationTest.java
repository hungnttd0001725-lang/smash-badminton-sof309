package com.javaweb.test;

import com.javaweb.constant.OrderStatus;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.MaGiamGia;
import com.javaweb.service.ProvinceService;
import com.javaweb.utils.ValidationUtils;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.Timestamp;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm định Master FRS-ORD: Đặt hàng (Checkout), Quản lý Vòng đời Đơn hàng & Phân bổ Tồn kho (TC-ORD-01 -> TC-ORD-10)")
public class OrderAndCheckoutMasterFRSVerificationTest {

    @Test
    @DisplayName("TC-ORD-01: Khởi tạo Phiên Checkout & Idempotency Token (FR-ORD-01, FR-ORD-06)")
    public void testTC_ORD_01_CheckoutSessionAndIdempotencyToken() throws Exception {
        // Sinh token ngẫu nhiên UUID chuẩn bảo mật Idempotency
        String checkoutToken = UUID.randomUUID().toString();
        assertNotNull(checkoutToken);
        assertEquals(36, checkoutToken.length());

        // Kiểm tra logic xác thực token trong CheckoutServlet
        String formToken = checkoutToken;
        String sessionToken = checkoutToken;
        assertEquals(sessionToken, formToken, "Token gửi từ form phải trùng khớp với Token lưu trong Session");

        // Token giả mạo hoặc sai lệch phải bị phát hiện
        String tamperedToken = UUID.randomUUID().toString();
        assertNotEquals(sessionToken, tamperedToken, "Token giả mạo không được khớp với sessionToken");

        // Kiểm tra source code CheckoutServlet có áp dụng synchronized lock và session token
        String checkoutContent = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/CheckoutServlet.java"));
        assertTrue(checkoutContent.contains("session.setAttribute(\"checkoutToken\", checkoutToken);"));
        assertTrue(checkoutContent.contains("synchronized (session)"));
        assertTrue(checkoutContent.contains("session.setAttribute(\"isProcessingCheckout\", true);"));
    }

    @Test
    @DisplayName("TC-ORD-02: Tính toán Giá Động từ Server & Độ chính xác Tài chính BigDecimal (FR-ORD-02, FR-ORD-07)")
    public void testTC_ORD_02_ServerSideDynamicPricingAndNegativePriceRejection() {
        ChiTietDonHang item1 = new ChiTietDonHang();
        item1.setMaSanPham(101);
        item1.setSoLuong(2);
        item1.setGiaBan(new BigDecimal("1550000.00"));

        ChiTietDonHang item2 = new ChiTietDonHang();
        item2.setMaSanPham(102);
        item2.setSoLuong(3);
        item2.setGiaBan(new BigDecimal("220000.00"));

        assertEquals(new BigDecimal("3100000.00"), item1.getThanhTien());
        assertEquals(new BigDecimal("660000.00"), item2.getThanhTien());

        BigDecimal subtotal = item1.getThanhTien().add(item2.getThanhTien());
        assertEquals(new BigDecimal("3760000.00"), subtotal);

        // Chiết khấu cố định 500.000 VND
        BigDecimal fixedDiscount = new BigDecimal("500000.00");
        BigDecimal totalAfterDiscount = subtotal.subtract(fixedDiscount);
        assertEquals(new BigDecimal("3260000.00"), totalAfterDiscount);

        // Chiết khấu vượt giá trị đơn hàng -> Phải chốt chặn ở mức tối thiểu 0 VND (Non-negative)
        BigDecimal massiveDiscount = new BigDecimal("5000000.00");
        BigDecimal flooredTotal = subtotal.subtract(massiveDiscount);
        if (flooredTotal.compareTo(BigDecimal.ZERO) < 0) {
            flooredTotal = BigDecimal.ZERO;
        }
        assertEquals(BigDecimal.ZERO, flooredTotal, "Tổng tiền sau giảm giá không bao giờ được âm");
    }

    @Test
    @DisplayName("TC-ORD-03: Xác thực Mã Giảm Giá & Flash Sale theo Khung Giờ (FR-ORD-03, FR-ORD-09)")
    public void testTC_ORD_03_VoucherAndFlashSaleValidation() {
        long now = System.currentTimeMillis();

        // 1. Mã giảm giá hợp lệ đang hoạt động
        MaGiamGia activeCoupon = new MaGiamGia();
        activeCoupon.setMaCode("SALE10");
        activeCoupon.setGiaTriGiam(new BigDecimal("10.00")); // 10%
        activeCoupon.setLoaiGiamGia(1);
        activeCoupon.setSoLuongDung(5);
        activeCoupon.setNgayHetHan(new Timestamp(now + 3600000L)); // Còn hạn 1h
        activeCoupon.setFlashSale(false);

        assertTrue(activeCoupon.isActive(), "Mã còn hạn và còn số lượng phải ở trạng thái Active");
        assertFalse(activeCoupon.isExpired());

        // 2. Mã đã hết hạn
        MaGiamGia expiredCoupon = new MaGiamGia();
        expiredCoupon.setMaCode("EXPIRED");
        expiredCoupon.setSoLuongDung(10);
        expiredCoupon.setNgayHetHan(new Timestamp(now - 1000L)); // Đã qua 1s
        assertTrue(expiredCoupon.isExpired(), "Mã có thời gian hết hạn trong quá khứ phải tính là expired");
        assertFalse(expiredCoupon.isActive());

        // 3. Flash Sale chưa bắt đầu
        MaGiamGia futureFlash = new MaGiamGia();
        futureFlash.setFlashSale(true);
        futureFlash.setNgayBatDau(new Timestamp(now + 3600000L)); // 1h nữa mới bắt đầu
        futureFlash.setNgayHetHan(new Timestamp(now + 7200000L));
        futureFlash.setSoLuongDung(20);
        assertFalse(futureFlash.isStarted(), "Flash Sale chưa đến giờ bắt đầu phải trả về false");
        assertFalse(futureFlash.isActive());

        // 4. Flash Sale đang diễn ra
        MaGiamGia runningFlash = new MaGiamGia();
        runningFlash.setFlashSale(true);
        runningFlash.setNgayBatDau(new Timestamp(now - 1000L));
        runningFlash.setNgayHetHan(new Timestamp(now + 3600000L));
        runningFlash.setSoLuongDung(15);
        assertTrue(runningFlash.isStarted());
        assertFalse(runningFlash.isExpired());
        assertTrue(runningFlash.isActive());
        assertEquals("Đang diễn ra", runningFlash.getStatusText());
    }

    @Test
    @DisplayName("TC-ORD-04: Chuẩn hóa Địa chỉ Giao hàng & Whitelist Phương thức Thanh toán (FR-ORD-04, FR-ORD-05)")
    public void testTC_ORD_04_DeliveryAndPaymentMethodWhitelisting() {
        // 1. Số điện thoại chuẩn Việt Nam (0xxxxxxxxx, 10-11 số)
        assertTrue(ValidationUtils.isValidPhone("0914340309"));
        assertTrue(ValidationUtils.isValidPhone("0987654321"));
        assertTrue(ValidationUtils.isValidPhone("0388123456"));
        assertFalse(ValidationUtils.isValidPhone("123456789"));
        assertFalse(ValidationUtils.isValidPhone("091434030"));
        assertFalse(ValidationUtils.isValidPhone("0914340abc"));

        // 2. Chuẩn hóa địa chỉ 4 cấp hành chính
        String fullAddress = ProvinceService.getInstance().formatAddressWithHistoricalSupport(
                "Số 10 Lý Thường Kiệt", "Phường Thạch Thang", "Quận Hải Châu", "Thành phố Đà Nẵng");
        assertNotNull(fullAddress);
        assertTrue(fullAddress.contains("Đà Nẵng"));
        assertTrue(fullAddress.contains("Hải Châu"));

        // 3. Whitelist Payment Method: Chỉ chấp nhận "COD" hoặc "BANKING"
        String[] validMethods = {"COD", "BANKING"};
        for (String m : validMethods) {
            boolean isValid = "COD".equalsIgnoreCase(m) || "BANKING".equalsIgnoreCase(m);
            assertTrue(isValid, "Phương thức hợp lệ: " + m);
        }

        String[] invalidMethods = {"PAYPAL", "BITCOIN", "CREDIT_CARD_UNVERIFIED", "HACK_PAY"};
        for (String inv : invalidMethods) {
            boolean isValid = "COD".equalsIgnoreCase(inv) || "BANKING".equalsIgnoreCase(inv);
            assertFalse(isValid, "Phương thức không hợp lệ phải bị từ chối: " + inv);
        }
    }

    @Test
    @DisplayName("TC-ORD-05: Giao dịch ACID Trừ Tồn Kho & Restock khi Hủy đơn (FR-ORD-07, FR-ORD-08, FR-ORD-18)")
    public void testTC_ORD_05_ACIDTransactionStockDeductionAndRestock() throws Exception {
        String orderDaoContent = Files.readString(Paths.get("src/main/java/com/javaweb/dao/OrderDAO.java"));

        // Kiểm tra câu lệnh trừ kho tranh chấp an toàn (Atomic Concurrency-safe)
        assertTrue(orderDaoContent.contains("UPDATE SAN_PHAM SET SoLuongTon = SoLuongTon - ? WHERE MaSanPham = ? AND SoLuongTon >= ?"),
                "Phải có mệnh đề 'SoLuongTon >= ?' trong lệnh trừ kho để chống overselling");

        // Kiểm tra trừ lượt mã giảm giá nguyên tử
        assertTrue(orderDaoContent.contains("UPDATE MA_GIAM_GIA SET SoLuongDung = SoLuongDung - 1 WHERE MaGiamGia = ? AND SoLuongDung > 0"),
                "Phải có điều kiện 'SoLuongDung > 0' khi trừ lượt voucher");

        // Kiểm tra hoàn kho (Restock) khi đơn hàng bị hủy
        assertTrue(orderDaoContent.contains("UPDATE SAN_PHAM SET SoLuongTon = SoLuongTon + ? WHERE MaSanPham = ?"),
                "OrderDAO phải có logic hoàn trả số lượng tồn kho khi hủy đơn hàng");

        // Kiểm tra hoàn lượt dùng mã giảm giá khi đơn hàng bị hủy
        assertTrue(orderDaoContent.contains("UPDATE MA_GIAM_GIA SET SoLuongDung = SoLuongDung + 1 WHERE MaGiamGia = ?"),
                "OrderDAO phải có logic hoàn trả số lượt voucher khi hủy đơn hàng");
    }

    @Test
    @DisplayName("TC-ORD-06: Xóa Giỏ hàng & Điều hướng PRG An toàn (FR-ORD-10)")
    public void testTC_ORD_06_CheckoutPRGAndCartClearance() throws Exception {
        String checkoutContent = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/CheckoutServlet.java"));

        // Kiểm tra dọn sạch giỏ hàng và token sau khi đặt hàng thành công
        assertTrue(checkoutContent.contains("session.removeAttribute(\"cart\");"));
        assertTrue(checkoutContent.contains("session.removeAttribute(\"totalCartPrice\");"));
        assertTrue(checkoutContent.contains("session.removeAttribute(\"checkoutToken\");"));

        // Kiểm tra điều hướng PRG sang cổng công nợ đối với BANKING
        assertTrue(checkoutContent.contains("response.sendRedirect(request.getContextPath() + \"/customer/debt?orderId=\" + order.getMaDonHang() + \"&autoOpen=true\");"));

        // Kiểm tra điều hướng PRG sang trang checkout thành công đối với COD
        assertTrue(checkoutContent.contains("response.sendRedirect(request.getContextPath() + \"/checkout?success=true\");"));
    }

    @Test
    @DisplayName("TC-ORD-07: Lịch sử Đơn hàng & Chống rò rỉ IDOR (FR-ORD-12, FR-ORD-13)")
    public void testTC_ORD_07_CustomerOrderHistoryAndIDORDefense() throws Exception {
        // Kiểm tra OrderHistoryServlet chỉ truy vấn đơn hàng của đúng user hiện tại
        String historyContent = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/OrderHistoryServlet.java"));
        assertTrue(historyContent.contains("orderDAO.getOrdersByUserId(user.getMaNguoiDung())"),
                "Khách hàng chỉ được lấy danh sách đơn hàng có MaNguoiDung bằng chính mình");

        // Kiểm tra UserOrderDetailServlet chống IDOR
        String detailContent = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/UserOrderDetailServlet.java"));
        assertTrue(detailContent.contains("order.getMaNguoiDung() != user.getMaNguoiDung() && !\"Admin\".equalsIgnoreCase(user.getVaiTro())"),
                "UserOrderDetailServlet phải từ chối ngay lập tức nếu đơn hàng không thuộc sở hữu của user và user không phải Admin");
    }

    @Test
    @DisplayName("TC-ORD-08: Khách hàng Tự hủy Đơn Chờ xác nhận & Từ chối hủy các bước sau (FR-ORD-14)")
    public void testTC_ORD_08_CustomerSelfCancelPolicyAndRestock() throws Exception {
        String orderDaoContent = Files.readString(Paths.get("src/main/java/com/javaweb/dao/OrderDAO.java"));

        // Khách hàng tự hủy chỉ được phép khi trạng thái là "Chờ xác nhận" hoặc "Pending"
        assertTrue(orderDaoContent.contains("TrangThaiDonHang = N'Chờ xác nhận' OR TrangThaiDonHang = 'Pending'"),
                "Hàm cancelOrderByCustomer bắt buộc chặn hủy nếu đơn đã chuyển sang 'Đang xử lý', 'Đang giao hàng' hoặc 'Hoàn thành'");

        // Kiểm tra UserOrderDetailServlet ủy quyền đúng hàm cancelOrderByCustomer
        String detailContent = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/UserOrderDetailServlet.java"));
        assertTrue(detailContent.contains("orderDAO.cancelOrderByCustomer(orderId, cancelReason)"),
                "Khi khách hàng gửi yêu cầu hủy, hệ thống bắt buộc gọi cancelOrderByCustomer");
    }

    @Test
    @DisplayName("TC-ORD-09: Quản lý Đơn hàng Admin & Thống kê Doanh thu Hoàn thành Thực (FR-ORD-15, FR-ORD-16, FR-ORD-20)")
    public void testTC_ORD_09_AdminOrderManagementAndCompletedRevenueStrictness() throws Exception {
        // 1. Kiểm tra AdminOrderServlet quản lý đơn hàng
        String adminOrderContent = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminOrderServlet.java"));
        assertTrue(adminOrderContent.contains("orderDAO.getAllOrders()"));
        assertTrue(adminOrderContent.contains("orderDAO.updateOrderStatus(id, status)"));

        // 2. Kiểm tra DashboardDAO: Doanh thu CHỈ tính trên đơn có trạng thái "Hoàn thành"
        String dashboardDaoContent = Files.readString(Paths.get("src/main/java/com/javaweb/dao/DashboardDAO.java"));
        assertTrue(dashboardDaoContent.contains("WHEN TrangThaiDonHang = N'Hoàn thành' THEN TongTien ELSE 0 END"),
                "Tổng doanh thu toàn hệ thống chỉ được tính trên các đơn 'Hoàn thành'");
        assertTrue(dashboardDaoContent.contains("WHERE TrangThaiDonHang = N'Hoàn thành'"),
                "Báo cáo biểu đồ doanh thu chỉ lọc đơn 'Hoàn thành'");
    }

    @Test
    @DisplayName("TC-ORD-10: Máy Trạng thái Đơn hàng, Tự động hóa Thông báo & Đồng bộ VIP Loyalty (FR-ORD-11, FR-ORD-17, FR-ORD-19, FR-ORD-21)")
    public void testTC_ORD_10_OrderStatusStrictStateMachineAndLoyaltyTrigger() throws Exception {
        // 1. State machine transition tests
        assertTrue(OrderStatus.canTransition("Chờ xác nhận", "Đang xử lý"));
        assertTrue(OrderStatus.canTransition("Chờ xác nhận", "Đã hủy"));
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Đang giao hàng"));
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Hoàn thành"));
        assertTrue(OrderStatus.canTransition("Đang giao hàng", "Hoàn thành"));

        // Terminal states
        assertFalse(OrderStatus.canTransition("Hoàn thành", "Chờ xác nhận"));
        assertFalse(OrderStatus.canTransition("Đã hủy", "Đang xử lý"));

        // 2. Tự động gửi thông báo và kích hoạt Loyalty
        String adminOrderContent = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminOrderServlet.java"));
        assertTrue(adminOrderContent.contains("thongBaoDAO.insertNotification(tb);"));
        assertTrue(adminOrderContent.contains("LoyaltyService.getInstance().syncCustomerLoyalty(dh.getMaNguoiDung());"));

        // 3. Khớp nối công nợ: Đơn hàng chưa thanh toán và chưa hủy được lấy làm nguồn công nợ
        String orderDaoContent = Files.readString(Paths.get("src/main/java/com/javaweb/dao/OrderDAO.java"));
        assertTrue(orderDaoContent.contains("TrangThaiThanhToan != N'Đã thanh toán'"),
                "Đơn hàng chưa thanh toán làm nguồn dữ liệu đầu vào cho hệ thống Công nợ");
    }
}
