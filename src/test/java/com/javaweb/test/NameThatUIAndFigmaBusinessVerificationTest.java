package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Xác thực tích hợp NameThatUI & Figma Community Business Web Templates")
public class NameThatUIAndFigmaBusinessVerificationTest {

    @Test
    @DisplayName("1. Kiểm tra bộ token Figma Community Business & Ecommerce trong luxury-vip-2026.css")
    void testFigmaBusinessTokensInCss() throws Exception {
        File cssFile = new File("src/main/webapp/assets/css/luxury-vip-2026.css");
        assertTrue(cssFile.exists(), "luxury-vip-2026.css phải tồn tại");

        String content = Files.readString(cssFile.toPath());
        assertTrue(content.contains(".figma-bento-container"), "Phải có .figma-bento-container");
        assertTrue(content.contains(".figma-bento-cell"), "Phải có .figma-bento-cell");
        assertTrue(content.contains(".figma-kpi-card"), "Phải có .figma-kpi-card");
        assertTrue(content.contains(".figma-trust-ribbon"), "Phải có .figma-trust-ribbon");
        assertTrue(content.contains(".figma-spec-pill"), "Phải có .figma-spec-pill");
        assertTrue(content.contains(".figma-brand-wall"), "Phải có .figma-brand-wall");
    }

    @Test
    @DisplayName("2. Kiểm tra bộ token NameThatUI (namethatui.com) trong luxury-vip-2026.css")
    void testNameThatUITokensInCss() throws Exception {
        String content = Files.readString(Paths.get("src/main/webapp/assets/css/luxury-vip-2026.css"));
        assertTrue(content.contains(".vibe-aurora-mesh"), "Phải có .vibe-aurora-mesh");
        assertTrue(content.contains(".vibe-glass-panel"), "Phải có .vibe-glass-panel");
        assertTrue(content.contains(".vibe-glass-card"), "Phải có .vibe-glass-card");
        assertTrue(content.contains(".vibe-segmented-control"), "Phải có .vibe-segmented-control");
        assertTrue(content.contains(".vibe-floating-dock"), "Phải có .vibe-floating-dock");
        assertTrue(content.contains(".vibe-pulse-ring"), "Phải có .vibe-pulse-ring");
    }

    @Test
    @DisplayName("3. Kiểm tra trang chủ home.jsp tích hợp chuẩn Figma Business & NameThatUI")
    void testHomePageFigmaAndNameThatUIIntegration() throws Exception {
        String home = Files.readString(Paths.get("src/main/webapp/views/client/home_v1.jsp"));
        assertTrue(home.contains("vibe-aurora-mesh"), "home.jsp phải chứa vibe-aurora-mesh");
        assertTrue(home.contains("figma-kpi-card"), "home.jsp phải chứa figma-kpi-card");
        assertTrue(home.contains("figma-trust-ribbon"), "home.jsp phải chứa figma-trust-ribbon");
        assertTrue(home.contains("figma-brand-wall"), "home.jsp phải chứa figma-brand-wall");
        assertTrue(home.contains("vibe-floating-dock"), "home.jsp phải chứa vibe-floating-dock");
    }

    @Test
    @DisplayName("4. Kiểm tra trang danh sách sản phẩm product_list.jsp có Segmented Pills và Floating Dock")
    void testProductListPageSegmentedControlAndFloatingDock() throws Exception {
        String productList = Files.readString(Paths.get("src/main/webapp/views/client/product_list_v1.jsp"));
        assertTrue(productList.contains("vibe-segmented-control"), "product_list.jsp phải có vibe-segmented-control");
        assertTrue(productList.contains("vibe-glass-card"), "product_list.jsp phải có vibe-glass-card");
        assertTrue(productList.contains("vibe-pulse-ring"), "product_list.jsp phải có vibe-pulse-ring");
        assertTrue(productList.contains("vibe-floating-dock"), "product_list.jsp phải có vibe-floating-dock");
    }

    @Test
    @DisplayName("5. Kiểm tra trang giỏ hàng và bảo hành có Glossy Glass và Floating Dock")
    void testCartAndWarrantyPagesUpgrade() throws Exception {
        String cart = Files.readString(Paths.get("src/main/webapp/views/client/cart_v1.jsp"));
        assertTrue(cart.contains("vibe-glass-panel"), "cart.jsp phải có vibe-glass-panel");
        assertTrue(cart.contains("vibe-btn-primary"), "cart.jsp phải có vibe-btn-primary");
        assertTrue(cart.contains("vibe-floating-dock"), "cart.jsp phải có vibe-floating-dock");

        String warranty = Files.readString(Paths.get("src/main/webapp/views/client/warranty_claim_v1.jsp"));
        assertTrue(warranty.contains("search-glass-box"), "warranty_claim.jsp phải có search-glass-box");
        assertTrue(warranty.contains("vibe-floating-dock"), "warranty_claim.jsp phải có vibe-floating-dock");
    }

    @Test
    @DisplayName("6. Kiểm tra bố cục Bento 3.0 đẳng cấp và bóng khí icon gradient trên home.jsp")
    void testHomePageBentoGridAndLayoutPolish() throws Exception {
        String home = Files.readString(Paths.get("src/main/webapp/views/client/home_v1.jsp"));
        assertTrue(home.contains("figma-trust-icon-bubble"), "home.jsp phải có bóng khí icon gradient figma-trust-icon-bubble");
        assertTrue(home.contains("figma-kpi-text-wrap"), "home.jsp phải có khối text figma-kpi-text-wrap");
        assertTrue(home.contains("sidebar-icon-chip"), "home.jsp sidebar phải có chip icon sidebar-icon-chip");
        assertTrue(home.contains("bs-icon-bubble"), "home.jsp bottom service bar phải có bs-icon-bubble");
        assertTrue(home.contains("luxury-vip-2026.css?v="), "home.jsp phải có query parameter chống cache CSS");
    }
}
