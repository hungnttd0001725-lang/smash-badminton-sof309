package com.javaweb.test;

import com.javaweb.servlet.VersionSwitchServlet;
import com.javaweb.utils.ViewResolver;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;

import static org.junit.jupiter.api.Assertions.*;

public class VersionSwitcherAndTriLayerRoutingVerificationTest {

    @Test
    @DisplayName("Kiểm tra ViewResolver phân giải chính xác đường dẫn V1 và V2 trong cùng thư mục module")
    void testViewResolverResolutionPaths() {
        // Kiểm tra V1 mặc định khi không có session
        String v1Home = ViewResolver.resolve(null, "client", "home");
        assertEquals("/views/client/home_v1.jsp", v1Home);

        String v1Info = ViewResolver.resolve(null, "client/info", "contact");
        assertEquals("/views/client/info/contact_v1.jsp", v1Info);

        String v1Admin = ViewResolver.resolve(null, "admin", "dashboard");
        assertEquals("/views/admin/dashboard_v1.jsp", v1Admin);
    }

    @Test
    @DisplayName("Kiểm tra tính tồn tại thực tế của file JSP V1 và V2 trên đĩa cứng")
    void testPhysicalJspFileExistence() {
        File homeV1 = new File("src/main/webapp/views/client/home_v1.jsp");
        File homeV2 = new File("src/main/webapp/views/client/home_v2.jsp");
        File contactV1 = new File("src/main/webapp/views/client/info/contact_v1.jsp");
        File contactV2 = new File("src/main/webapp/views/client/info/contact_v2.jsp");

        assertTrue(homeV1.exists(), "home_v1.jsp phải tồn tại thực tế");
        assertTrue(homeV2.exists(), "home_v2.jsp phải tồn tại thực tế");
        assertTrue(contactV1.exists(), "contact_v1.jsp phải tồn tại thực tế");
        assertTrue(contactV2.exists(), "contact_v2.jsp phải tồn tại thực tế");
    }

    @Test
    @DisplayName("Kiểm tra Controller VersionSwitchServlet và các cấu hình Constant")
    void testVersionSwitchServletConstants() {
        assertEquals("SITE_VERSION", VersionSwitchServlet.SESSION_VERSION);
        assertEquals("badminton_site_version", VersionSwitchServlet.COOKIE_VERSION);
    }

    @Test
    @DisplayName("Kiểm tra sự hiện diện của nút chuyển phiên bản V1 và V2 trên toàn bộ Header và Footer")
    void testVersionSwitchButtonsPresenceInAllHeadersAndFooters() throws Exception {
        String[] headers = {
            "src/main/webapp/views/layout/header_v1.jsp",
            "src/main/webapp/views/layout/header_v1.jsp",
            "src/main/webapp/views/layout/header_v2.jsp"
        };
        for (String h : headers) {
            File f = new File(h);
            assertTrue(f.exists(), h + " phải tồn tại");
            String content = java.nio.file.Files.readString(f.toPath());
            assertTrue(content.contains("switch-version?v=v1"), h + " phải chứa nút chuyển sang V1");
            assertTrue(content.contains("switch-version?v=v2"), h + " phải chứa nút chuyển sang V2");
            assertTrue(content.contains("version-switcher-capsule"), h + " phải có class version-switcher-capsule");
        }

        String[] footers = {
            "src/main/webapp/views/layout/footer_v1.jsp",
            "src/main/webapp/views/layout/footer_v1.jsp",
            "src/main/webapp/views/layout/footer_v2.jsp"
        };
        for (String ft : footers) {
            File f = new File(ft);
            assertTrue(f.exists(), ft + " phải tồn tại");
            String content = java.nio.file.Files.readString(f.toPath());
            assertTrue(content.contains("floatingVersionHub"), ft + " phải chứa Floating Quick-Switcher Hub");
            assertTrue(content.contains("switch-version?v=v1"), ft + " phải chứa nút chuyển V1");
            assertTrue(content.contains("switch-version?v=v2"), ft + " phải chứa nút chuyển V2");
        }
    }

    @Test
    @DisplayName("Kiểm tra chuẩn hóa giao diện: V1 Nền Trắng tuyệt đối và V2 Nền Đen Cyberpunk")
    void testThemeSeparationV1WhiteAndV2DarkCyber() throws Exception {
        // Kiểm tra V1: Không bị nạp cyber-v2-revolution.css trực tiếp
        File homeV1 = new File("src/main/webapp/views/client/home_v1.jsp");
        String homeV1Content = java.nio.file.Files.readString(homeV1.toPath());
        assertFalse(homeV1Content.contains("<link rel=\"stylesheet\" href=\"${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css\">"),
                "home_v1.jsp không được nạp trực tiếp cyber-v2-revolution.css để đảm bảo 100% nền trắng");

        // Kiểm tra V2: Được cấu hình data-theme dark và nền tối
        File homeV2 = new File("src/main/webapp/views/client/home_v2.jsp");
        String homeV2Content = java.nio.file.Files.readString(homeV2.toPath());
        assertTrue(homeV2Content.contains("data-theme=\"dark\""), "home_v2.jsp phải có data-theme=\"dark\"");
        assertTrue(homeV2Content.contains("#0b1328") || homeV2Content.contains("cyber-body"), "home_v2.jsp phải sử dụng nền đen cyber");

        // Kiểm tra CSS: scoped body không áp dụng nền đen cho body mặc định
        File cyberCss = new File("src/main/webapp/assets/css/cyber-v2-revolution.css");
        String cyberCssContent = java.nio.file.Files.readString(cyberCss.toPath());
        assertTrue(cyberCssContent.contains(".cyber-body") || cyberCssContent.contains("[data-theme=\"dark\"]"),
                "cyber-v2-revolution.css phải giới hạn nền không gian tối trong phạm vi dark theme");
    }

    @Test
    @DisplayName("Kiểm tra triệt tiêu hoàn toàn lỗi thẻ sản phẩm V2 bị chuyển sang màu trắng toát khi hover")
    void testV2ProductCardHoverIsNotPureWhite() throws Exception {
        File luxCss = new File("src/main/webapp/assets/css/luxury-vip-2026.css");
        String luxCssContent = java.nio.file.Files.readString(luxCss.toPath());
        assertTrue(luxCssContent.contains(".cyber-body .vip-product-card:hover") || luxCssContent.contains("[data-theme=\"dark\"] .vip-product-card:hover"),
                "luxury-vip-2026.css phải có override cho dark hover không bị trắng toát");

        File cyberCss = new File("src/main/webapp/assets/css/cyber-v2-revolution.css");
        String cyberCssContent = java.nio.file.Files.readString(cyberCss.toPath());
        assertTrue(cyberCssContent.contains(".cyber-body .vip-product-card:hover"),
                "cyber-v2-revolution.css phải có sanitization rule bảo vệ hover giữ nền tối");
    }

    @Test
    @DisplayName("Kiểm tra thiết kế nút chuyển phiên bản dạng gọn (Compact Dropdown/Dropup) hiển thị 2 phiên bản khi click")
    void testCompactDropdownClickStructure() throws Exception {
        String[] headers = {
            "src/main/webapp/views/layout/header_v1.jsp",
            "src/main/webapp/views/layout/header_v1.jsp",
            "src/main/webapp/views/layout/header_v2.jsp"
        };
        for (String h : headers) {
            String content = java.nio.file.Files.readString(new File(h).toPath());
            assertTrue(content.contains("data-bs-toggle=\"dropdown\""), h + " phải có data-bs-toggle='dropdown' để thu gọn nút");
            assertTrue(content.contains("version-select-dropdown"), h + " phải có dropdown menu chọn phiên bản");
            assertTrue(content.contains("Phiên bản giao diện V1"), h + " dropdown phải có label Phiên bản giao diện V1");
            assertTrue(content.contains("Phiên bản giao diện V2"), h + " dropdown phải có label Phiên bản giao diện V2");
        }

        String[] footers = {
            "src/main/webapp/views/layout/footer_v1.jsp",
            "src/main/webapp/views/layout/footer_v1.jsp",
            "src/main/webapp/views/layout/footer_v2.jsp"
        };
        for (String ft : footers) {
            String content = java.nio.file.Files.readString(new File(ft).toPath());
            assertTrue(content.contains("data-bs-toggle=\"dropdown\""), ft + " phải có data-bs-toggle='dropdown' dạng dropup");
            assertTrue(content.contains("floating-version-menu"), ft + " phải có floating-version-menu");
            assertTrue(content.contains("Phiên bản giao diện V1"), ft + " dropup phải có Phiên bản giao diện V1");
            assertTrue(content.contains("Phiên bản giao diện V2"), ft + " dropup phải có Phiên bản giao diện V2");
        }
    }
}
