package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;

import static org.junit.jupiter.api.Assertions.*;

/**
 * ==============================================================================
 * ANTIGRAVITY QUALITY ASSURANCE SUITE 2026
 * KIỂM THỬ TỰ ĐỘNG HÓA HỆ THỐNG MODULAR JAVASCRIPT & BỘ LỌC KHOẢNG GIÁ V1/V2
 * ==============================================================================
 */
@Tag("smoke")
public class ModularJavaScriptAndVisualFilterVerificationTest {

    private static final String WEBAPP_JS_DIR = "src/main/webapp/js";
    private static final String ROOT_JS_DIR = "js";

    private static final String[] EXPECTED_21_JS_FILES = {
            "admin.js", "auth.js", "cart.js", "checkout.js", "compare.js",
            "countdown.js", "data.js", "debt.js", "detail.js", "events.js",
            "geolocation.js", "invoice.js", "main.js", "media.js", "models.js",
            "products.js", "render.js", "slider.js", "storage.js", "validator.js", "warranty.js"
    };

    @Test
    @DisplayName("1. Kiểm tra 21 file JavaScript hoàn chỉnh trong src/main/webapp/js đầy đủ và không rỗng")
    void testWebappJavaScriptFilesPresence() {
        for (String fileName : EXPECTED_21_JS_FILES) {
            File jsFile = new File(WEBAPP_JS_DIR, fileName);
            assertTrue(jsFile.exists(), "File " + fileName + " phải tồn tại trong " + WEBAPP_JS_DIR);
            assertTrue(jsFile.length() > 500, "File " + fileName + " không được rỗng hoặc quá ngắn (size > 500B)");
        }
    }

    @Test
    @DisplayName("2. Kiểm tra 21 file JavaScript hoàn chỉnh đầy đủ và đồng bộ")
    void testRootJavaScriptFilesPresence() {
        File checkDir = new File(ROOT_JS_DIR);
        if (!checkDir.exists()) {
            checkDir = new File(WEBAPP_JS_DIR);
        }
        for (String fileName : EXPECTED_21_JS_FILES) {
            File jsFile = new File(checkDir, fileName);
            assertTrue(jsFile.exists(), "File " + fileName + " phải tồn tại");
            assertTrue(jsFile.length() > 500, "File " + fileName + " không được rỗng");
        }
    }

    @Test
    @DisplayName("3. Kiểm tra tính toàn vẹn module trong các file JS (Cart, Slider, Countdown, Admin, Checkout, Warranty, Auth)")
    void testJavaScriptModuleContentIntegrity() throws IOException {
        // Kiểm tra cart.js
        String cartContent = Files.readString(new File(WEBAPP_JS_DIR, "cart.js").toPath());
        assertTrue(cartContent.contains("class CartManager"), "cart.js phải định nghĩa CartManager");
        assertTrue(cartContent.contains("addItem"), "cart.js phải có phương thức addItem");
        assertTrue(cartContent.contains("removeItem"), "cart.js phải có phương thức removeItem");

        // Kiểm tra countdown.js & admin.js liên kết Flash Sale
        String countdownContent = Files.readString(new File(WEBAPP_JS_DIR, "countdown.js").toPath());
        assertTrue(countdownContent.contains("applyAdminFlashSale"), "countdown.js phải có applyAdminFlashSale");
        assertTrue(countdownContent.contains("FLASH_SALE_CONFIG_UPDATED"), "countdown.js phải phát sự kiện flash sale");

        String adminContent = Files.readString(new File(WEBAPP_JS_DIR, "admin.js").toPath());
        assertTrue(adminContent.contains("AdminFlashSaleManager"), "admin.js phải có AdminFlashSaleManager");
        assertTrue(adminContent.contains("applyFlashSale"), "admin.js phải có hàm áp dụng flash sale");

        // Kiểm tra checkout.js
        String checkoutContent = Files.readString(new File(WEBAPP_JS_DIR, "checkout.js").toPath());
        assertTrue(checkoutContent.contains("CheckoutCalculator"), "checkout.js phải có CheckoutCalculator");
        assertTrue(checkoutContent.contains("generateVietQR"), "checkout.js phải có sinh VietQR");

        // Kiểm tra auth.js (CCCD sang MST theo quy định)
        String authContent = Files.readString(new File(WEBAPP_JS_DIR, "auth.js").toPath());
        assertTrue(authContent.contains("CccdMstAutoLinker"), "auth.js phải có CccdMstAutoLinker");

        // Kiểm tra slider.js
        String sliderContent = Files.readString(new File(WEBAPP_JS_DIR, "slider.js").toPath());
        assertTrue(sliderContent.contains("BadmintonPriceSlider"), "slider.js phải định nghĩa BadmintonPriceSlider");
        assertTrue(sliderContent.contains("200000"), "slider.js phải hỗ trợ step 200K và min 200K");
        assertTrue(sliderContent.contains("6000000"), "slider.js phải hỗ trợ max  đồng");

        // Kiểm tra main.js
        String mainContent = Files.readString(new File(WEBAPP_JS_DIR, "main.js").toPath());
        assertTrue(mainContent.contains("toggleVersion"), "main.js phải có hàm toggleVersion chuyển V1/V2");
        assertTrue(mainContent.contains("switch-version"), "main.js phải gọi servlet switch-version");
        assertTrue(mainContent.contains("/api/ai-copilot"), "main.js phải bắn dữ liệu vào API AI Copilot");

        // Kiểm tra render.js
        String renderContent = Files.readString(new File(WEBAPP_JS_DIR, "render.js").toPath());
        assertTrue(renderContent.contains("BadmintonToastNotification"),
                "render.js phải có hệ thống Toast notification");
    }

    @Test
    @DisplayName("4. Kiểm tra thanh kéo rê chuột lọc khoảng giá được tích hợp đồng bộ vào V1 và V2 JSP")
    void testPriceSliderIntegrationInJsp() throws IOException {
        File v2Jsp = new File("src/main/webapp/views/client/product_list_v2.jsp");
        File v1Jsp = new File("src/main/webapp/views/client/product_list_v1.jsp");

        assertTrue(v2Jsp.exists(), "product_list_v2.jsp phải tồn tại");
        assertTrue(v1Jsp.exists(), "product_list_v1.jsp phải tồn tại");

        String v2Content = Files.readString(v2Jsp.toPath());
        String v1Content = Files.readString(v1Jsp.toPath());

        // Kiểm tra cả 2 JSP đều có thanh slider và min 200k, max 6tr, step 200k
        assertTrue(v2Content.contains("KHOẢNG GIÁ TỐI ĐA"), "V2 JSP phải có tiêu đề KHOẢNG GIÁ TỐI ĐA");
        assertTrue(v2Content.contains("cyber-range-input"), "V2 JSP phải có input range cyber-range-input");
        assertTrue(v2Content.contains("min=\"200000\""), "V2 JSP phải có min  đồng");
        assertTrue(v2Content.contains("max=\"6000000\""), "V2 JSP phải có max  đồng");
        assertTrue(v2Content.contains("step=\"200000\""), "V2 JSP phải có step  đồng");
        assertTrue(v2Content.contains("Xóa Bộ Lọc (Hiển Thị Tất Cả)"), "V2 JSP phải có nút Xóa Bộ Lọc");

        assertTrue(v1Content.contains("KHOẢNG GIÁ TỐI ĐA"), "V1 JSP phải có tiêu đề KHOẢNG GIÁ TỐI ĐA");
        assertTrue(v1Content.contains("min=\"200000\""), "V1 JSP phải có min  đồng");
        assertTrue(v1Content.contains("step=\"200000\""), "V1 JSP phải có step  đồng");
        assertTrue(v1Content.contains("Xóa Bộ Lọc (Hiển Thị Tất Cả)"), "V1 JSP phải có nút Xóa Bộ Lọc");
    }

    @Test
    @DisplayName("5. Kiểm tra nút bấm Mặt Trời (Sun Orb V2->V1) và Mặt Trăng (Moon Orb V1->V2) trên Header và nhúng 21 JS")
    void testSunMoonVersionToggleOnHeaders() throws IOException {
        File headerV2 = new File("src/main/webapp/views/layout/header_v2.jsp");
        File headerV1 = new File("src/main/webapp/views/layout/header_v1.jsp");

        String h2Content = Files.readString(headerV2.toPath());
        String h1Content = Files.readString(headerV1.toPath());

        // Header V2 có nút Mặt Trời vàng (chuyển sang V1)
        assertTrue(h2Content.contains("sun-moon-toggle-circle"),
                "header_v2.jsp phải có nút tròn sun-moon-toggle-circle");
        assertTrue(h2Content.contains("sun-icon-inner"), "header_v2.jsp phải có biểu tượng Mặt Trời sun-icon-inner");

        // Header V1 có nút Mặt Trăng khuyết cam (chuyển sang V2)
        assertTrue(h1Content.contains("sun-moon-toggle-circle"),
                "header_v1.jsp phải có nút tròn sun-moon-toggle-circle");
        assertTrue(h1Content.contains("moon-icon-inner"), "header_v1.jsp phải có biểu tượng Mặt Trăng moon-icon-inner");

        // Cả 2 header đều nhúng các file JS mới
        for (String file : EXPECTED_21_JS_FILES) {
            assertTrue(h2Content.contains("js/" + file), "header_v2.jsp phải nhúng " + file);
            assertTrue(h1Content.contains("js/" + file), "header_v1.jsp phải nhúng " + file);
        }
    }

    @Test
    @DisplayName("6. Kiểm tra SanPham Model có getter/setter getGiaBan() để phòng ngừa PropertyNotFoundException")
    void testSanPhamGiaBanGetterResolution() {
        com.javaweb.model.SanPham sp = new com.javaweb.model.SanPham();
        java.math.BigDecimal price = new java.math.BigDecimal("1500000");
        sp.setGia(price);
        assertEquals(price, sp.getGiaBan(), "getGiaBan() phải trả về đúng giá trị getGia()");

        java.math.BigDecimal newPrice = new java.math.BigDecimal("2200000");
        sp.setGiaBan(newPrice);
        assertEquals(newPrice, sp.getGia(), "setGiaBan() phải gán đúng giá trị vào getGia()");
    }
}
