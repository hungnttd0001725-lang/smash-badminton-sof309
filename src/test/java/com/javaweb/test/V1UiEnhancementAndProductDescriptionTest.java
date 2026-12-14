package com.javaweb.test;

import com.javaweb.service.ProductDescriptionUpdateService;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

public class V1UiEnhancementAndProductDescriptionTest {

    @Test
    @DisplayName("Verify account_sidebar_v1.jsp has constrained avatar dimensions and prevents overflow")
    public void testAccountSidebarV1AvatarConstraints() throws IOException {
        Path sidebarPath = Paths.get("src/main/webapp/views/layout/account_sidebar_v1.jsp");
        Assertions.assertTrue(Files.exists(sidebarPath), "account_sidebar_v1.jsp must exist");

        String content = Files.readString(sidebarPath, StandardCharsets.UTF_8);

        // Check avatar dimension constraints in CSS
        Assertions.assertTrue(content.contains("width: 110px !important;"), "Avatar width must be 110px");
        Assertions.assertTrue(content.contains("height: 110px !important;"), "Avatar height must be 110px");
        Assertions.assertTrue(content.contains("overflow: hidden !important;"), "Avatar container must have overflow: hidden");

        // Check img tag defensive styling
        Assertions.assertTrue(content.contains("sidebarV1AvatarImg"), "Must contain sidebarV1AvatarImg");
        Assertions.assertTrue(content.contains("object-fit: cover"), "Img must have object-fit: cover");
    }

    @Test
    @DisplayName("Verify product_detail_v1.jsp contains high-contrast metrics, description and customizer studio")
    public void testProductDetailV1Elements() throws IOException {
        Path jspPath = Paths.get("src/main/webapp/views/client/product_detail_v1.jsp");
        Assertions.assertTrue(Files.exists(jspPath), "product_detail_v1.jsp must exist");

        String content = Files.readString(jspPath, StandardCharsets.UTF_8);

        // Tech metrics
        Assertions.assertTrue(content.contains("RACKET TECH METRICS"), "Must contain RACKET TECH METRICS");
        Assertions.assertTrue(content.contains("Smash Power"), "Must contain Smash Power meter");

        // 3-sentence database description overview
        Assertions.assertTrue(content.contains("Mô Tả &amp; Đặc Tính Thực Chiến (Từ Database):"), "Must contain database description header");
        Assertions.assertTrue(content.contains("product.moTa"), "Must reference product.moTa");

        // Customizer studio attached below product
        Assertions.assertTrue(content.contains("vip-customizer-studio"), "Must contain vip-customizer-studio");
        Assertions.assertTrue(content.contains("Phòng Thiết Kế Đan Cước &amp; Tùy Biến Vợt"), "Must contain Studio Title");
        Assertions.assertTrue(content.contains("LIVE 3D WIREFRAME"), "Must contain LIVE 3D WIREFRAME badge");
        Assertions.assertTrue(content.contains("wireframeRacketSvg"), "Must contain SVG wireframe racket");
        Assertions.assertTrue(content.contains("applyCustomizerToCart"), "Must contain applyCustomizerToCart function");
    }

    @Test
    @DisplayName("Verify ProductDescriptionUpdateService generates authentic 3-sentence descriptions")
    public void testProductDescriptionGeneration() {
        String desc = ProductDescriptionUpdateService.generateThreeSentenceDescription(
                "Li-Ning Aeronaut 9000C", "Li-Ning", "Cân bằng", "Trung bình", "Carbon Fiber", "5U (75-79g)"
        );

        Assertions.assertNotNull(desc, "Description must not be null");
        Assertions.assertTrue(desc.length() > 100, "Description should be detailed (> 100 characters)");
        Assertions.assertTrue(desc.contains("Aeronaut") || desc.contains("Khung"), "Must contain relevant racquet terminology");

        // Dynamic generation for unknown racket
        String dynamicDesc = ProductDescriptionUpdateService.generateThreeSentenceDescription(
                "Vợt Test Pro", "Yonex", "Thiên công", "Cứng", "Nano Carbon", "4U (80-84g)"
        );
        Assertions.assertNotNull(dynamicDesc);
        Assertions.assertTrue(dynamicDesc.contains("Yonex"));
        Assertions.assertTrue(dynamicDesc.contains("smash"));
        Assertions.assertTrue(dynamicDesc.contains("30 lbs"));
    }

    @Test
    @DisplayName("Verify luxury-vip-2026.css has light theme king-stock-meter-wrap")
    public void testKingStockMeterWrapCss() throws IOException {
        Path cssPath = Paths.get("src/main/webapp/assets/css/luxury-vip-2026.css");
        Assertions.assertTrue(Files.exists(cssPath), "luxury-vip-2026.css must exist");

        String content = Files.readString(cssPath, StandardCharsets.UTF_8);
        Assertions.assertTrue(content.contains(".king-stock-meter-wrap"), "Must style .king-stock-meter-wrap");
        Assertions.assertTrue(content.contains("background: #f8fafc !important;"), "Must use #f8fafc for light mode");
    }
}
