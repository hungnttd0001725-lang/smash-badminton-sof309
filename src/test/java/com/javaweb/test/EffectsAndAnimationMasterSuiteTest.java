package com.javaweb.test;

import com.javaweb.servlet.EffectsServlet;
import com.javaweb.utils.ViewResolver;
import jakarta.servlet.annotation.WebServlet;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.Arrays;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm thử hệ thống hiệu ứng UI/UX & Animation Website (WiWeb Style 2026)")
public class EffectsAndAnimationMasterSuiteTest {

    @Test
    @DisplayName("1. Xác thực cấu hình EffectsServlet và Annotation WebServlet")
    void testEffectsServletRoutingAndAnnotations() {
        Class<EffectsServlet> servletClass = EffectsServlet.class;
        assertTrue(servletClass.isAnnotationPresent(WebServlet.class), "EffectsServlet phải có annotation @WebServlet");

        WebServlet webServlet = servletClass.getAnnotation(WebServlet.class);
        String[] urlPatterns = webServlet.urlPatterns();
        assertTrue(Arrays.asList(urlPatterns).contains("/effects"), "urlPatterns phải chứa /effects");
        assertTrue(Arrays.asList(urlPatterns).contains("/effects-demo"), "urlPatterns phải chứa /effects-demo");
    }

    @Test
    @DisplayName("2. Kiểm tra tính đầy đủ của file effects.css cho toàn bộ 6 nhóm hiệu ứng tiêu biểu và nâng cao")
    void testEffectsCssExistenceAndRuleCompleteness() throws IOException {
        File cssFile = new File("src/main/webapp/assets/css/effects.css");
        assertTrue(cssFile.exists(), "File effects.css phải tồn tại tại src/main/webapp/assets/css/effects.css");

        String cssContent = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        // Nhóm 1: Nút bấm (Button effects)
        assertTrue(cssContent.contains(".eff-btn-glow"), "effects.css phải chứa .eff-btn-glow (Nút viền Neon)");
        assertTrue(cssContent.contains(".eff-btn-cyber"), "effects.css phải chứa .eff-btn-cyber (Nút Cyberpunk)");
        assertTrue(cssContent.contains(".eff-btn-liquid"), "effects.css phải chứa .eff-btn-liquid (Nút lượn sóng)");
        assertTrue(cssContent.contains(".eff-btn-3d-push"), "effects.css phải chứa .eff-btn-3d-push (Nút dập nổi 3D)");
        assertTrue(cssContent.contains(".eff-btn-shimmer"), "effects.css phải chứa .eff-btn-shimmer (Nút quét sáng)");
        assertTrue(cssContent.contains(".eff-btn-glass"), "effects.css phải chứa .eff-btn-glass (Nút kính mờ Acrylic)");
        assertTrue(cssContent.contains(".eff-btn-plane"), "effects.css phải chứa .eff-btn-plane (Nút máy bay giấy)");
        assertTrue(cssContent.contains(".eff-btn-pixel"), "effects.css phải chứa .eff-btn-pixel (Nút 8-bit Arcade)");

        // Nhóm 2: Tải trang (Loaders)
        assertTrue(cssContent.contains(".eff-loader-dna"), "effects.css phải chứa .eff-loader-dna (3D DNA Helix)");
        assertTrue(cssContent.contains(".eff-loader-infinity"), "effects.css phải chứa .eff-loader-infinity (Infinity Pulse)");
        assertTrue(cssContent.contains(".eff-loader-shuttlecock"), "effects.css phải chứa .eff-loader-shuttlecock (Cầu lông smash)");
        assertTrue(cssContent.contains(".eff-loader-liquid-ring"), "effects.css phải chứa .eff-loader-liquid-ring (Liquid Ring)");
        assertTrue(cssContent.contains(".eff-loader-radar"), "effects.css phải chứa .eff-loader-radar (Radar Scanner)");
        assertTrue(cssContent.contains(".eff-loader-dots-wave"), "effects.css phải chứa .eff-loader-dots-wave (Bouncing Dots Wave)");
        assertTrue(cssContent.contains(".eff-loader-cube"), "effects.css phải chứa .eff-loader-cube (3D Rolling Cube)");

        // Nhóm 3: Công tắc (Switches)
        assertTrue(cssContent.contains(".eff-toggle-daynight"), "effects.css phải chứa .eff-toggle-daynight (Công tắc ngày/đêm)");
        assertTrue(cssContent.contains(".eff-toggle-skeuo"), "effects.css phải chứa .eff-toggle-skeuo (3D Skeuomorphic metal)");
        assertTrue(cssContent.contains(".eff-toggle-jelly-wrap"), "effects.css phải chứa .eff-toggle-jelly-wrap (Công tắc thạch co giãn)");
        assertTrue(cssContent.contains(".eff-toggle-ios-wrap"), "effects.css phải chứa .eff-toggle-ios-wrap (Công tắc Apple iOS)");

        // Nhóm 4: Thẻ 3D & Flip
        assertTrue(cssContent.contains(".eff-card-3d-tilt"), "effects.css phải chứa .eff-card-3d-tilt (Thẻ 3D Holographic)");
        assertTrue(cssContent.contains(".eff-card-flip-wrap"), "effects.css phải chứa .eff-card-flip-wrap (Thẻ lật 2 mặt 3D)");
        assertTrue(cssContent.contains(".eff-card-glass-ambient"), "effects.css phải chứa .eff-card-glass-ambient (Thẻ kính mờ đa tầng)");
        assertTrue(cssContent.contains(".eff-card-spotlight"), "effects.css phải chứa .eff-card-spotlight (Thẻ đèn rọi Spotlight)");

        // Nhóm 5: Biểu mẫu (Inputs)
        assertTrue(cssContent.contains(".eff-input-floating"), "effects.css phải chứa .eff-input-floating (Input nhãn bay)");
        assertTrue(cssContent.contains(".eff-checkbox-wrap"), "effects.css phải chứa .eff-checkbox-wrap (Checkbox animated SVG)");
        assertTrue(cssContent.contains(".eff-password-box"), "effects.css phải chứa .eff-password-box (Ô mật khẩu ẩn hiện)");
        assertTrue(cssContent.contains(".eff-search-box"), "effects.css phải chứa .eff-search-box (Thanh tìm kiếm bung rộng)");

        // Nhóm 6: Chữ & Nền động
        assertTrue(cssContent.contains(".eff-text-glitch"), "effects.css phải chứa .eff-text-glitch (Chữ RGB Glitch)");
        assertTrue(cssContent.contains(".eff-text-gold"), "effects.css phải chứa .eff-text-gold (Chữ ánh kim Metallic Gold)");
        assertTrue(cssContent.contains(".eff-typewriter-box"), "effects.css phải chứa .eff-typewriter-box (Hộp chữ đánh máy)");
        assertTrue(cssContent.contains(".eff-text-flicker"), "effects.css phải chứa .eff-text-flicker (Chữ Neon nhấp nháy)");
        assertTrue(cssContent.contains(".eff-text-3d-shadow"), "effects.css phải chứa .eff-text-3d-shadow (Chữ 3D đổ bóng khối)");

        // Nhóm đặc biệt chuẩn WiWeb (WiWeb Signature Effects)
        assertTrue(cssContent.contains(".eff-btn-next-arrow"), "effects.css phải chứa .eff-btn-next-arrow (Nút mũi tên tuần tự)");
        assertTrue(cssContent.contains(".eff-btn-hover-fill"), "effects.css phải chứa .eff-btn-hover-fill (Nút tràn màu cạnh nghiêng)");
        assertTrue(cssContent.contains(".eff-loader-three-body"), "effects.css phải chứa .eff-loader-three-body (Three-Body Orbital Gravity)");
        assertTrue(cssContent.contains(".eff-loader-minimal-pill"), "effects.css phải chứa .eff-loader-minimal-pill (Tiến trình viên thuốc tối giản)");
        assertTrue(cssContent.contains(".eff-toggle-hamburger-x"), "effects.css phải chứa .eff-toggle-hamburger-x (Menu Hamburger biến hình)");
        assertTrue(cssContent.contains(".eff-checkbox-heart"), "effects.css phải chứa .eff-checkbox-heart (Love Checked Heart Checkbox)");
        assertTrue(cssContent.contains(".eff-card-ribbon-badge"), "effects.css phải chứa .eff-card-ribbon-badge (Thẻ dải băng góc chéo)");
        assertTrue(cssContent.contains(".eff-card-wave-liquid"), "effects.css phải chứa .eff-card-wave-liquid (Thẻ sóng nước chuyển động)");
    }

    @Test
    @DisplayName("3. Kiểm tra tính đầy đủ của file effects.js xử lý tương tác DOM đa dạng")
    void testEffectsJsLogicAndEventHandlers() throws IOException {
        File jsFile = new File("src/main/webapp/assets/js/effects.js");
        assertTrue(jsFile.exists(), "File effects.js phải tồn tại tại src/main/webapp/assets/js/effects.js");

        String jsContent = Files.readString(jsFile.toPath(), StandardCharsets.UTF_8);

        assertTrue(jsContent.contains("init3DTiltCards"), "effects.js phải chứa logic init3DTiltCards");
        assertTrue(jsContent.contains("initRippleButtons"), "effects.js phải chứa logic initRippleButtons");
        assertTrue(jsContent.contains("initTypewriter"), "effects.js phải chứa logic initTypewriter");
        assertTrue(jsContent.contains("initCategoryFilter"), "effects.js phải chứa logic initCategoryFilter");
        assertTrue(jsContent.contains("initCodeCopy"), "effects.js phải chứa logic initCodeCopy");
        assertTrue(jsContent.contains("initDayNightSwitch"), "effects.js phải chứa logic initDayNightSwitch");
        assertTrue(jsContent.contains("initInteractiveCanvas"), "effects.js phải chứa logic initInteractiveCanvas");
        assertTrue(jsContent.contains("initSpotlightCards"), "effects.js phải chứa logic initSpotlightCards");
        assertTrue(jsContent.contains("initPasswordEyeToggles"), "effects.js phải chứa logic initPasswordEyeToggles");
        assertTrue(jsContent.contains("initHamburgerToggles"), "effects.js phải chứa logic initHamburgerToggles");
    }

    @Test
    @DisplayName("4. Kiểm tra file JSP Demo đường dẫn động chuẩn contextPath và không dùng hardcode path")
    void testEffectsJspStructureAndContextPaths() throws IOException {
        File jspV1 = new File("src/main/webapp/views/client/effects_demo_v1.jsp");
        File jspV2 = new File("src/main/webapp/views/client/effects_demo_v2.jsp");

        assertTrue(jspV1.exists(), "effects_demo_v1.jsp phải tồn tại");
        assertTrue(jspV2.exists(), "effects_demo_v2.jsp phải tồn tại");

        String v1Content = Files.readString(jspV1.toPath(), StandardCharsets.UTF_8);
        String v2Content = Files.readString(jspV2.toPath(), StandardCharsets.UTF_8);

        // Chuẩn đường dẫn động
        assertTrue(v1Content.contains("${pageContext.request.contextPath}/assets/css/effects.css"), "V1 phải nhúng effects.css qua contextPath");
        assertTrue(v1Content.contains("${pageContext.request.contextPath}/assets/js/effects.js"), "V1 phải nhúng effects.js qua contextPath");
        assertTrue(v2Content.contains("${pageContext.request.contextPath}/assets/css/effects.css"), "V2 phải nhúng effects.css qua contextPath");
        assertTrue(v2Content.contains("${pageContext.request.contextPath}/assets/js/effects.js"), "V2 phải nhúng effects.js qua contextPath");

        // Nhúng layout header & footer
        assertTrue(v1Content.contains("<jsp:include page=\"/views/layout/header_v1.jsp\" />"), "V1 phải nhúng header_v1.jsp");
        assertTrue(v1Content.contains("<jsp:include page=\"/views/layout/footer_v1.jsp\" />"), "V1 phải nhúng footer_v1.jsp");
        assertTrue(v2Content.contains("<jsp:include page=\"/views/layout/header_v2.jsp\" />"), "V2 phải nhúng header_v2.jsp");
        assertTrue(v2Content.contains("<jsp:include page=\"/views/layout/footer_v2.jsp\" />"), "V2 phải nhúng footer_v2.jsp");
    }

    @Test
    @DisplayName("5. Kiểm tra phân giải ViewResolver cho baseName effects_demo")
    void testViewResolverResolutionForEffectsDemo() {
        String defaultPath = ViewResolver.resolve(null, "client", "effects_demo");
        assertEquals("/views/client/effects_demo_v1.jsp", defaultPath, "Đường dẫn mặc định phải trỏ về effects_demo_v1.jsp");
    }

    @Test
    @DisplayName("6. Xác thực tích hợp toàn hệ thống (Header, Footer, Menu & Trang sản phẩm)")
    void testSystemWideEffectsIntegration() throws IOException {
        // 1. Header V1 & V2 phải có link effects.css và menu /effects
        String headerV1 = Files.readString(new File("src/main/webapp/views/layout/header_v1.jsp").toPath(), StandardCharsets.UTF_8);
        String headerV2 = Files.readString(new File("src/main/webapp/views/layout/header_v2.jsp").toPath(), StandardCharsets.UTF_8);
        assertTrue(headerV1.contains("effects.css"), "header_v1.jsp phải nhúng effects.css");
        assertTrue(headerV1.contains("/effects"), "header_v1.jsp phải chứa liên kết /effects trong menu");
        assertTrue(headerV2.contains("effects.css"), "header_v2.jsp phải nhúng effects.css");
        assertTrue(headerV2.contains("/effects"), "header_v2.jsp phải chứa liên kết /effects trong menu");

        // 2. Footer V1 & V2 phải có script effects.js
        String footerV1 = Files.readString(new File("src/main/webapp/views/layout/footer_v1.jsp").toPath(), StandardCharsets.UTF_8);
        String footerV2 = Files.readString(new File("src/main/webapp/views/layout/footer_v2.jsp").toPath(), StandardCharsets.UTF_8);
        assertTrue(footerV1.contains("effects.js"), "footer_v1.jsp phải nhúng effects.js");
        assertTrue(footerV2.contains("effects.js"), "footer_v2.jsp phải nhúng effects.js");

        // 3. Trang chi tiết sản phẩm V1 & V2 đã tích hợp hiệu ứng
        String detailV1 = Files.readString(new File("src/main/webapp/views/client/product_detail_v1.jsp").toPath(), StandardCharsets.UTF_8);
        String detailV2 = Files.readString(new File("src/main/webapp/views/client/product_detail_v2.jsp").toPath(), StandardCharsets.UTF_8);
        assertTrue(detailV1.contains("eff-btn-shimmer"), "product_detail_v1.jsp phải áp dụng eff-btn-shimmer");
        assertTrue(detailV2.contains("eff-btn-shimmer"), "product_detail_v2.jsp phải áp dụng eff-btn-shimmer");

        // 4. Trang chủ V1 & V2 đã tích hợp hiệu ứng nút Mua Ngay
        String homeV1 = Files.readString(new File("src/main/webapp/views/client/home_v1.jsp").toPath(), StandardCharsets.UTF_8);
        String homeV2 = Files.readString(new File("src/main/webapp/views/client/home_v2.jsp").toPath(), StandardCharsets.UTF_8);
        assertTrue(homeV1.contains("eff-btn-shimmer"), "home_v1.jsp phải áp dụng eff-btn-shimmer");
        assertTrue(homeV2.contains("eff-btn-shimmer"), "home_v2.jsp phải áp dụng eff-btn-shimmer");
    }
}
