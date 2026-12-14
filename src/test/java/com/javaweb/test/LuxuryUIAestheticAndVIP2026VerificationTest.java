package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm tra Hệ thống Giao diện Đỉnh Cao Thế Giới - Chuẩn VIP 2026")
public class LuxuryUIAestheticAndVIP2026VerificationTest {

    @Test
    @DisplayName("Kiểm tra File luxury-vip-2026.css và các tokens thẩm mỹ cao cấp")
    public void testLuxuryVipCSSSystem() throws Exception {
        File cssFile = new File("src/main/webapp/assets/css/luxury-vip-2026.css");
        assertTrue(cssFile.exists(), "luxury-vip-2026.css phải tồn tại trong assets/css/");

        String cssContent = Files.readString(cssFile.toPath());
        assertTrue(cssContent.contains("--luxury-emerald"), "CSS phải định nghĩa token màu ngọc lục bảo --luxury-emerald");
        assertTrue(cssContent.contains("--luxury-gold"), "CSS phải định nghĩa token vàng vô địch --luxury-gold");
        assertTrue(cssContent.contains("--glass-vip-bg"), "CSS phải định nghĩa nền kính Glassmorphism --glass-vip-bg");
        assertTrue(cssContent.contains(".vip-product-card"), "CSS phải có class thẻ sản phẩm VIP .vip-product-card");
        assertTrue(cssContent.contains(".vip-badge-ribbon"), "CSS phải có ruy băng giảm giá VIP .vip-badge-ribbon");
        assertTrue(cssContent.contains(".vip-trust-badge"), "CSS phải có huy hiệu tín nhiệm .vip-trust-badge");
        assertTrue(cssContent.contains(".racket-tech-meter"), "CSS phải có thanh đo thông số kỹ thuật vợt .racket-tech-meter");

        // Kiểm tra style.css đã import luxury-vip-2026.css
        String mainStyleContent = Files.readString(Paths.get("src/main/webapp/assets/css/style.css"));
        assertTrue(mainStyleContent.contains("luxury-vip-2026.css"), "style.css phải import luxury-vip-2026.css để áp dụng toàn diện");
    }

    @Test
    @DisplayName("Kiểm tra Header VIP 2026: Đã bỏ phím tắt Ctrl+K và có Logo Badge VIP")
    public void testHeaderVIPUpgrade() throws Exception {
        String headerContent = Files.readString(Paths.get("src/main/webapp/views/layout/header_v1.jsp"));
        assertTrue(headerContent.contains("luxury-vip-2026.css"), "header.jsp phải link luxury-vip-2026.css");
        assertTrue(headerContent.contains("VIP 2026"), "header.jsp phải có badge thương hiệu VIP 2026");
        assertFalse(headerContent.contains("Ctrl K") || headerContent.contains("Ctrl+K") || headerContent.contains("Ctrl + K"), "header.jsp đã loại bỏ hoàn toàn shortcut Ctrl K theo yêu cầu");
        assertTrue(headerContent.contains("headerSearchInput") || headerContent.contains("searchInput"), "header.jsp phải có ô tìm kiếm");
    }

    @Test
    @DisplayName("Kiểm tra Footer với 4 Golden Trust Badges và Newsletter Box")
    public void testFooterVIPTrustBadges() throws Exception {
        String footerContent = Files.readString(Paths.get("src/main/webapp/views/layout/footer_v1.jsp"));
        assertTrue(footerContent.contains("100% Chính Hãng"), "Footer phải có chứng nhận 100% Chính Hãng");
        assertTrue(footerContent.contains("Giao Siêu Tốc 2H") || footerContent.contains("Miễn Phí Giao Hàng"), "Footer phải có cam kết giao hàng");
        assertTrue(footerContent.contains("Đổi Trả 7 Ngày"), "Footer phải có cam kết Đổi Trả 7 Ngày");
        assertTrue(footerContent.contains("Bảo Hành FRS 2026") || footerContent.contains("Hỗ Trợ 24/7"), "Footer phải có bảo hành / hỗ trợ");
        assertTrue(footerContent.contains("newsletter-box"), "Footer phải có khối đăng ký nhận tin newsletter-box");
        assertTrue(footerContent.contains("VIP PRIVILEGE"), "Footer phải có nhãn VIP PRIVILEGE cho newsletter");
    }

    @Test
    @DisplayName("Kiểm tra Homepage VIP 2026: Ticker Stats, Category Showcase phân biệt rõ ràng, Product Card & Brand Partners")
    public void testHomePageVIPExperience() throws Exception {
        String homeContent = Files.readString(Paths.get("src/main/webapp/views/client/home_v1.jsp"));

        // 1. Live Stats Ticker Strip
        assertTrue(homeContent.contains("50,000+"), "home.jsp phải có thống kê 50,000+ khách hàng");
        assertTrue(homeContent.contains("1,500+"), "home.jsp phải có thống kê 1,500+ mẫu vợt");

        // 2. Category 3D Showcase (Khám Phá Danh Mục Đỉnh Cao chuẩn hệ thống & phân biệt class riêng)
        assertTrue(homeContent.contains("Khám Phá Danh Mục Đỉnh Cao"), "home.jsp phải có tiêu đề Khám Phá Danh Mục Đỉnh Cao");
        assertTrue(homeContent.contains("category-card-3d"), "home.jsp phải có thẻ danh mục 3D category-card-3d");
        assertTrue(homeContent.contains("Vợt Cầu Lông"), "home.jsp phải có danh mục Vợt Cầu Lông");
        assertTrue(homeContent.contains("Vợt Tấn Công"), "home.jsp phải có danh mục Vợt Tấn Công");
        assertTrue(homeContent.contains("Công Thủ Toàn Diện"), "home.jsp phải có danh mục Công Thủ Toàn Diện");
        assertTrue(homeContent.contains("So Sánh Thông Số Vợt"), "home.jsp phải có danh mục So Sánh Thông Số Vợt");
        assertFalse(homeContent.contains("Giày Chuyên Dụng"), "home.jsp đã loại bỏ danh mục không tồn tại Giày Chuyên Dụng");
        assertFalse(homeContent.contains("Cước & Dịch Vụ"), "home.jsp đã loại bỏ danh mục không tồn tại Cước & Dịch Vụ");
        assertFalse(homeContent.contains("Balo & Bao Vợt"), "home.jsp đã loại bỏ danh mục không tồn tại Balo & Bao Vợt");
        assertTrue(homeContent.contains("explore-tile-all"), "home.jsp phải có class riêng biệt explore-tile-all");
        assertTrue(homeContent.contains("explore-tile-smash"), "home.jsp phải có class riêng biệt explore-tile-smash");
        assertTrue(homeContent.contains("explore-tile-balance"), "home.jsp phải có class riêng biệt explore-tile-balance");
        assertTrue(homeContent.contains("explore-tile-compare"), "home.jsp phải có class riêng biệt explore-tile-compare");

        // 3. VIP Product Card
        assertTrue(homeContent.contains("vip-product-card"), "home.jsp phải áp dụng class vip-product-card");
        assertTrue(homeContent.contains("VIP 2026"), "home.jsp phải có huy hiệu VIP 2026 trên sản phẩm");
        assertTrue(homeContent.contains("TRENDING"), "home.jsp phải có badge TRENDING");
        assertTrue(homeContent.contains("NEW RELEASE"), "home.jsp phải có badge NEW RELEASE");

        // 4. Official Brand Partners Showcase
        assertTrue(homeContent.contains("Thương Hiệu Cầu Lông Hàng Đầu Thế Giới"), "home.jsp phải có khối thương hiệu hàng đầu thế giới");
        assertTrue(homeContent.contains("YONEX"), "home.jsp phải có thương hiệu YONEX");
        assertTrue(homeContent.contains("VICTOR"), "home.jsp phải có thương hiệu VICTOR");
        assertTrue(homeContent.contains("LI-NING"), "home.jsp phải có thương hiệu LI-NING");
        assertTrue(homeContent.contains("MIZUNO"), "home.jsp phải có thương hiệu MIZUNO");
        assertTrue(homeContent.contains("APACS"), "home.jsp phải có thương hiệu APACS");
    }

    @Test
    @DisplayName("Kiểm tra Danh sách sản phẩm (product_list.jsp) VIP 2026")
    public void testProductListVIPStyle() throws Exception {
        String listContent = Files.readString(Paths.get("src/main/webapp/views/client/product_list_v1.jsp"));
        assertTrue(listContent.contains("luxury-vip-2026.css"), "product_list.jsp phải link luxury-vip-2026.css");
        assertTrue(listContent.contains("vip-product-card"), "product_list.jsp phải có vip-product-card");
        assertTrue(listContent.contains("VIP 2026"), "product_list.jsp phải có nhãn VIP 2026");
    }

    @Test
    @DisplayName("Kiểm tra Chi tiết sản phẩm (product_detail.jsp) có Racket Tech Metrics & Tension Selector")
    public void testProductDetailVIPFeatures() throws Exception {
        String detailContent = Files.readString(Paths.get("src/main/webapp/views/client/product_detail_v1.jsp"));
        assertTrue(detailContent.contains("luxury-vip-2026.css"), "product_detail.jsp phải link luxury-vip-2026.css");
        assertTrue(detailContent.contains("RACKET TECH METRICS"), "product_detail.jsp phải có thước đo thông số vợt RACKET TECH METRICS");
        assertTrue(detailContent.contains("Smash Power"), "product_detail.jsp phải có thông số Sức mạnh đập cầu Smash Power");
        assertTrue(detailContent.contains("Defense Speed"), "product_detail.jsp phải có thông số Tốc độ phản tạt Defense Speed");
        assertTrue(detailContent.contains("Control Touch"), "product_detail.jsp phải có thông số Kiểm soát điều cầu Control Touch");
        assertTrue(detailContent.contains("MỨC CĂNG KHUYẾN NGHỊ"), "product_detail.jsp phải có bộ chọn mức căng khuyến nghị Tension");
    }

    @Test
    @DisplayName("Kiểm tra Giỏ hàng (cart.jsp) có Free Shipping Bar và Checkout có Luxury CSS")
    public void testCartAndCheckoutVIPExperience() throws Exception {
        String cartContent = Files.readString(Paths.get("src/main/webapp/views/client/cart_v1.jsp"));
        assertTrue(cartContent.contains("luxury-vip-2026.css"), "cart.jsp phải link luxury-vip-2026.css");
        assertTrue(cartContent.contains("Vận Chuyển Hỏa Tốc"), "cart.jsp phải có thanh thông báo Vận Chuyển Hỏa Tốc");
        assertTrue(cartContent.contains("MIỄN PHÍ 100%"), "cart.jsp phải có badge MIỄN PHÍ 100%");

        String checkoutContent = Files.readString(Paths.get("src/main/webapp/views/client/checkout_v1.jsp"));
        assertTrue(checkoutContent.contains("luxury-vip-2026.css"), "checkout.jsp phải link luxury-vip-2026.css");
    }

    @Test
    @DisplayName("Kiểm tra Account Sidebar có Huy hiệu VIP 2026 Member")
    public void testAccountSidebarVIPBadge() throws Exception {
        String sidebarContent = Files.readString(Paths.get("src/main/webapp/views/layout/account_sidebar_v1.jsp"));
        assertTrue(sidebarContent.contains("VIP 2026"), "account_sidebar.jsp phải hiển thị huy hiệu VIP 2026 Member");
    }

    @Test
    @DisplayName("Kiểm tra Flagship 2026 Master Upgrade Classes trong luxury-vip-2026.css")
    public void testFlagship2026MasterUpgradeClasses() throws Exception {
        String cssContent = Files.readString(Paths.get("src/main/webapp/assets/css/luxury-vip-2026.css"));
        assertTrue(cssContent.contains(".court-ambient-backdrop-ultra"), "Phải có .court-ambient-backdrop-ultra");
        assertTrue(cssContent.contains(".ambient-aura-orb"), "Phải có .ambient-aura-orb");
        assertTrue(cssContent.contains(".fintech-stat-card-luxury"), "Phải có .fintech-stat-card-luxury");
        assertTrue(cssContent.contains(".table-luxury-pro"), "Phải có .table-luxury-pro");
        assertTrue(cssContent.contains(".payment-tile-luxury"), "Phải có .payment-tile-luxury");
        assertTrue(cssContent.contains(".modal-content-glass-pro"), "Phải có .modal-content-glass-pro");
        assertTrue(cssContent.contains(".skeleton-shimmer-pro"), "Phải có .skeleton-shimmer-pro");
        assertTrue(cssContent.contains(".vip-text-emerald"), "Phải có .vip-text-emerald");
    }

    @Test
    @DisplayName("Kiểm tra Admin Modern VIP 2026 Upgrade Classes trong admin-modern.css và header/dashboard")
    public void testAdminModernVIP2026UpgradeClasses() throws Exception {
        String adminCss = Files.readString(Paths.get("src/main/webapp/assets/css/admin-modern.css"));
        assertTrue(adminCss.contains(".rank-badge-1st"), "Phải có .rank-badge-1st vàng vô địch");
        assertTrue(adminCss.contains(".rank-badge-2nd"), "Phải có .rank-badge-2nd bạc titanium");
        assertTrue(adminCss.contains(".rank-badge-3rd"), "Phải có .rank-badge-3rd đồng olympic");
        assertTrue(adminCss.contains(".system-status-beacon"), "Phải có .system-status-beacon");
        assertTrue(adminCss.contains(".system-status-dot"), "Phải có .system-status-dot");
        assertTrue(adminCss.contains(".dropdown-menu-glass-vip"), "Phải có .dropdown-menu-glass-vip");
        assertTrue(adminCss.contains(".order-status-metric-tile"), "Phải có .order-status-metric-tile");

        String adminHeader = Files.readString(Paths.get("src/main/webapp/views/layout/admin_header_v1.jsp"));
        assertTrue(adminHeader.contains("navbar-admin-vip"), "admin_header.jsp phải có navbar-admin-vip");
        assertTrue(adminHeader.contains("system-status-beacon"), "admin_header.jsp phải có system-status-beacon");

        String dashboard = Files.readString(Paths.get("src/main/webapp/views/admin/dashboard_v1.jsp"));
        assertTrue(dashboard.contains("rank-badge-1st"), "dashboard.jsp phải có rank-badge-1st");
        assertTrue(dashboard.contains("order-status-metric-tile"), "dashboard.jsp phải có order-status-metric-tile");

        // World-Class SaaS Enterprise 2026 Admin assertions
        assertTrue(adminCss.contains(".apex-trend-indicator"), "Phải có .apex-trend-indicator");
        assertTrue(adminCss.contains(".badge-status-admin"), "Phải có .badge-status-admin");
        assertTrue(adminCss.contains(".leaderboard-progress-track"), "Phải có .leaderboard-progress-track");
        assertTrue(adminCss.contains(".admin-filter-toolbar"), "Phải có .admin-filter-toolbar");
        assertTrue(adminCss.contains(".admin-form-card"), "Phải có .admin-form-card");
        assertTrue(adminCss.contains(".admin-dropzone-vip"), "Phải có .admin-dropzone-vip");
        assertTrue(adminCss.contains(".admin-sticky-action-bar"), "Phải có .admin-sticky-action-bar");

        String sidebarAdmin = Files.readString(Paths.get("src/main/webapp/views/layout/sidebar_admin_v1.jsp"));
        assertTrue(sidebarAdmin.contains("sidebar-nav-link.active::before"), "sidebar_admin.jsp phải có active beacon");
    }
}

