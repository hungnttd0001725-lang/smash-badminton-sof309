package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Unit Test verifying Ultra Vivid Sports Luxury Gradient Product Card Engine 2026.
 */
public class ProductCardUltraVividGradient2026Test {

    @Test
    @DisplayName("Verify luxury-vip-2026.css has Ultra Vivid Gradient Product Card System and no white overriding")
    void testLuxuryVipCssProductCardUpgrades() throws IOException {
        File cssFile = new File("src/main/webapp/assets/css/luxury-vip-2026.css");
        assertTrue(cssFile.exists(), "luxury-vip-2026.css must exist");

        String content = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        // Verify vivid sports luxury gradient stops
        assertTrue(content.contains("linear-gradient(155deg,"), "Must contain 155deg multi-tone sports luxury gradient");
        assertTrue(content.contains("#e8fbf3"), "Must contain Mint Emerald start color");
        assertTrue(content.contains("#dcf5ff"), "Must contain Ice Cyan tone");
        assertTrue(content.contains("#f1e8ff"), "Must contain Royal Lavender tone");
        assertTrue(content.contains("#fef3c7"), "Must contain Warm Amber tone");

        // Verify Rainbow Beam & Crystalline Shimmer
        assertTrue(content.contains("cardBorderSpin"), "Must contain animated rainbow border beam keyframe");
        assertTrue(content.contains("cardShimmerSweep"), "Must contain crystalline shimmer sweep keyframe");

        // Verify card-body is crystalline glass and not solid white
        assertTrue(content.contains("backdrop-filter: blur(12px)"), "Card body must have glassmorphic backdrop-filter");
        assertTrue(content.contains("rgba(255, 255, 255, 0.38)"), "Card body must use transparent glass instead of solid white");

        // Verify 3D buttons & Badges
        assertTrue(content.contains(".btn-card-add-cart"), "Add-to-cart 3D button must be styled");
        assertTrue(content.contains("goldBadgeShine") || content.contains("rgba(254, 240, 138,"), "VIP Gold Badge styling must exist");
    }

    @Test
    @DisplayName("Verify home.jsp and header.jsp have cache busting and gradient card styles")
    void testClientPagesCacheBustingAndStyles() throws IOException {
        File homeJsp = new File("src/main/webapp/views/client/home_v1.jsp");
        assertTrue(homeJsp.exists(), "home.jsp must exist");
        String homeContent = Files.readString(homeJsp.toPath(), StandardCharsets.UTF_8);
        assertTrue(homeContent.contains("v=20261003_vivid_cards_vip9"), "home.jsp must use cache-busted CSS link");
        assertFalse(homeContent.contains(".product-card-mk {\n            background: #FFFFFF;"), "home.jsp must not force solid white card background");

        File headerJsp = new File("src/main/webapp/views/layout/header_v1.jsp");
        assertTrue(headerJsp.exists(), "header.jsp must exist");
        String headerContent = Files.readString(headerJsp.toPath(), StandardCharsets.UTF_8);
        assertTrue(headerContent.contains("v=20261003_vivid_cards_vip9"), "header.jsp must use cache-busted CSS link");
    }

    @Test
    @DisplayName("Verify no-product-image.svg has transparent gradient aesthetics and no solid white frame")
    void testNoProductImageSvgAesthetics() throws IOException {
        File svgFile = new File("src/main/webapp/assets/img/no-product-image.svg");
        assertTrue(svgFile.exists(), "no-product-image.svg must exist");
        String svgContent = Files.readString(svgFile.toPath(), StandardCharsets.UTF_8);

        assertTrue(svgContent.contains("auraGlow"), "SVG must have ambient aura glow");
        assertTrue(svgContent.contains("dashGrad"), "SVG must have gradient dashed border");
        assertTrue(svgContent.contains("BADMINTON"), "SVG must have modern badminton typography");
        assertFalse(svgContent.contains("fill=\"#f8fafc\""), "SVG must not have opaque solid card background");
    }
}
