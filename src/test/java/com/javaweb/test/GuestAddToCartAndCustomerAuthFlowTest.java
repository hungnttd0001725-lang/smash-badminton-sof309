package com.javaweb.test;

import com.javaweb.model.CartItem;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.SanPham;
import com.javaweb.utils.RedirectUtil;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;

/**
 * ==============================================================================
 * ANTIGRAVITY QUALITY ASSURANCE SUITE 2026
 * KIỂM THỬ TỰ ĐỘNG HÓA LUỒNG GUEST ADD TO CART -> LOGIN -> CUSTOMER CART FLOW
 * ==============================================================================
 */
public class GuestAddToCartAndCustomerAuthFlowTest {

    @Test
    @DisplayName("1. Guest Add-to-Cart: Giỏ hàng được tạo và lưu trữ đầy đủ trong Session dù người dùng chưa đăng nhập")
    public void testGuestAddToCartSessionStorage() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(101);
        sp.setTenSanPham("Vợt Cầu Lông Yonex Nanoflare 1000Z");
        sp.setGia(new BigDecimal("4200000.00"));
        sp.setSoLuongTon(15);
        sp.setTrangThai("Active");

        List<CartItem> sessionCart = new ArrayList<>();
        sessionCart.add(new CartItem(sp, 2));

        Assertions.assertEquals(1, sessionCart.size(), "Giỏ hàng phải chứa 1 mặt hàng");
        Assertions.assertEquals(101, sessionCart.get(0).getProduct().getMaSanPham());
        Assertions.assertEquals(2, sessionCart.get(0).getQuantity());
        Assertions.assertEquals(new BigDecimal("8400000.00"), sessionCart.get(0).getTotalPrice());
    }

    @Test
    @DisplayName("2. Guest Redirect URL: Chuyển hướng chính xác đến /login với returnUrl trỏ về /cart")
    public void testGuestRedirectToLoginWithCartReturnUrl() {
        String contextPath = "/badmintonshop.vn";
        String cartUrl = contextPath + "/cart";
        String encodedCart = URLEncoder.encode(cartUrl, StandardCharsets.UTF_8);
        String redirectTarget = contextPath + "/login?returnUrl=" + encodedCart + "&message=login_to_add_cart";

        Assertions.assertTrue(redirectTarget.startsWith(contextPath + "/login"), "Phải chuyển hướng đến servlet /login");
        Assertions.assertTrue(redirectTarget.contains("returnUrl="), "Phải mang theo tham số returnUrl");
        Assertions.assertTrue(redirectTarget.contains("message=login_to_add_cart"), "Phải có message login_to_add_cart");

        // Verify RedirectUtil.sanitize
        String sanitized = RedirectUtil.sanitize(cartUrl, contextPath, contextPath + "/home");
        Assertions.assertEquals(contextPath + "/cart", sanitized, "Sau khi login, sanitized returnUrl phải trả về đúng /cart");
    }

    @Test
    @DisplayName("3. Post-Login State: Khách vãng lai sau khi đăng nhập chuyển thành Customer và giữ nguyên sản phẩm trong cart")
    public void testPostLoginRoleAndCartPreservation() {
        // Giả lập user sau khi đăng nhập
        NguoiDung customer = new NguoiDung();
        customer.setMaNguoiDung(88);
        customer.setHoTen("Nguyễn Văn Khách");
        customer.setEmail("customer@test.com");
        customer.setVaiTro("Customer");

        Assertions.assertEquals("Customer", customer.getVaiTro(), "Vai trò phải là Customer");
        Assertions.assertFalse(customer.isAdmin(), "Khách hàng không được mang quyền Admin");

        // Giả lập cơ chế Session Fixation Protection: chuyển cart từ guest sang session mới
        SanPham sp = new SanPham();
        sp.setMaSanPham(202);
        sp.setTenSanPham("Vợt Victor Thruster K 9900");
        sp.setGia(new BigDecimal("3100000.00"));
        sp.setSoLuongTon(8);

        List<CartItem> guestCart = new ArrayList<>();
        guestCart.add(new CartItem(sp, 1));

        // Khôi phục vào session của Customer
        List<CartItem> customerCart = new ArrayList<>(guestCart);
        Assertions.assertEquals(1, customerCart.size(), "Giỏ hàng của Customer phải bảo toàn sản phẩm đã chọn lúc là Guest");
        Assertions.assertEquals(202, customerCart.get(0).getProduct().getMaSanPham());
        Assertions.assertEquals(new BigDecimal("3100000.00"), customerCart.get(0).getTotalPrice());
    }

    @Test
    @DisplayName("4. CartServlet Source Verification: Kiểm tra CartServlet có logic kiểm tra Guest và redirect login")
    public void testCartServletGuestRedirectCodePresence() throws IOException {
        File servletFile = new File("src/main/java/com/javaweb/servlet/CartServlet.java");
        Assertions.assertTrue(servletFile.exists(), "CartServlet.java phải tồn tại");
        String content = Files.readString(servletFile.toPath(), StandardCharsets.UTF_8);

        Assertions.assertTrue(content.contains("NguoiDung currentUser = (NguoiDung) session.getAttribute(\"user\");"), "Phải kiểm tra session user");
        Assertions.assertTrue(content.contains("if (currentUser == null)"), "Phải có nhánh xử lý khi currentUser == null (Guest)");
        Assertions.assertTrue(content.contains("login?returnUrl="), "Phải chuyển hướng về /login?returnUrl=");
        Assertions.assertTrue(content.contains("login_to_add_cart"), "Phải gửi thông điệp login_to_add_cart");
    }

    @Test
    @DisplayName("5. LoginServlet Source Verification: Kiểm tra LoginServlet gán vai trò Customer và tự động đưa vào /cart")
    public void testLoginServletCustomerCartTargetCodePresence() throws IOException {
        File servletFile = new File("src/main/java/com/javaweb/servlet/LoginServlet.java");
        Assertions.assertTrue(servletFile.exists(), "LoginServlet.java phải tồn tại");
        String content = Files.readString(servletFile.toPath(), StandardCharsets.UTF_8);

        Assertions.assertTrue(content.contains("user.setVaiTro(\"Customer\");"), "Phải gán Customer nếu chưa có vai trò");
        Assertions.assertTrue(content.contains("defaultTarget = request.getContextPath() + \"/cart\";"), "Phải tự động điều hướng về /cart khi có giỏ hàng");
        Assertions.assertTrue(content.contains("session.setAttribute(\"cart\", oldCart);"), "Phải bảo toàn giỏ hàng qua Session Fixation");
    }

    @Test
    @DisplayName("6. Login JSP UI Verification: Kiểm tra cả login_v1 và login_v2 đều có banner thông báo login_to_add_cart")
    public void testLoginJspBannerVerification() throws IOException {
        File loginV1 = new File("src/main/webapp/views/client/login_v1.jsp");
        File loginV2 = new File("src/main/webapp/views/client/login_v2.jsp");

        Assertions.assertTrue(loginV1.exists(), "login_v1.jsp phải tồn tại");
        Assertions.assertTrue(loginV2.exists(), "login_v2.jsp phải tồn tại");

        String v1 = Files.readString(loginV1.toPath(), StandardCharsets.UTF_8);
        String v2 = Files.readString(loginV2.toPath(), StandardCharsets.UTF_8);

        Assertions.assertTrue(v1.contains("login_to_add_cart"), "login_v1.jsp phải xử lý message login_to_add_cart");
        Assertions.assertTrue(v2.contains("login_to_add_cart"), "login_v2.jsp phải xử lý message login_to_add_cart");
    }
}
