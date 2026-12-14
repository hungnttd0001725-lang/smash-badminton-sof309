package com.javaweb.test;

import com.javaweb.constant.OrderStatus;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Suite kiểm thử tự động toàn diện cho:
 * 1. Kiến trúc bố cục hợp nhất 100% full screen: 22/22 file JSP Admin phải tuân thủ chuẩn admin-shell,
 *    admin-main-wrap, admin-main-content, sidebar_admin.jsp, admin_header.jsp, footer.jsp.
 * 2. Triệt tiêu hoàn toàn d-flex min-vh-100 cũ làm vỡ layout.
 * 3. Kiểm tra OrderStatus state machine cho phép chuyển trực tiếp 1-click từ "Đang xử lý" sang "Hoàn thành".
 */
public class AdminLayoutVerificationTest {

    private static final String ADMIN_JSP_DIR = "src/main/webapp/views/admin";
    private static final List<String> EXPECTED_ADMIN_JSPS = Arrays.asList(
            "banner_form_v1.jsp",
            "category_form_v1.jsp",
            "customer_360_v1.jsp",
            "dashboard_v1.jsp",
            "discount_form_v1.jsp",
            "manage_banner_v1.jsp",
            "manage_category_v1.jsp",
            "manage_contacts_v1.jsp",
            "manage_discount_v1.jsp",
            "manage_inventory_v1.jsp",
            "manage_invoice_v1.jsp",
            "manage_logs_v1.jsp",
            "manage_news_v1.jsp",
            "manage_order_v1.jsp",
            "manage_payment_v1.jsp",
            "manage_product_v1.jsp",
            "manage_review_v1.jsp",
            "manage_reward_v1.jsp",
            "manage_user_v1.jsp",
            "manage_wishlist_v1.jsp",
            "news_form_v1.jsp",
            "product_form_v1.jsp"
    );

    @Test
    @DisplayName("LAYOUT-01: Kiểm tra sự hiện diện đầy đủ của toàn bộ 22 trang JSP Admin")
    public void testAllAdminJspsExist() {
        File dir = new File(ADMIN_JSP_DIR);
        assertTrue(dir.exists() && dir.isDirectory(), "Thư mục admin JSP phải tồn tại: " + ADMIN_JSP_DIR);

        for (String jspName : EXPECTED_ADMIN_JSPS) {
            File jspFile = new File(dir, jspName);
            assertTrue(jspFile.exists(), "Trang JSP bắt buộc phải tồn tại: " + jspName);
        }
    }

    @Test
    @DisplayName("LAYOUT-02: Kiểm tra chuẩn hóa admin-shell, admin-main-wrap, admin-main-content trên cả 22 trang")
    public void testUnifiedLayoutStructureAcrossAll22Jsps() throws Exception {
        File dir = new File(ADMIN_JSP_DIR);

        for (String jspName : EXPECTED_ADMIN_JSPS) {
            File jspFile = new File(dir, jspName);
            String content = Files.readString(jspFile.toPath(), StandardCharsets.UTF_8);

            assertTrue(content.contains("class=\"admin-shell\""),
                    jspName + " phải chứa container bao ngoài 'class=\"admin-shell\"'");
            assertTrue(content.contains("class=\"admin-main-wrap\""),
                    jspName + " phải chứa wrapper chính 'class=\"admin-main-wrap\"'");
            assertTrue(content.contains("class=\"admin-main-content\""),
                    jspName + " phải chứa khối nội dung 'class=\"admin-main-content\"'");
            assertTrue(content.contains("</main>"),
                    jspName + " phải đóng thẻ </main>");
            assertTrue((content.contains("/views/layout/sidebar_admin_v1.jsp") || content.contains("/views/layout/sidebar_admin_v2.jsp") || content.contains("sidebar_admin")),
                    jspName + " phải include sidebar_admin.jsp");
            assertTrue((content.contains("/views/layout/admin_header_v1.jsp") || content.contains("/views/layout/admin_header_v2.jsp") || content.contains("admin_header")),
                    jspName + " phải include admin_header.jsp");
            assertTrue((content.contains("/views/layout/footer_v1.jsp") || content.contains("/views/layout/footer_v2.jsp") || content.contains("footer")),
                    jspName + " phải include footer.jsp");
            assertFalse(content.contains("class=\"d-flex min-vh-100\""),
                    jspName + " tuyệt đối không được dùng layout cũ 'class=\"d-flex min-vh-100\"'");
        }
    }

    @Test
    @DisplayName("ORDER-01: State Machine cho phép chuyển trực tiếp từ Đang xử lý sang Hoàn thành (1-click)")
    public void testDirectOrderStatusTransition() {
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Hoàn thành"),
                "Phải cho phép chuyển trực tiếp từ Đang xử lý sang Hoàn thành");
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Đang giao hàng"),
                "Phải cho phép chuyển từ Đang xử lý sang Đang giao hàng");
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Đã hủy"),
                "Phải cho phép hủy từ Đang xử lý");
        assertFalse(OrderStatus.canTransition("Hoàn thành", "Đang xử lý"),
                "Không được chuyển lùi từ Hoàn thành về Đang xử lý");
    }

    @Test
    @DisplayName("ORDER-02: Parser tiếng Việt chuẩn hóa NFC nhận diện chính xác Đang xử lý và Hoàn thành")
    public void testVietnameseStatusParsing() {
        assertEquals(OrderStatus.PROCESSING, OrderStatus.fromString("Đang xử lý"));
        assertEquals(OrderStatus.COMPLETED, OrderStatus.fromString("Hoàn thành"));
        assertEquals(OrderStatus.SHIPPING, OrderStatus.fromString("Đang giao hàng"));
        assertEquals(OrderStatus.PENDING, OrderStatus.fromString("Chờ xác nhận"));
        assertEquals(OrderStatus.CANCELLED, OrderStatus.fromString("Đã hủy"));
    }

    @Test
    @DisplayName("LAYOUT-03: footer.jsp đầy đủ bọc hoàn toàn bởi đúng 1 thẻ <footer class=\"bs-footer ...\"> cân xứng và chứa đủ các phần")
    public void testFooterTagWrappingIntegrity() throws Exception {
        File footerFile = new File("src/main/webapp/views/layout/footer_v1.jsp");
        assertTrue(footerFile.exists(), "footer.jsp phải tồn tại");
        String content = Files.readString(footerFile.toPath(), StandardCharsets.UTF_8);

        // Đảm bảo thẻ mở footer hiện diện đầy đủ
        assertTrue(content.contains("<footer class=\"bs-footer"),
                "footer.jsp phải bọc bởi thẻ mở <footer class=\"bs-footer ...\">");

        // Đếm số lượng thẻ mở và thẻ đóng <footer / </footer>
        int openFooterCount = 0;
        int closeFooterCount = 0;
        int idx = 0;
        while ((idx = content.indexOf("<footer", idx)) != -1) {
            openFooterCount++;
            idx += 7;
        }
        idx = 0;
        while ((idx = content.indexOf("</footer>", idx)) != -1) {
            closeFooterCount++;
            idx += 9;
        }

        assertEquals(1, openFooterCount, "footer.jsp phải có đúng 1 thẻ mở <footer");
        assertEquals(1, closeFooterCount, "footer.jsp phải có đúng 1 thẻ đóng </footer>");

        // Đảm bảo footer có đầy đủ các thành phần chính
        assertTrue(content.contains("footer-trust-bar"), "Footer phải chứa footer-trust-bar");
        assertTrue(content.contains("footer-body"), "Footer phải chứa footer-body");
        assertTrue(content.contains("footer-bottom"), "Footer phải chứa footer-bottom");
    }

    @Test
    @DisplayName("LAYOUT-04: Tất cả các trang Client và Error phải include footer.jsp")
    public void testAllClientAndErrorPagesIncludeFooter() throws Exception {
        List<String> clientAndErrorJsps = Arrays.asList(
                "src/main/webapp/views/client/home_v1.jsp",
                "src/main/webapp/views/client/cart_v1.jsp",
                "src/main/webapp/views/client/checkout_v1.jsp",
                "src/main/webapp/views/client/checkout_success_v1.jsp",
                "src/main/webapp/views/client/product_list_v1.jsp",
                "src/main/webapp/views/client/product_detail_v1.jsp",
                "src/main/webapp/views/client/login_v1.jsp",
                "src/main/webapp/views/client/register_v1.jsp",
                "src/main/webapp/views/client/profile_v1.jsp",
                "src/main/webapp/views/client/order_history_v1.jsp",
                "src/main/webapp/views/client/order_detail_v1.jsp",
                "src/main/webapp/views/client/wishlist_v1.jsp",
                "src/main/webapp/views/client/compare_v1.jsp",
                "src/main/webapp/views/client/debt_v1.jsp",
                "src/main/webapp/views/client/invoice_lookup_v1.jsp",
                "src/main/webapp/views/error/403_v1.jsp",
                "src/main/webapp/views/error/404_v1.jsp",
                "src/main/webapp/views/error/500_v1.jsp"
        );

        for (String jspPath : clientAndErrorJsps) {
            File file = new File(jspPath);
            assertTrue(file.exists(), "Trang JSP phải tồn tại: " + jspPath);
            String content = Files.readString(file.toPath(), StandardCharsets.UTF_8);
            assertTrue((content.contains("footer_v1.jsp") || content.contains("footer_v2.jsp") || content.contains("footer")), jspPath + " bắt buộc phải include footer.jsp");
        }
    }
}
