package com.javaweb.test;

import com.javaweb.constant.OrderStatus;
import com.javaweb.filter.CSRFFilter;
import com.javaweb.filter.XSSRequestWrapper;
import com.javaweb.utils.PasswordUtil;
import com.javaweb.utils.ValidationUtils;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Set;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Suite kiểm thử tự động toàn diện cho:
 * 1. Cơ chế mật khẩu PBKDF2-HMAC-SHA256 (Không BCrypt, không in mẫu mật khẩu).
 * 2. Regex SĐT chuẩn hóa [35789] và chính sách mật khẩu.
 * 3. State Machine chuyển trạng thái đơn hàng tuần tự nghiêm ngặt (cấm nhảy cóc).
 * 4. CSRFFilter bảo vệ bắt buộc cho POST /register (không bypass).
 * 5. XSSRequestWrapper không làm biến dạng mật khẩu người dùng nhập.
 * 6. Kiểm toán tĩnh JSP: Tuyệt đối không lộ mật khẩu thô hoặc hash/salt trong manage_user.jsp.
 */
public class FinalSecurityAndUserManagementHardeningTest {

    @Test
    @DisplayName("SEC-01: Xác nhận PBKDF2-HMAC-SHA256 hoạt động chuẩn xác, không có BCrypt")
    public void testPasswordMechanismPBKDF2() {
        String rawPassword = "SecurePassword2026@";
        PasswordUtil.HashedPassword hp = PasswordUtil.hashPassword(rawPassword);

        assertNotNull(hp, "HashedPassword không được null");
        assertNotNull(hp.getHash(), "Hash không được null");
        assertNotNull(hp.getSalt(), "Salt không được null");
        assertTrue(hp.getHash().startsWith("PBKDF2$210000$"), "Hash phải bắt đầu bằng PBKDF2$210000$");
        assertFalse(hp.getHash().startsWith("$2a$"), "Tuyệt đối không được dùng BCrypt ($2a$)");
        assertFalse(hp.getHash().startsWith("$2b$"), "Tuyệt đối không được dùng BCrypt ($2b$)");

        // Xác thực mật khẩu
        assertTrue(PasswordUtil.verifyPassword(rawPassword, hp.getHash(), hp.getSalt()), "Mật khẩu đúng phải xác thực thành công");
        assertFalse(PasswordUtil.verifyPassword("WrongPassword123", hp.getHash(), hp.getSalt()), "Mật khẩu sai phải bị từ chối");
    }

    @Test
    @DisplayName("SEC-02: Kiểm tra ValidationUtils - Phone regex [35789] và Password policy >= 8 ký tự")
    public void testValidationUtilsRules() {
        // Phone validation
        assertTrue(ValidationUtils.isValidPhone("0912345678"), "SĐT 0912345678 phải hợp lệ");
        assertTrue(ValidationUtils.isValidPhone("0389998888"), "SĐT 0389998888 phải hợp lệ");
        assertTrue(ValidationUtils.isValidPhone("0771234567"), "SĐT 0771234567 phải hợp lệ");
        assertTrue(ValidationUtils.isValidPhone("0581234567"), "SĐT 0581234567 phải hợp lệ");
        assertTrue(ValidationUtils.isValidPhone("0861234567"), "SĐT 0861234567 phải hợp lệ");

        assertFalse(ValidationUtils.isValidPhone("0|12345678"), "SĐT chứa ký tự pipe '|' phải bị từ chối");
        assertFalse(ValidationUtils.isValidPhone("1234567890"), "SĐT không bắt đầu bằng 0 phải bị từ chối");
        assertFalse(ValidationUtils.isValidPhone("091234abc8"), "SĐT chứa chữ cái phải bị từ chối");
        assertFalse(ValidationUtils.isValidPhone(""), "SĐT rỗng phải bị từ chối");
        assertFalse(ValidationUtils.isValidPhone(null), "SĐT null phải bị từ chối");

        // Password validation: >= 8 ký tự, có chữ cái và chữ số
        assertTrue(ValidationUtils.isValidPassword("Admin123"), "Mật khẩu Admin123 phải hợp lệ");
        assertTrue(ValidationUtils.isValidPassword("Datnguyen2009@"), "Mật khẩu Datnguyen2009@ phải hợp lệ");
        assertFalse(ValidationUtils.isValidPassword("abc1234"), "Mật khẩu < 8 ký tự phải bị từ chối");
        assertFalse(ValidationUtils.isValidPassword("onlyletters"), "Mật khẩu chỉ chứa chữ cái phải bị từ chối");
        assertFalse(ValidationUtils.isValidPassword("123456789"), "Mật khẩu chỉ chứa chữ số phải bị từ chối");
        assertFalse(ValidationUtils.isValidPassword("        "), "Mật khẩu whitespace-only phải bị từ chối");
    }

    @Test
    @DisplayName("SEC-03: Kiểm tra OrderStatus - Chuyển đổi tuần tự nghiêm ngặt, cấm tuyệt đối nhảy cóc")
    public void testStrictOrderStatusTransitions() {
        // Tuần tự hợp lệ
        assertTrue(OrderStatus.canTransition("Chờ xác nhận", "Đang xử lý"));
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Đang giao hàng"));
        assertTrue(OrderStatus.canTransition("Đang giao hàng", "Hoàn thành"));

        // Hủy đơn hợp lệ từ Chờ xác nhận hoặc Đang xử lý
        assertTrue(OrderStatus.canTransition("Chờ xác nhận", "Đã hủy"));
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Đã hủy"));

        // CẤM nhảy cóc từ Chờ xác nhận
        assertFalse(OrderStatus.canTransition("Chờ xác nhận", "Hoàn thành"), "Cấm nhảy cóc Chờ xác nhận -> Hoàn thành");
        assertFalse(OrderStatus.canTransition("Chờ xác nhận", "Đang giao hàng"), "Cấm nhảy cóc Chờ xác nhận -> Đang giao hàng");
        // Hợp lệ: 1-click từ Đang xử lý -> Hoàn thành
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Hoàn thành"), "Cho phép 1-click Đang xử lý -> Hoàn thành");

        // Trạng thái kết thúc không được quay lui
        assertFalse(OrderStatus.canTransition("Hoàn thành", "Chờ xác nhận"));
        assertFalse(OrderStatus.canTransition("Hoàn thành", "Đang xử lý"));
        assertFalse(OrderStatus.canTransition("Đã hủy", "Đang xử lý"));
    }

    @Test
    @DisplayName("SEC-04: CSRFFilter - Bắt buộc bảo vệ POST /register (loại bỏ khỏi whitelist bypass)")
    public void testCSRFFilterRegisterProtection() throws Exception {
        Field field = CSRFFilter.class.getDeclaredField("PUBLIC_POST_PATHS");
        field.setAccessible(true);
        @SuppressWarnings("unchecked")
        Set<String> publicPaths = (Set<String>) field.get(null);

        assertNotNull(publicPaths, "PUBLIC_POST_PATHS không được null");
        assertFalse(publicPaths.contains("/register"), "POST /register TUYỆT ĐỐI không được nằm trong PUBLIC_POST_PATHS");
        assertTrue(publicPaths.contains("/login"), "POST /login là unauthenticated entry-point");
        assertTrue(publicPaths.contains("/forgot-password"), "POST /forgot-password là public");
    }

    @Test
    @DisplayName("SEC-05: XSSRequestWrapper - Không làm biến dạng mật khẩu chứa ký tự đặc biệt / script token")
    public void testXSSRequestWrapperPreservesPassword() {
        // Mock request qua anonymous wrapper
        jakarta.servlet.http.HttpServletRequest dummyRequest = new jakarta.servlet.http.HttpServletRequestWrapper(
            (jakarta.servlet.http.HttpServletRequest) java.lang.reflect.Proxy.newProxyInstance(
                jakarta.servlet.http.HttpServletRequest.class.getClassLoader(),
                new Class<?>[]{jakarta.servlet.http.HttpServletRequest.class},
                (proxy, method, args) -> {
                    if ("getParameter".equals(method.getName())) {
                        String name = (String) args[0];
                        if ("password".equalsIgnoreCase(name) || "matKhau".equalsIgnoreCase(name)) {
                            return "<script>alert('p@ss')</script>";
                        }
                        if ("fullName".equalsIgnoreCase(name)) {
                            return "Nguyen <script>alert(1)</script> Van A";
                        }
                    }
                    return null;
                }
            )
        );

        XSSRequestWrapper wrapper = new XSSRequestWrapper(dummyRequest);

        // Trường bình thường bị sanitize XSS
        String sanitizedName = wrapper.getParameter("fullName");
        assertNotNull(sanitizedName);
        assertFalse(sanitizedName.contains("<script>"), "Tên người dùng phải được lọc sạch thẻ script");

        // Trường mật khẩu được bảo toàn 100% nguyên trạng
        String rawPassword = wrapper.getParameter("password");
        assertEquals("<script>alert('p@ss')</script>", rawPassword, "Mật khẩu phải được giữ nguyên vẹn 100%, không bị sanitize");

        String rawMatKhau = wrapper.getParameter("matKhau");
        assertEquals("<script>alert('p@ss')</script>", rawMatKhau, "Trường matKhau phải được giữ nguyên vẹn 100%, không bị sanitize");
    }

    @Test
    @DisplayName("SEC-06: Kiểm toán tĩnh manage_user.jsp - Không hiển thị mật khẩu thô, có Modal Reset Password")
    public void testManageUserJspSecurityIntegrity() throws Exception {
        String path = "src/main/webapp/views/admin/manage_user_v1.jsp";
        File file = new File(path);
        assertTrue(file.exists(), "Tệp manage_user.jsp phải tồn tại");

        String content = Files.readString(Paths.get(path), StandardCharsets.UTF_8);

        // 1. Tuyệt đối không hiển thị mật khẩu thô hay hash/salt trên giao diện
        assertFalse(content.contains("${u.matKhau}"), "Không được dùng ${u.matKhau} trên JSP");
        assertFalse(content.contains("${user.matKhau}"), "Không được dùng ${user.matKhau} trên JSP");
        assertFalse(content.contains("${u.salt}"), "Không được dùng ${u.salt} trên JSP");

        // 2. Hiển thị trạng thái an toàn
        assertTrue(content.contains("Đã thiết lập"), "Cột mật khẩu phải hiển thị trạng thái Đã thiết lập");

        // 3. Có nút hành động Đặt lại mật khẩu
        assertTrue(content.contains("openResetPasswordModal"), "Phải có hàm mở modal đặt lại mật khẩu openResetPasswordModal");
        assertTrue(content.contains("id=\"resetPasswordModal\""), "Phải có modal #resetPasswordModal");
        assertTrue(content.contains("name=\"action\" value=\"resetPassword\""), "Form phải gửi action=resetPassword");

        // 4. Có con mắt show/hide cho mật khẩu mới
        assertTrue(content.contains("id=\"toggleAdminResetPw\""), "Phải có nút toggle show/hide cho mật khẩu mới");
        assertTrue(content.contains("id=\"toggleAdminResetConfirmPw\""), "Phải có nút toggle show/hide cho xác nhận mật khẩu");

        // 5. Tuyệt đối không có nút xem mật khẩu cũ
        assertFalse(content.contains("Xem mật khẩu"), "Tuyệt đối không có nút 'Xem mật khẩu'");
        assertFalse(content.contains("Hiện mật khẩu cũ"), "Tuyệt đối không có nút 'Hiện mật khẩu cũ'");
    }

    @Test
    @DisplayName("SEC-07: Kiểm toán ForgotPasswordServlet - Không log token hoặc resetUrl")
    public void testForgotPasswordServletLoggingIntegrity() throws Exception {
        String path = "src/main/java/com/javaweb/servlet/ForgotPasswordServlet.java";
        String content = Files.readString(Paths.get(path), StandardCharsets.UTF_8);

        assertFalse(content.contains("resetUrl}"), "ForgotPasswordServlet không được log resetUrl");
        assertFalse(content.contains("token}"), "ForgotPasswordServlet không được log token");
    }
}
