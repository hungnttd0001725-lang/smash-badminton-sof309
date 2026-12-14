package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Xác thực Toàn diện Giao diện Ông Vua UI: Thanh Toán Admin, Cổng Công Nợ & 100% Fullscreen")
public class MasterUIAndPaymentDebtFullVerificationTest {

    @Test
    @DisplayName("1. Kiểm tra Master 100% Fullscreen Fluid Engine và các Token VIP trong luxury-vip-2026.css")
    void testMasterFullscreenFluidEngineAndTokens() throws Exception {
        File cssFile = new File("src/main/webapp/assets/css/luxury-vip-2026.css");
        assertTrue(cssFile.exists(), "luxury-vip-2026.css phải tồn tại");

        String content = Files.readString(cssFile.toPath());
        // 100% Fullscreen fluid rules
        assertTrue(content.contains("SECTION 19: MASTER 100% FULLSCREEN FLUID ENGINE"), "Phải có SECTION 19 Fullscreen Fluid Engine");
        assertTrue(content.contains("clamp(1rem, 2vw, 2.5rem)"), "Phải có clamp fluid padding chống trống lề");
        assertTrue(content.contains(".admin-main-wrap"), "Phải có override fluid cho .admin-main-wrap");

        // Table header fix
        assertTrue(content.contains("#paymentTable thead th"), "Phải có selector #paymentTable thead th");
        assertTrue(content.contains(".admin-table-luxury thead th"), "Phải có selector .admin-table-luxury thead th");

        // Buttons
        assertTrue(content.contains(".btn-action-approve"), "Phải có class .btn-action-approve");
        assertTrue(content.contains(".btn-action-reject"), "Phải có class .btn-action-reject");

        // High contrast debt tokens
        assertTrue(content.contains(".bank-verified-badge"), "Phải có class .bank-verified-badge");
        assertTrue(content.contains(".fintech-hero-stat-card"), "Phải có class .fintech-hero-stat-card");
        assertTrue(content.contains(".syntax-pill"), "Phải có class .syntax-pill");
        assertTrue(content.contains(".kpi-value-amber"), "Phải có class .kpi-value-amber");
    }

    @Test
    @DisplayName("2. Kiểm tra giao diện Quản Lý Thanh Toán & Chuyển Khoản manage_payment.jsp")
    void testManagePaymentPageUI() throws Exception {
        String paymentJsp = Files.readString(Paths.get("src/main/webapp/views/admin/manage_payment_v1.jsp"));
        
        // Header styling fix
        assertTrue(paymentJsp.contains("#paymentTable thead th"), "manage_payment.jsp phải có định nghĩa #paymentTable thead th");
        assertTrue(paymentJsp.contains("btn-action-approve"), "manage_payment.jsp phải dùng nút btn-action-approve");
        assertTrue(paymentJsp.contains("btn-action-reject"), "manage_payment.jsp phải dùng nút btn-action-reject");

        // Table layout
        assertTrue(paymentJsp.contains("id=\"paymentTable\""), "manage_payment.jsp phải có paymentTable");
        assertTrue(paymentJsp.contains("w-100"), "paymentTable phải có w-100 để bung 100% chiều rộng");
        assertTrue(paymentJsp.contains("bi-bank2"), "Phương thức ngân hàng phải có icon bi-bank2 rõ nét");
    }

    @Test
    @DisplayName("3. Kiểm tra cổng thanh toán công nợ debt.jsp đạt chuẩn tương phản chữ siêu rõ")
    void testDebtPageUIContrast() throws Exception {
        String debtJsp = Files.readString(Paths.get("src/main/webapp/views/client/debt_v1.jsp"));

        // Hero card
        assertTrue(debtJsp.contains("fintech-hero-stat-card"), "debt.jsp phải dùng fintech-hero-stat-card tương phản cao");
        assertTrue(debtJsp.contains("CÒN LẠI CẦN THANH TOÁN"), "debt.jsp phải có nhãn CÒN LẠI CẦN THANH TOÁN");

        // High contrast Amber KPI
        assertTrue(debtJsp.contains("kpi-value-amber"), "debt.jsp phải dùng kpi-value-amber cho số tiền đang đối soát");
        assertTrue(debtJsp.contains("kpi-title-amber"), "debt.jsp phải dùng kpi-title-amber");

        // Beneficiary badge and syntax pill
        assertTrue(debtJsp.contains("bank-verified-badge"), "debt.jsp phải có bank-verified-badge để chữ thấy rõ 100%");
        assertTrue(debtJsp.contains("syntax-pill"), "debt.jsp phải có syntax-pill để hiển thị cú pháp rõ ràng");
    }

    @Test
    @DisplayName("4. Kiểm tra thanh thông tin tài khoản account_sidebar.jsp không bị cắt chữ")
    void testAccountSidebarNoTruncate() throws Exception {
        String sidebarJsp = Files.readString(Paths.get("src/main/webapp/views/layout/account_sidebar_v1.jsp"));
        
        // No truncation on user name
        assertTrue(sidebarJsp.contains("user-name px-2 text-wrap"), "Tên người dùng không được text-truncate mà dùng text-wrap");
        assertTrue(sidebarJsp.contains("VIP 2026"), "Phải có huy hiệu VIP 2026");
        assertTrue(sidebarJsp.contains("Mã KH: KH"), "Phải hiển thị Mã KH rõ ràng");
    }

    @Test
    @DisplayName("5. Kiểm tra xóa bỏ triệt để hiện tượng che chữ và cắt ngắn chuỗi (Zero Text Overlap & Zero Truncation)")
    void testNoTextOverlapOrTruncation() throws Exception {
        String headerJsp = Files.readString(Paths.get("src/main/webapp/views/layout/header_v1.jsp"));
        assertTrue(headerJsp.contains("max-width: 240px"), "header.jsp phải mở rộng user-nav-name tối thiểu 240px");

        String debtJsp = Files.readString(Paths.get("src/main/webapp/views/client/debt_v1.jsp"));
        assertTrue(debtJsp.contains("FINTECH GATEWAY 2026"), "debt.jsp phải chứa chữ FINTECH đầy đủ có ký tự F");
        assertTrue(debtJsp.contains("justify-content-lg-start"), "debt.jsp phải dời cú pháp chuyển khoản sang trái né nút AI Copilot");

        String sidebarJsp = Files.readString(Paths.get("src/main/webapp/views/layout/account_sidebar_v1.jsp"));
        assertTrue(sidebarJsp.contains("bi-envelope"), "account_sidebar.jsp phải dùng bi-envelope để không bị trùng 2 dấu @");

        String cssContent = Files.readString(Paths.get("src/main/webapp/assets/css/luxury-vip-2026.css"));
        assertTrue(cssContent.contains("padding-bottom: 95px"), "luxury-vip-2026.css phải có padding-bottom: 95px bảo vệ không bị nút floating che chữ");
    }

    @Test
    @DisplayName("6. Kiểm tra giao diện Header & Home: Thanh điều hướng Cam Thể Thao (#ea580c) chuẩn ảnh mẫu, Actions Hub & Nút Giỏ Hàng Pill Trắng")
    void testHomepageAndHeaderLuxuryRestoration() throws Exception {
        String headerJsp = Files.readString(Paths.get("src/main/webapp/views/layout/header_v1.jsp"));
        // Nav-main must use sports signature orange gradient according to user screenshot
        assertTrue(headerJsp.contains("#ea580c"), "nav-main phải dùng màu cam thể thao đặc trưng #ea580c");
        assertTrue(headerJsp.contains("btn-category-menu"), "Phải có nút danh mục sản phẩm xanh đại dương cao cấp");
        assertTrue(headerJsp.contains("action-item-cart"), "Phải có nút giỏ hàng pill màu trắng chữ đỏ");
        assertTrue(headerJsp.contains("header-actions"), "Phải có Actions Hub");

        // CSS must hide vibe-floating-dock
        String cssContent = Files.readString(Paths.get("src/main/webapp/assets/css/luxury-vip-2026.css"));
        assertTrue(cssContent.contains("display: none !important"), "vibe-floating-dock phải bị ẩn hoàn toàn để không che chữ");

        // Home.jsp must have refined hero banner, aurora mesh and crisp titles
        String homeJsp = Files.readString(Paths.get("src/main/webapp/views/client/home_v1.jsp"));
        assertTrue(homeJsp.contains("vibe-aurora-mesh"), "home.jsp phải chứa vibe-aurora-mesh");
        assertTrue(homeJsp.contains("DANH MỤC VỢT"), "home.jsp phải có tiêu đề DANH MỤC VỢT sắc nét");
        assertTrue(homeJsp.contains("hero-banner-main"), "home.jsp phải có hero-banner-main");
    }
}

