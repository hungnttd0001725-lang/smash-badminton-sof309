package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.file.Files;
import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Enterprise QA Test:
 * Xác minh 100% tính đồng bộ của thanh chức năng bên trái (Account & Admin Sidebar),
 * đảm bảo không bao giờ bị mất menu, layout 2 cột hoàn chỉnh và các route an ninh cao.
 */
public class AccountSidebarAndCustomer360VerificationTest {

    private static final String BASE_PATH = "src/main/webapp/views/";

    @Test
    @DisplayName("QA-01: account_sidebar.jsp phải tồn tại và chứa đủ 6 chức năng + Đăng xuất")
    void testAccountSidebarContent() throws Exception {
        File sidebarFile = new File(BASE_PATH + "layout/account_sidebar_v1.jsp");
        assertTrue(sidebarFile.exists(), "account_sidebar.jsp phải tồn tại");

        String content = Files.readString(sidebarFile.toPath());
        assertTrue(content.contains("/profile"), "Phải có link Hồ Sơ Cá Nhân");
        assertTrue(content.contains("/change-password"), "Phải có link Đổi Mật Khẩu");
        assertTrue(content.contains("/order-history"), "Phải có link Đơn Hàng Của Tôi");
        assertTrue(content.contains("/customer/debt"), "Phải có link Quản Lý Công Nợ");
        assertTrue(content.contains("/payment-history"), "Phải có link Lịch Sử Thanh Toán");
        assertTrue(content.contains("/invoice/lookup"), "Phải có link Tra Cứu Hóa Đơn");
        assertTrue(content.contains("/customer/command-center"), "Phải có link Trung Tâm Chỉ Huy Khách Hàng");
        assertTrue(content.contains("/stringing/booking"), "Phải có link Đặt Lịch Căng Cước Đan Vợt");
        assertTrue(content.contains("/warranty/claim"), "Phải có link Bảo Hành Serial Laser");
        assertTrue(content.contains("/logout"), "Phải có link Đăng Xuất");
        assertTrue(content.contains("Mã KH: KH"), "Phải hiển thị Mã KH chuẩn hóa");
        
        // Zero-Warning & Zero Yellow Triangle Assurance:
        // Đảm bảo tuyệt đối không có biểu thức EL ${ nằm trong thuộc tính inline style="..."
        boolean hasElInStyle = content.matches("(?s).*style=\"[^\"]*\\$\\{[^\"]*\"(?s).*");
        assertFalse(hasElInStyle, "Tuyệt đối không được chứa biểu thức EL ${ trong thuộc tính inline style để tránh cảnh báo vàng IDE");
    }

    @Test
    @DisplayName("QA-02: Toàn bộ 6 trang tài khoản khách hàng đều phải include account_sidebar.jsp")
    void testAllClientAccountPagesIncludeSidebar() throws Exception {
        List<String> accountPages = Arrays.asList(
            "client/profile_v1.jsp",
            "client/change_password_v1.jsp",
            "client/order_history_v1.jsp",
            "client/debt_v1.jsp",
            "client/payment_history_v1.jsp",
            "client/customer_command_center_v1.jsp"
        );

        for (String relativePath : accountPages) {
            File pageFile = new File(BASE_PATH + relativePath);
            assertTrue(pageFile.exists(), "File " + relativePath + " phải tồn tại");
            String content = Files.readString(pageFile.toPath());
            assertTrue((content.contains("/views/layout/account_sidebar_v1.jsp") || content.contains("/views/layout/account_sidebar_v2.jsp") || content.contains("account_sidebar")),
                "Trang " + relativePath + " bắt buộc phải include /views/layout/account_sidebar.jsp");
        }
    }

    @Test
    @DisplayName("QA-03: debt.jsp phải có cấu trúc 2 cột chuẩn và cân bằng thẻ div 100%")
    void testDebtPageLayoutAndDivBalance() throws Exception {
        File debtFile = new File(BASE_PATH + "client/debt_v1.jsp");
        assertTrue(debtFile.exists());

        String content = Files.readString(debtFile.toPath());
        assertTrue(content.contains("col-lg-3"), "debt.jsp phải có cột sidebar col-lg-3");
        assertTrue(content.contains("col-lg-9"), "debt.jsp phải có cột nội dung col-lg-9");

        int opens = 0;
        int closes = 0;
        int pos = 0;
        while ((pos = content.indexOf("<div", pos)) != -1) {
            opens++;
            pos += 4;
        }
        pos = 0;
        while ((pos = content.indexOf("</div>", pos)) != -1) {
            closes++;
            pos += 6;
        }

        assertEquals(opens, closes, "Thẻ div trong debt.jsp phải cân bằng 100% (opens=" + opens + ", closes=" + closes + ")");
    }

    @Test
    @DisplayName("QA-04: AdminCustomer360Servlet phải tự động nạp khách hàng mặc định khi keyword là null")
    void testCustomer360DefaultPreload() throws Exception {
        File servletFile = new File("src/main/java/com/javaweb/servlet/AdminCustomer360Servlet.java");
        assertTrue(servletFile.exists());

        String content = Files.readString(servletFile.toPath());
        assertTrue(content.contains("getAllCustomers(null)"),
            "AdminCustomer360Servlet phải nạp getAllCustomers(null) khi truy cập từ sidebar");
    }
}
