package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;

import static org.junit.jupiter.api.Assertions.assertTrue;

@DisplayName("Xác thực Triển khai Hệ Thống Vua Giao Diện 2026 (The King of UI - Hyper-Luxury)")
public class KingUI2026ImplementationVerificationTest {

    @Test
    @DisplayName("Kiểm tra toàn bộ Bộ Token & Component Vua Giao Diện trong luxury-vip-2026.css")
    void testKingUIDesignTokensAndComponentsInCss() throws IOException {
        Path cssPath = Path.of("src/main/webapp/assets/css/luxury-vip-2026.css");
        assertTrue(Files.exists(cssPath), "Tệp luxury-vip-2026.css phải tồn tại trong assets/css/");

        String cssContent = Files.readString(cssPath, StandardCharsets.UTF_8);

        // Core Tokens
        assertTrue(cssContent.contains("--king-obsidian-bg"), "Phải chứa token nền Deep Space Obsidian");
        assertTrue(cssContent.contains("--king-surface-glass"), "Phải chứa token mặt kính Liquid Glass");
        assertTrue(cssContent.contains("--king-mint-emerald"), "Phải chứa token màu xanh ngọc lục bảo phát sáng");
        assertTrue(cssContent.contains("--king-electric-cyan"), "Phải chứa token màu xanh Cyber Cyan");
        assertTrue(cssContent.contains("--king-mesh-hero"), "Phải chứa token Kinetic Mesh Hero");

        // King UI Core Components
        assertTrue(cssContent.contains(".king-glass-panel"), "Phải có class mặt kính .king-glass-panel");
        assertTrue(cssContent.contains(".king-badge-hologram"), "Phải có huy hiệu Hologram .king-badge-hologram");
        assertTrue(cssContent.contains(".king-glow-btn"), "Phải có nút bấm lực học phát sáng .king-glow-btn");
        assertTrue(cssContent.contains(".king-ghost-btn"), "Phải có nút kính bóng mờ .king-ghost-btn");
        assertTrue(cssContent.contains(".king-shimmer-text"), "Phải có hiệu ứng chữ ánh kim chuyển động .king-shimmer-text");
        assertTrue(cssContent.contains(".king-racket-hud"), "Phải có thanh HUD thông số vợt .king-racket-hud");
    }

    @Test
    @DisplayName("Kiểm tra tính tương thích và bảo tồn các hệ thống UI tiền nhiệm (Zero-Regression)")
    void testZeroRegressionAcrossPredecessorTokens() throws IOException {
        Path cssPath = Path.of("src/main/webapp/assets/css/luxury-vip-2026.css");
        String cssContent = Files.readString(cssPath, StandardCharsets.UTF_8);

        assertTrue(cssContent.contains(".figma-bento-container"), "Hệ thống Bento Figma phải được bảo toàn");
        assertTrue(cssContent.contains(".vibe-aurora-mesh"), "Hệ thống Vibe Aurora Mesh phải được bảo toàn");
        assertTrue(cssContent.contains(".vip-product-card"), "Thẻ sản phẩm VIP phải được bảo toàn");
        assertTrue(cssContent.contains("cardBorderSpin"), "Hiệu ứng viền xoay đa sắc phải được bảo toàn");
    }

    @Test
    @DisplayName("Kiểm tra các trang chủ và giao diện cốt lõi link đúng stylesheet")
    void testCorePagesLinkLuxuryStylesheet() throws IOException {
        File homeJsp = new File("src/main/webapp/views/client/home_v1.jsp");
        assertTrue(homeJsp.exists(), "home.jsp phải tồn tại");
        String homeContent = Files.readString(homeJsp.toPath(), StandardCharsets.UTF_8);
        assertTrue(homeContent.contains("luxury-vip-2026.css"), "home.jsp phải link luxury-vip-2026.css");

        File headerJsp = new File("src/main/webapp/views/layout/header_v1.jsp");
        assertTrue(headerJsp.exists(), "header.jsp phải tồn tại");
        String headerContent = Files.readString(headerJsp.toPath(), StandardCharsets.UTF_8);
        assertTrue(headerContent.contains("luxury-vip-2026.css"), "header.jsp phải link luxury-vip-2026.css");
    }
}
