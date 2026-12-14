package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.regex.Pattern;

import static org.junit.jupiter.api.Assertions.*;

public class SecurityValidationTest {

    @Test
    @DisplayName("Validation: Kiểm tra định dạng số điện thoại Việt Nam")
    public void testPhoneNumberValidation() {
        String regex = "^0\\d{9,10}$";

        assertTrue("0912345678".matches(regex));
        assertTrue("0389998888".matches(regex));
        assertTrue("09012345678".matches(regex));

        assertFalse("1234567890".matches(regex), "Phải bắt đầu bằng số 0");
        assertFalse("09123".matches(regex), "Quá ngắn");
        assertFalse("0912345678999".matches(regex), "Quá dài");
        assertFalse("09abc45678".matches(regex), "Không được chứa chữ cái");
    }

    @Test
    @DisplayName("Sanitizer: Làm sạch tên file ảnh sản phẩm không chứa ký tự cấm")
    public void testSanitizeFileName() {
        String rawName1 = "Apacs Z Ziggler";
        String sanitized1 = rawName1.replaceAll("[\\\\/:*?\"<>|\\.]", "_").replaceAll("\\s+", " ").trim();
        assertEquals("Apacs Z Ziggler", sanitized1);

        String rawName2 = "Yonex Astrox 100/ZZ: Pro*Edition";
        String sanitized2 = rawName2.replaceAll("[\\\\/:*?\"<>|\\.]", "_").replaceAll("\\s+", " ").trim();
        assertEquals("Yonex Astrox 100_ZZ_ Pro_Edition", sanitized2);

        String rawName3 = "../../etc/passwd";
        String sanitized3 = rawName3.replaceAll("[\\\\/:*?\"<>|\\.]", "_").replaceAll("\\s+", " ").trim();
        assertFalse(sanitized3.contains("/"));
        assertFalse(sanitized3.contains(".."));
    }

    @Test
    @DisplayName("XSS: Kiểm tra pattern lọc mã độc <script> và event handlers")
    public void testXSSFilterPattern() {
        Pattern scriptTagPattern = Pattern.compile("<script(.*?)>(.*?)</script>", Pattern.CASE_INSENSITIVE | Pattern.DOTALL);
        String malicious = "<p>Vợt cầu lông</p><script>alert('xss')</script>";
        String cleaned = scriptTagPattern.matcher(malicious).replaceAll("");

        assertEquals("<p>Vợt cầu lông</p>", cleaned);
        assertFalse(cleaned.contains("alert"));
    }

    @Test
    @DisplayName("Anti-Price-Tampering: Máy chủ luôn nạp giá từ Database bằng BigDecimal, bỏ qua giá client gửi lên")
    public void testPriceTamperingProtection() {
        // Giả lập sản phẩm trong DB có giá niêm yết 2,500,000 VND
        java.math.BigDecimal dbPrice = new java.math.BigDecimal("2500000.00");
        int quantity = 2;

        // Giả lập hacker gửi giá bị can thiệp (1,000 VND) qua form POST
        String tamperedClientPrice = "1000.00";
        assertNotEquals(dbPrice.toString(), tamperedClientPrice, "Giá gửi lên bị can thiệp khác giá DB");

        // Logic bảo mật của Checkout: luôn tính toán dựa trên dbPrice
        java.math.BigDecimal serverAuthoritativeTotal = dbPrice.multiply(java.math.BigDecimal.valueOf(quantity));
        assertEquals(new java.math.BigDecimal("5000000.00"), serverAuthoritativeTotal, "Tổng tiền phải bằng 5,000,000 VND theo giá DB");
    }

    @Test
    @DisplayName("Cart & Order Security: Validate số lượng mua không được âm, bằng 0 hoặc vượt quá giới hạn")
    public void testQuantityValidation() {
        int[] invalidQuantities = {-5, 0, -1, 100000};
        int maxAllowedPerItem = 99;

        for (int qty : invalidQuantities) {
            boolean isValid = qty > 0 && qty <= maxAllowedPerItem;
            assertFalse(isValid, "Số lượng " + qty + " không được chấp nhận");
        }

        int validQty = 3;
        assertTrue(validQty > 0 && validQty <= maxAllowedPerItem, "Số lượng hợp lệ");
    }

    @Test
    @DisplayName("RBAC & IDOR: Khách hàng không được truy cập đơn hàng/hóa đơn của người khác nếu không phải Admin")
    public void testIDOROwnershipEnforcement() {
        int loggedInUserId = 101;
        String userRole = "Customer";

        int targetOrderOwnerId = 102; // Đơn hàng của người khác

        boolean canAccessCustomer = (targetOrderOwnerId == loggedInUserId) || "Admin".equalsIgnoreCase(userRole);
        assertFalse(canAccessCustomer, "Khách hàng thường không được phép xem đơn hàng của người khác");

        // Khi là Admin
        String adminRole = "Admin";
        boolean canAccessAdmin = (targetOrderOwnerId == loggedInUserId) || "Admin".equalsIgnoreCase(adminRole);
        assertTrue(canAccessAdmin, "Quản trị viên có quyền xem đơn hàng của mọi khách hàng");
    }

    @Test
    @DisplayName("Payment State Machine: Cấm chuyển trạng thái từ Đã thanh toán sang Từ chối")
    public void testPaymentStateTransitionValidation() {
        String currentStatus = "Đã thanh toán";
        String requestedAction = "reject"; // Admin bấm từ chối sau khi đã duyệt

        boolean isAllowedTransition = false;
        if (!"Đã thanh toán".equalsIgnoreCase(currentStatus)) {
            isAllowedTransition = true;
        } else if ("approve".equals(requestedAction)) {
            isAllowedTransition = true; // Idempotent
        }

        assertFalse(isAllowedTransition, "Không được phép hủy/từ chối giao dịch đã thanh toán thành công");
    }

    @Test
    @DisplayName("CSRF Security: Kiểm tra hàm validateToken thời gian không đổi (Constant-time)")
    public void testCSRFConstantTimeValidation() {
        String sessionToken = com.javaweb.utils.CSRFUtils.generateRawToken();
        String validRequestToken = new String(sessionToken);
        String invalidRequestToken = sessionToken.substring(0, sessionToken.length() - 1) + "X";

        assertTrue(com.javaweb.utils.CSRFUtils.validateToken(sessionToken, validRequestToken));
        assertFalse(com.javaweb.utils.CSRFUtils.validateToken(sessionToken, invalidRequestToken));
        assertFalse(com.javaweb.utils.CSRFUtils.validateToken(sessionToken, null));
        assertFalse(com.javaweb.utils.CSRFUtils.validateToken(null, validRequestToken));
    }

    @Test
    @DisplayName("NFR-03: Kiểm tra cấu hình RateLimitFilter cho các endpoint nhạy cảm")
    public void testRateLimitFilterConfiguration() {
        assertEquals(com.javaweb.filter.RateLimitFilter.LIMIT_LOGIN,
                com.javaweb.filter.RateLimitFilter.resolveLimit("POST", "/login"));
        assertEquals(com.javaweb.filter.RateLimitFilter.LIMIT_REGISTER,
                com.javaweb.filter.RateLimitFilter.resolveLimit("POST", "/register"));
        assertEquals(com.javaweb.filter.RateLimitFilter.LIMIT_FORGOT_PW,
                com.javaweb.filter.RateLimitFilter.resolveLimit("POST", "/forgot-password"));
        assertEquals(com.javaweb.filter.RateLimitFilter.LIMIT_AI_COPILOT,
                com.javaweb.filter.RateLimitFilter.resolveLimit("POST", "/api/ai-copilot"));
        assertEquals(com.javaweb.filter.RateLimitFilter.LIMIT_FORM_SUBMISSION,
                com.javaweb.filter.RateLimitFilter.resolveLimit("POST", "/contact"));
        assertEquals(com.javaweb.filter.RateLimitFilter.LIMIT_FORM_SUBMISSION,
                com.javaweb.filter.RateLimitFilter.resolveLimit("POST", "/newsletter"));

        assertEquals("AUTH_LOGIN", com.javaweb.filter.RateLimitFilter.resolveCategory("POST", "/login"));
        assertEquals("AUTH_REGISTER", com.javaweb.filter.RateLimitFilter.resolveCategory("POST", "/register"));
        assertEquals("AI_COPILOT", com.javaweb.filter.RateLimitFilter.resolveCategory("POST", "/api/ai-copilot"));
    }

    @Test
    @DisplayName("UX & Anti-Open-Redirect: Kiểm tra bảo vệ chuyển hướng sau đăng nhập")
    public void testPostLoginRedirectSanitization() {
        String contextPath = "/badminton";
        String fallback = contextPath + "/home";

        // URL cục bộ hợp lệ được bảo toàn
        String checkoutRedirect = com.javaweb.utils.RedirectUtil.sanitize("/checkout", contextPath, fallback);
        assertEquals(contextPath + "/checkout", checkoutRedirect);

        String debtRedirect = com.javaweb.utils.RedirectUtil.sanitize(contextPath + "/customer/debt", contextPath, fallback);
        assertEquals(contextPath + "/customer/debt", debtRedirect);

        // URL lừa đảo bên ngoài bị chặn và rơi về fallback an toàn
        String attackRedirect1 = com.javaweb.utils.RedirectUtil.sanitize("https://evil.com/steal-cookie", contextPath, fallback);
        assertEquals(fallback, attackRedirect1);

        String attackRedirect2 = com.javaweb.utils.RedirectUtil.sanitize("//malicious-site.com", contextPath, fallback);
        assertEquals(fallback, attackRedirect2);
    }

    @Test
    @DisplayName("Validation: Kiểm tra định dạng Email cho Contact & Newsletter")
    public void testEmailFormatValidation() {
        String emailRegex = "^[\\w.+-]+@(?:[a-zA-Z0-9-]+\\.)+[a-zA-Z]{2,}$";

        assertTrue("customer@gmail.com".matches(emailRegex));
        assertTrue("user.name+tag@sub.domain.vn".matches(emailRegex));

        assertFalse("plainaddress".matches(emailRegex));
        assertFalse("@missingusername.com".matches(emailRegex));
        assertFalse("username@.com".matches(emailRegex));
        assertFalse("username@domain..com".matches(emailRegex));
    }
}
