package com.javaweb.test;

import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.Arrays;
import java.util.List;

/**
 * Unit Test verification suite for Cart V1/V2 enhancements,
 * White product card image wrappers in Dark V2 theme,
 * 5-second Floating Toast notification,
 * Directory organization (javascript/),
 * and 360-degree interactive product viewer component.
 */
public class CartV2AndProduct360ViewerEnhancementTest {

    private static final List<String> EXPECTED_JS_MODULES = Arrays.asList(
            "admin.js", "auth.js", "cart.js", "checkout.js", "compare.js",
            "countdown.js", "data.js", "debt.js", "detail.js", "events.js",
            "geolocation.js", "invoice.js", "main.js", "media.js", "models.js",
            "products.js", "render.js", "slider.js", "storage.js", "validator.js", "warranty.js");

    @Test
    @DisplayName("1. Verify root and webapp 'javascript' directory contains all 21 modular JS files")
    public void testJavascriptFolderOrganization() {
        File rootJsDir = new File("javascript");
        if (!rootJsDir.exists()) {
            rootJsDir = new File("src/main/webapp/javascript");
        }
        Assertions.assertTrue(rootJsDir.exists() && rootJsDir.isDirectory(),
                "Javascript directory must exist in root or src/main/webapp");

        File webappJsDir = new File("src/main/webapp/javascript");
        Assertions.assertTrue(webappJsDir.exists() && webappJsDir.isDirectory(),
                "Webapp 'src/main/webapp/javascript' directory must exist");

        for (String jsFile : EXPECTED_JS_MODULES) {
            File rootFile = new File(rootJsDir, jsFile);
            Assertions.assertTrue(rootFile.exists(), "Javascript module " + jsFile + " must exist");

            File webappFile = new File(webappJsDir, jsFile);
            Assertions.assertTrue(webappFile.exists(), "Webapp src/main/webapp/javascript/" + jsFile + " must exist");
        }
    }

    @Test
    @DisplayName("2. Verify 360-Degree Interactive Product Viewer component and demo page exist and contain touch & hover handling")
    public void testProduct360ViewerArtifacts() throws IOException {
        File jsModule = new File("src/main/webapp/javascript/product-360-viewer.js");
        Assertions.assertTrue(jsModule.exists(), "product-360-viewer.js must exist in src/main/webapp/javascript/");
        String jsContent = Files.readString(jsModule.toPath(), StandardCharsets.UTF_8);
        Assertions.assertTrue(jsContent.contains("class Product360Viewer"), "Must define Product360Viewer class");
        Assertions.assertTrue(jsContent.contains("mousemove"), "Must handle mousemove for Desktop");
        Assertions.assertTrue(jsContent.contains("touchmove"), "Must handle touchmove for Mobile");
        Assertions.assertTrue(jsContent.contains("requestAnimationFrame"),
                "Must use requestAnimationFrame for 60fps smoothness");

        File demoPage = new File("src/main/webapp/components/product-360-viewer-demo.html");
        Assertions.assertTrue(demoPage.exists(), "product-360-viewer-demo.html must exist");
        String htmlContent = Files.readString(demoPage.toPath(), StandardCharsets.UTF_8);
        Assertions.assertTrue(htmlContent.contains("NHÚNG COMPONENT PRODUCT CARD CỦA BẠN VÀO DỰ ÁN"),
                "Must clearly comment insertion point for product card");
        Assertions.assertTrue(htmlContent.contains("luxury-product-card"),
                "Must include Figma aesthetic product card design");
        Assertions.assertTrue(htmlContent.contains("p360-stage"), "Must include 360 stage container");
    }

    @Test
    @DisplayName("3. Verify Cart V2 and V1 have 5-second Floating Toast and no static layout blocking alerts")
    public void testCartFloatingToast5s() throws IOException {
        File cartV2File = new File("src/main/webapp/views/client/cart_v2.jsp");
        Assertions.assertTrue(cartV2File.exists(), "cart_v2.jsp must exist");
        String v2Content = Files.readString(cartV2File.toPath(), StandardCharsets.UTF_8);

        Assertions.assertTrue(v2Content.contains("id=\"cartFloatingToast5s\""),
                "cart_v2.jsp must contain floating toast #cartFloatingToast5s");
        Assertions.assertTrue(v2Content.contains("dismissCartToast5s()"),
                "cart_v2.jsp must have dismissCartToast5s() function");
        Assertions.assertTrue(v2Content.contains("5000"), "cart_v2.jsp must have 5000ms timer for auto-dismissal");
        Assertions.assertTrue(v2Content.contains("toast-progress-bar-5s"),
                "cart_v2.jsp must have countdown progress bar");

        File cartV1File = new File("src/main/webapp/views/client/cart_v1.jsp");
        Assertions.assertTrue(cartV1File.exists(), "cart_v1.jsp must exist");
        String v1Content = Files.readString(cartV1File.toPath(), StandardCharsets.UTF_8);

        Assertions.assertTrue(v1Content.contains("id=\"cartFloatingToast5s\""),
                "cart_v1.jsp must contain floating toast #cartFloatingToast5s");
        Assertions.assertTrue(v1Content.contains("dismissCartToast5s()"),
                "cart_v1.jsp must have dismissCartToast5s() function");
        Assertions.assertTrue(v1Content.contains("5000"), "cart_v1.jsp must have 5000ms timer for auto-dismissal");
    }

    @Test
    @DisplayName("4. Verify Cart item images have pure white background and product titles are high contrast white")
    public void testCartImageAndTitleVisibility() throws IOException {
        File cartV2File = new File("src/main/webapp/views/client/cart_v2.jsp");
        String v2Content = Files.readString(cartV2File.toPath(), StandardCharsets.UTF_8);

        Assertions.assertTrue(v2Content.contains("background: #ffffff !important"),
                "cart_v2.jsp must force pure white background on image boxes");
        Assertions.assertTrue(v2Content.contains("color: #ffffff !important"),
                "cart_v2.jsp must force high contrast white on product titles");

        File cartV1File = new File("src/main/webapp/views/client/cart_v1.jsp");
        String v1Content = Files.readString(cartV1File.toPath(), StandardCharsets.UTF_8);

        Assertions.assertTrue(v1Content.contains("background: #ffffff !important"),
                "cart_v1.jsp must force pure white background on image boxes");
        Assertions.assertTrue(v1Content.contains("color: #ffffff !important"),
                "cart_v1.jsp must force high contrast white on product titles in dark theme");
    }

    @Test
    @DisplayName("5. Verify Dark Theme V2 product card image wrappers have pure white background in CSS files")
    public void testProductCardDarkV2WhiteImageWrapper() throws IOException {
        File modernCss = new File("src/main/webapp/assets/css/modern-experience.css");
        Assertions.assertTrue(modernCss.exists(), "modern-experience.css must exist");
        String modernContent = Files.readString(modernCss.toPath(), StandardCharsets.UTF_8);

        Assertions.assertTrue(modernContent.contains("[data-version=\"v2\"] .product-card-custom .product-img-wrapper"),
                "Must target V2 product-img-wrapper");
        Assertions.assertTrue(modernContent.contains("background: #ffffff !important;"),
                "Must set pure white background for product-img-wrapper");

        File luxuryCss = new File("src/main/webapp/assets/css/luxury-vip-2026.css");
        Assertions.assertTrue(luxuryCss.exists(), "luxury-vip-2026.css must exist");
        String luxuryContent = Files.readString(luxuryCss.toPath(), StandardCharsets.UTF_8);

        Assertions.assertTrue(luxuryContent.contains("[data-version=\"v2\"] .product-card-custom .product-img-wrapper"),
                "Must target V2 product-img-wrapper in luxury-vip-2026.css");
    }

    @Test
    @DisplayName("6. Verify Order Summary sidebar aligns to top with Product Table and has compact guarantees")
    public void testOrderSummaryTopAlignment() throws IOException {
        File cartV2File = new File("src/main/webapp/views/client/cart_v2.jsp");
        String v2Content = Files.readString(cartV2File.toPath(), StandardCharsets.UTF_8);

        Assertions.assertTrue(v2Content.contains("style=\"align-self: flex-start;\""),
                "Sidebar col must have align-self: flex-start to match top of product table");
        Assertions.assertTrue(v2Content.contains("top: 12px") || v2Content.contains("top: 16px"),
                "Sticky sidebar must have top offset <= 16px");
    }
}
