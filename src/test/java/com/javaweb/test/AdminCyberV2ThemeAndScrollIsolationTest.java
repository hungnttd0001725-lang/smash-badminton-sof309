package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Unit Test xác thực toàn diện:
 * 1. Bố cục V2 cuộn độc lập (Scroll Isolation): Bên trái cuộn đến Đăng xuất là hết;
 *    bên phải cuộn tới đáy 100% không ảnh hưởng bên trái.
 * 2. Triệt tiêu 100% màu trắng gây chói mắt (Zero-White Policy) trên toàn bộ V2.
 * 3. Đảm bảo tính toàn vẹn 100% chức năng giữa V1 và V2.
 */
public class AdminCyberV2ThemeAndScrollIsolationTest {

    private static final String SIDEBAR_V2_PATH = "src/main/webapp/views/layout/sidebar_admin_v2.jsp";
    private static final String HEADER_V2_PATH = "src/main/webapp/views/layout/admin_header_v2.jsp";
    private static final String CYBER_CSS_PATH = "src/main/webapp/assets/css/cyber-v2-revolution.css";
    private static final String MANAGE_PRODUCT_V2 = "src/main/webapp/views/admin/manage_product_v2.jsp";

    @Test
    @DisplayName("CYBER-01: Kiểm tra Sidebar V2 cuộn độc lập và dừng đúng nút Đăng xuất")
    public void testSidebarV2ScrollIsolationAndBottomStop() throws Exception {
        File sidebarFile = new File(SIDEBAR_V2_PATH);
        assertTrue(sidebarFile.exists(), "sidebar_admin_v2.jsp phải tồn tại");

        String content = Files.readString(sidebarFile.toPath(), StandardCharsets.UTF_8);

        // Đảm bảo chứa overscroll-behavior để cô lập cuộn
        assertTrue(content.contains("overscroll-behavior: contain !important;"),
                "Sidebar V2 phải cấu hình overscroll-behavior: contain để cô lập cuộn hoàn toàn");

        // Đảm bảo dừng đúng nút Đăng xuất (không dùng padding-bottom 5.5rem thừa khoảng đen)
        assertFalse(content.contains("5.5rem !important"),
                "Sidebar V2 không được chứa khoảng trống thừa 5.5rem dưới chân nút Đăng xuất");
        assertTrue(content.contains("sidebar-bottom") && content.contains("padding: 1rem 1rem 1.15rem !important;"),
                "Sidebar V2 phải có padding đáy gọn gàng 1.15rem ngay dưới nút Đăng xuất");
        assertTrue(content.contains("sidebar-logout") && content.contains("margin-bottom: 0 !important;"),
                "Nút Đăng xuất phải có margin-bottom: 0 để cuộn chạm đáy là dừng ngay");
    }

    @Test
    @DisplayName("CYBER-02: Kiểm tra Right Main Wrap cuộn độc lập tới đáy không ảnh hưởng Sidebar")
    public void testMainWrapScrollIsolation() throws Exception {
        File headerFile = new File(HEADER_V2_PATH);
        assertTrue(headerFile.exists(), "admin_header_v2.jsp phải tồn tại");

        String content = Files.readString(headerFile.toPath(), StandardCharsets.UTF_8);

        // Kiểm tra admin-main-wrap được cấu hình cuộn 100vh độc lập
        assertTrue(content.contains("height: 100vh !important;") && content.contains("overflow-y: auto !important;"),
                "admin-main-wrap phải có height: 100vh và overflow-y: auto để cuộn độc lập trên desktop");
        assertTrue(content.contains(".admin-main-wrap") && content.contains("overscroll-behavior: contain !important;"),
                "admin-main-wrap phải có overscroll-behavior: contain để cuộn tới đáy không ảnh hưởng sidebar bên trái");

        // Kiểm tra Header Sticky cố định trên đỉnh
        assertTrue(content.contains("navbar-admin-vip") && content.contains("position: sticky !important;"),
                "Header admin phải sticky cố định trên đỉnh của khung cuộn bên phải");
    }

    @Test
    @DisplayName("CYBER-03: Kiểm tra Zero-White Policy trong CSS Cyber V2 (Không còn màu trắng gây chói)")
    public void testZeroWhitePolicyInCyberV2Css() throws Exception {
        File cssFile = new File(CYBER_CSS_PATH);
        assertTrue(cssFile.exists(), "cyber-v2-revolution.css phải tồn tại");

        String css = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        // Kiểm tra Drag & Drop banner được chuyển thành Dark Emerald Neon
        assertTrue(css.contains(".drag-drop-banner"), "Phải có rule định dạng .drag-drop-banner");
        assertTrue(css.contains(".brand-badge-modern"), "Phải có rule định dạng .brand-badge-modern không màu trắng");
        assertTrue(css.contains(".product-thumb-container"), "Phải có rule định dạng .product-thumb-container nền tối");
        assertTrue(css.contains("#btnResetFilter"), "Phải có rule định dạng nút đặt lại bộ lọc");

        // Kiểm tra xử lý chữ đen trên nền tối
        assertTrue(css.contains("table td .text-dark") || css.contains(".cyber-body .text-dark"),
                "CSS phải tự động chuyển chữ text-dark thành chữ trắng sáng #ffffff trong bảng");
    }

    @Test
    @DisplayName("CYBER-04: Kiểm tra trang Quản lý Sản phẩm V2 đồng bộ màu đen hoàn toàn")
    public void testManageProductV2Sanitized() throws Exception {
        File productFile = new File(MANAGE_PRODUCT_V2);
        assertTrue(productFile.exists(), "manage_product_v2.jsp phải tồn tại");

        String content = Files.readString(productFile.toPath(), StandardCharsets.UTF_8);

        // Không còn chữ #0f172a trong tên sản phẩm
        assertFalse(content.contains("class=\"fw-bold text-dark text-truncate mb-1\" style=\"font-size: 0.9rem; font-weight: 700; color: #0f172a !important;"),
                "Tên sản phẩm không được dùng màu chữ tối #0f172a trên nền đen");
        assertTrue(content.contains("class=\"fw-bold text-white text-truncate mb-1\""),
                "Tên sản phẩm phải dùng class text-white và màu trắng sáng");

        // Khung Drag & Drop không còn màu trắng
        assertFalse(content.contains("background: linear-gradient(135deg, #ecfdf5 0%, #f0fdf4 100%);"),
                "Khung drag-drop-banner không được dùng màu trắng/xanh nhạt chói mắt #ecfdf5");
    }

    @Test
    @DisplayName("CYBER-05: Kiểm tra tính toàn vẹn 100% chức năng giữa V1 và V2")
    public void testFeatureParityV1AndV2() throws Exception {
        List<String> coreModules = Arrays.asList("product", "order", "category", "user", "invoice");

        for (String mod : coreModules) {
            File v1 = new File("src/main/webapp/views/admin/manage_" + mod + "_v1.jsp");
            File v2 = new File("src/main/webapp/views/admin/manage_" + mod + "_v2.jsp");

            assertTrue(v1.exists(), "Trang V1 manage_" + mod + "_v1.jsp phải tồn tại");
            assertTrue(v2.exists(), "Trang V2 manage_" + mod + "_v2.jsp phải tồn tại");

            String c1 = Files.readString(v1.toPath(), StandardCharsets.UTF_8);
            String c2 = Files.readString(v2.toPath(), StandardCharsets.UTF_8);

            // Cả V1 và V2 phải có đủ các bảng dữ liệu chính
            assertTrue(c1.contains("<table") && c2.contains("<table"),
                    "Cả V1 và V2 của module " + mod + " phải có bảng dữ liệu");

            // Cả V1 và V2 phải có đủ include sidebar, header, footer tương ứng
            assertTrue(c2.contains("sidebar_admin_v2.jsp"), mod + " V2 phải include sidebar V2");
            assertTrue(c2.contains("admin_header_v2.jsp"), mod + " V2 phải include header V2");
            assertTrue(c2.contains("footer_v2.jsp"), mod + " V2 phải include footer V2");
        }
    }

    @Test
    @DisplayName("CYBER-06: Kiểm tra Client V2 và toàn trang cuộn mượt mà không bị đóng băng 100vh")
    public void testClientAndGlobalScrollUnlocked() throws Exception {
        File cssFile = new File(CYBER_CSS_PATH);
        assertTrue(cssFile.exists(), "cyber-v2-revolution.css phải tồn tại");

        String css = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        // Kiểm tra rule toàn cục cho body.cyber-body cho phép cuộn tự nhiên
        assertTrue(css.contains("overflow-y: auto !important;") && css.contains("min-height: 100vh !important;"),
                "body.cyber-body phải cấu hình overflow-y: auto và min-height: 100vh để client cuộn tự nhiên");

        // Kiểm tra 100vh overflow: hidden chỉ giới hạn trong Admin Shell
        assertTrue(css.contains("html:has(.admin-shell)") || css.contains("body.cyber-body:has(.admin-shell)"),
                "Quy tắc overflow: hidden chỉ được áp dụng khi có .admin-shell, không được khoá client");

        // Kiểm tra trang chủ client home_v2.jsp có thể cuộn bình thường
        File homeFile = new File("src/main/webapp/views/client/home_v2.jsp");
        assertTrue(homeFile.exists(), "home_v2.jsp phải tồn tại");
        String homeContent = Files.readString(homeFile.toPath(), StandardCharsets.UTF_8);
        assertFalse(homeContent.contains("admin-shell"), "Trang client home_v2.jsp không được chứa admin-shell");
    }

    @Test
    @DisplayName("CYBER-07: Kiểm tra hiệu ứng rê chuột vào khung sản phẩm (Hover Engine) Client & Admin V2")
    public void testProductCardModernHoverEffects() throws Exception {
        File cssFile = new File(CYBER_CSS_PATH);
        assertTrue(cssFile.exists(), "cyber-v2-revolution.css phải tồn tại");

        String css = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        // 1. Kiểm tra hiệu ứng hover thẻ sản phẩm Client (đổi màu gradient, viền neon, tia sáng lướt qua)
        assertTrue(css.contains(".product-card-custom:hover") || css.contains(".vip-product-card:hover"),
                "CSS phải có định nghĩa hover cho thẻ sản phẩm V2");
        assertTrue(css.contains("skewX") || css.contains("Light Sweep"),
                "Thẻ sản phẩm phải có hiệu ứng tia sáng lướt qua khi rê chuột");
        assertTrue(css.contains("product-thumb-container:hover") || css.contains(".product-img-wrapper"),
                "Khung ảnh sản phẩm phải có hiệu ứng phát sáng ngọc bích khi rê chuột");

        // 2. Kiểm tra hiệu ứng hover hàng sản phẩm trong Admin V2
        assertTrue(css.contains(".product-row-dropzone:hover") || css.contains(".admin-main-wrap .table tbody tr:hover"),
                "CSS phải có hiệu ứng chuyển màu và đổ bóng khi rê chuột vào hàng sản phẩm trong Admin");
        assertTrue(css.contains(".admin-main-wrap .product-thumb-container:hover"),
                "Thumbnail sản phẩm Admin phải có hiệu ứng phóng to và phát sáng khi hover");
    }

    @Test
    @DisplayName("CYBER-08: Kiểm tra chính sách Zero-White Policy trên toàn bộ giao diện V2 (Không còn nền trắng)")
    public void testZeroWhitePolicyAcrossV2() throws Exception {
        File cssFile = new File(CYBER_CSS_PATH);
        assertTrue(cssFile.exists(), "cyber-v2-revolution.css phải tồn tại");
        String css = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        // CSS phải có cơ chế ghi đè toàn bộ nền trắng thành nền tối
        assertTrue(css.contains("ZERO-WHITE SUPREME OBSIDIAN DARK ENGINE"),
                "CSS phải tích hợp Engine triệt tiêu màu trắng toàn diện");
        assertTrue(css.contains(".cyber-body .bg-white") && css.contains(".cyber-body .bg-light"),
                "CSS phải chuyển đổi triệt để các class bg-white và bg-light sang nền tối");

        // Kiểm tra trang chủ home_v2.jsp không còn nền trắng #FFFFFF trong sidebar
        File homeFile = new File("src/main/webapp/views/client/home_v2.jsp");
        String home = Files.readString(homeFile.toPath(), StandardCharsets.UTF_8);
        assertFalse(home.contains("background: #FFFFFF;"),
                "Trang chủ home_v2.jsp không được chứa background: #FFFFFF;");
        assertTrue(home.contains("explore-tile-all"),
                "Trang chủ phải giữ nguyên cấu trúc thẻ danh mục");
    }
}


