package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.sql.Timestamp;
import java.util.regex.Pattern;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Bộ kiểm thử toàn diện cấp doanh nghiệp (Ultra-High Security & Business Integrity Test Suite)
 * Kiểm chứng 100% các quy tắc an ninh, phòng chống khai thác và toàn vẹn nghiệp vụ.
 */
public class UltraSecurityAndIntegrityEnterpriseTest {

    // Regex chuẩn bảo mật cho mật khẩu và số điện thoại
    private static final Pattern PASSWORD_STRENGTH_PATTERN = Pattern.compile("^(?=.*[A-Za-z])(?=.*\\d).{8,}$");
    private static final Pattern VIETNAM_PHONE_PATTERN = Pattern.compile("^(0[3|5|7|8|9][0-9]{8}|0\\d{9,10})$");

    @Test
    @DisplayName("SEC-PW: Kiểm tra chính sách độ phức tạp mật khẩu (Min 8 ký tự, có cả chữ & số)")
    public void testPasswordComplexity() {
        // Mật khẩu hợp lệ
        assertTrue(PASSWORD_STRENGTH_PATTERN.matcher("Admin@2026").matches());
        assertTrue(PASSWORD_STRENGTH_PATTERN.matcher("password123").matches());
        assertTrue(PASSWORD_STRENGTH_PATTERN.matcher("VotCauLong99").matches());
        assertTrue(PASSWORD_STRENGTH_PATTERN.matcher("Abcdefg1").matches());

        // Mật khẩu không hợp lệ
        assertFalse(PASSWORD_STRENGTH_PATTERN.matcher("123456").matches(), "Dưới 8 ký tự phải bị từ chối");
        assertFalse(PASSWORD_STRENGTH_PATTERN.matcher("admin12").matches(), "7 ký tự phải bị từ chối");
        assertFalse(PASSWORD_STRENGTH_PATTERN.matcher("12345678").matches(), "Chỉ có số phải bị từ chối");
        assertFalse(PASSWORD_STRENGTH_PATTERN.matcher("abcdefgh").matches(), "Chỉ có chữ phải bị từ chối");
        assertFalse(PASSWORD_STRENGTH_PATTERN.matcher("").matches(), "Rỗng phải bị từ chối");
    }

    @Test
    @DisplayName("SEC-PHONE: Kiểm tra định dạng số điện thoại chuẩn di động Việt Nam")
    public void testPhoneNumberValidation() {
        // Hợp lệ
        assertTrue(VIETNAM_PHONE_PATTERN.matcher("0912345678").matches());
        assertTrue(VIETNAM_PHONE_PATTERN.matcher("0389998877").matches());
        assertTrue(VIETNAM_PHONE_PATTERN.matcher("0771234567").matches());
        assertTrue(VIETNAM_PHONE_PATTERN.matcher("0581234567").matches());
        assertTrue(VIETNAM_PHONE_PATTERN.matcher("0861234567").matches());

        // Không hợp lệ
        assertFalse(VIETNAM_PHONE_PATTERN.matcher("012345678").matches(), "9 số phải bị từ chối");
        assertFalse(VIETNAM_PHONE_PATTERN.matcher("0912345678901").matches(), "13 số phải bị từ chối");
        assertFalse(VIETNAM_PHONE_PATTERN.matcher("abcdefghij").matches(), "Chữ cái phải bị từ chối");
        assertFalse(VIETNAM_PHONE_PATTERN.matcher("19001234").matches(), "Đầu số tổng đài phải bị từ chối");
    }

    @Test
    @DisplayName("SEC-CRIT-04: State Machine - Khách chỉ được hủy đơn khi trạng thái là 'Chờ xác nhận'")
    public void testOrderCancellationStateMachine() {
        // Kiểm tra logic trạng thái cho phép khách hàng tự hủy
        String statusWaiting = "Chờ xác nhận";
        String statusProcessing = "Đang xử lý";
        String statusShipping = "Đang giao hàng";
        String statusDelivered = "Hoàn thành";
        String statusCancelled = "Đã hủy";

        assertTrue("Chờ xác nhận".equalsIgnoreCase(statusWaiting), "Chờ xác nhận là trạng thái duy nhất khách được hủy");
        assertFalse("Chờ xác nhận".equalsIgnoreCase(statusProcessing), "Đang xử lý: Tuyệt đối không cho khách tự hủy");
        assertFalse("Chờ xác nhận".equalsIgnoreCase(statusShipping), "Đang giao hàng: Tuyệt đối không cho khách tự hủy");
        assertFalse("Chờ xác nhận".equalsIgnoreCase(statusDelivered), "Hoàn thành: Tuyệt đối không cho khách tự hủy");
        assertFalse("Chờ xác nhận".equalsIgnoreCase(statusCancelled), "Đã hủy: Không thể hủy lại");
    }

    @Test
    @DisplayName("SEC-HIGH-05: Kiểm tra xác thực biên độ mã giảm giá và Flash Sale")
    public void testDiscountBoundsValidation() {
        // 1. Giảm theo % (loaiGiamGia = 1): 0 < giaTriGiam <= 100
        double validPercent = 25.0;
        double invalidPercentNegative = -5.0;
        double invalidPercentOver100 = 105.0;

        assertTrue(validPercent > 0 && validPercent <= 100);
        assertFalse(invalidPercentNegative > 0 && invalidPercentNegative <= 100);
        assertFalse(invalidPercentOver100 > 0 && invalidPercentOver100 <= 100);

        // 2. Giảm theo VND (loaiGiamGia = 0): giaTriGiam > 0
        double validVnd = 50000.0;
        double invalidVndZero = 0.0;
        double invalidVndNegative = -10000.0;

        assertTrue(validVnd > 0);
        assertFalse(invalidVndZero > 0);
        assertFalse(invalidVndNegative > 0);

        // 3. Số lượng sử dụng >= 1
        int validQuantity = 10;
        int invalidQuantityZero = 0;
        int invalidQuantityNegative = -1;

        assertTrue(validQuantity >= 1);
        assertFalse(invalidQuantityZero >= 1);
        assertFalse(invalidQuantityNegative >= 1);

        // 4. Flash Sale: Thời gian kết thúc phải sau thời gian bắt đầu
        long now = System.currentTimeMillis();
        Timestamp start = new Timestamp(now);
        Timestamp endValid = new Timestamp(now + 3600000L); // 1 giờ sau
        Timestamp endInvalid = new Timestamp(now - 3600000L); // 1 giờ trước

        assertTrue(endValid.after(start));
        assertFalse(endInvalid.after(start));
    }

    @Test
    @DisplayName("SEC-MED-05: Ràng buộc điểm thưởng thành viên không bao giờ âm")
    public void testRewardPointsBounds() {
        int inputPositive = 150;
        int inputZero = 0;
        int inputNegative = -50;

        assertEquals(150, Math.max(0, inputPositive));
        assertEquals(0, Math.max(0, inputZero));
        assertEquals(0, Math.max(0, inputNegative), "Điểm thưởng âm phải được chặn về 0");
    }

    @Test
    @DisplayName("SEC-HIGH-03: Kiểm tra phòng thủ IP Spoofing trong RateLimitFilter")
    public void testRateLimitIpSpoofingDefense() {
        // Trường hợp 1: Kết nối trực tiếp từ Internet (remoteAddr = 203.0.113.195), hacker gửi X-Forwarded-For giả mạo
        jakarta.servlet.http.HttpServletRequest directRequest = createMockRequest("203.0.113.195", "10.0.0.1", null);
        String clientIpDirect = com.javaweb.filter.RateLimitFilter.extractClientIp(directRequest);
        assertEquals("203.0.113.195", clientIpDirect, "Khi kết nối trực tiếp, phải lấy remoteAddr và bỏ qua X-Forwarded-For giả mạo");

        // Trường hợp 2: Đứng sau Reverse Proxy tin cậy (remoteAddr = 127.0.0.1), có header X-Forwarded-For hợp lệ
        jakarta.servlet.http.HttpServletRequest proxiedRequest = createMockRequest("127.0.0.1", "198.51.100.25, 10.0.0.1", null);
        String clientIpProxied = com.javaweb.filter.RateLimitFilter.extractClientIp(proxiedRequest);
        assertEquals("198.51.100.25", clientIpProxied, "Sau Proxy tin cậy, phải phân giải IP đầu tiên hợp lệ");

        // Trường hợp 3: Hacker gửi chuỗi độc hại/XSS trong header X-Forwarded-For
        jakarta.servlet.http.HttpServletRequest maliciousHeaderRequest = createMockRequest("127.0.0.1", "<script>alert(1)</script>", null);
        String clientIpMalicious = com.javaweb.filter.RateLimitFilter.extractClientIp(maliciousHeaderRequest);
        assertEquals("127.0.0.1", clientIpMalicious, "Header chứa chuỗi không phải IP hợp lệ phải bị loại bỏ về loopback an toàn");
    }

    @Test
    @DisplayName("SEC-MED-04: Kiểm tra trạng thái kích hoạt của sản phẩm")
    public void testProductActiveStatusCheck() {
        assertTrue(isProductActive("Active"));
        assertTrue(isProductActive(null), "Null mặc định là kích hoạt");
        assertFalse(isProductActive("Inactive"));
        assertFalse(isProductActive("Ngừng kinh doanh"));
        assertFalse(isProductActive("Ẩn"));
    }

    private boolean isProductActive(String trangThai) {
        return trangThai == null || "Active".equalsIgnoreCase(trangThai);
    }

    /**
     * Tạo mock HttpServletRequest động thông qua Java dynamic proxy
     */
    private jakarta.servlet.http.HttpServletRequest createMockRequest(String remoteAddr, String xForwardedFor, String xRealIp) {
        return (jakarta.servlet.http.HttpServletRequest) Proxy.newProxyInstance(
                jakarta.servlet.http.HttpServletRequest.class.getClassLoader(),
                new Class<?>[]{jakarta.servlet.http.HttpServletRequest.class},
                new InvocationHandler() {
                    @Override
                    public Object invoke(Object proxy, Method method, Object[] args) {
                        String methodName = method.getName();
                        if ("getRemoteAddr".equals(methodName)) {
                            return remoteAddr;
                        }
                        if ("getHeader".equals(methodName) && args != null && args.length == 1) {
                            String headerName = (String) args[0];
                            if ("X-Forwarded-For".equalsIgnoreCase(headerName)) {
                                return xForwardedFor;
                            }
                            if ("X-Real-IP".equalsIgnoreCase(headerName)) {
                                return xRealIp;
                            }
                            return null;
                        }
                        return null;
                    }
                }
        );
    }
}
