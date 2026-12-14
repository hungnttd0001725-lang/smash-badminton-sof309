package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

@DisplayName("Xác thực Mở Rộng Số Lượng Sản Phẩm & Hệ Thống Vua Giao Diện Trang Chủ 2026 (King of UI)")
public class HomePageProductExpansionAndKingUIVerificationTest {

    @Test
    @DisplayName("1. Kiểm tra home.jsp đã mở rộng hiển thị nhiều sản phẩm (Trending, New Release, Best Seller)")
    void testHomePageProductDisplayExpansion() throws IOException {
        Path homePath = Path.of("src/main/webapp/views/client/home_v1.jsp");
        assertTrue(Files.exists(homePath), "home.jsp phải tồn tại");
        String home = Files.readString(homePath, StandardCharsets.UTF_8);

        // Vòng lặp Trending mở rộng lên 10 sản phẩm (begin=0 end=9)
        assertTrue(home.contains("begin=\"0\" end=\"9\""), "Mục Sản Phẩm Nổi Bật phải mở rộng lên 10 sản phẩm (begin=0 end=9)");

        // Vòng lặp New Release mở rộng lên 10 sản phẩm
        assertTrue(home.contains("begin=\"10\" end=\"19\""), "Mục Sản Phẩm Mới phải lấy 10 sản phẩm tiếp theo (begin=10 end=19)");

        // Mục Best Seller mới mở rộng thêm 10 sản phẩm (begin=20 end=29)
        assertTrue(home.contains("begin=\"20\" end=\"29\""), "Mục Best Seller phải hiển thị 10 sản phẩm độc quyền (begin=20 end=29)");
        assertTrue(home.contains("BEST SELLER"), "Phải có badge BEST SELLER cho mục siêu phẩm");
        assertTrue(home.contains("Bộ Sưu Tập Bán Chạy Nhất"), "Phải có tiêu đề Bộ Sưu Tập Bán Chạy Nhất");

        // Loại bỏ giới hạn cũ 5 sản phẩm
        assertFalse(home.contains("begin=\"0\" end=\"4\""), "Không còn bị giới hạn cứng 5 sản phẩm ở mục đầu");
    }

    @Test
    @DisplayName("2. Kiểm tra Bộ Lọc Thông Minh King of UI (Brand Filter Dock) trên home.jsp")
    void testKingUIBrandFilterDock() throws IOException {
        Path homePath = Path.of("src/main/webapp/views/client/home_v1.jsp");
        String home = Files.readString(homePath, StandardCharsets.UTF_8);

        assertTrue(home.contains("king-brand-filter-wrapper"), "Phải có dock bộ lọc thương hiệu king-brand-filter-wrapper");
        assertTrue(home.contains("king-filter-tab"), "Phải có tab bộ lọc king-filter-tab");
        assertTrue(home.contains("filterHomeProducts"), "Phải có hàm Javascript filterHomeProducts xử lý lọc tức thì");
        assertTrue(home.contains("home-filterable-card"), "Mỗi thẻ sản phẩm phải có class home-filterable-card để hỗ trợ lọc mượt mà");
        assertTrue(home.contains("data-brand="), "Mỗi thẻ sản phẩm phải gắn thuộc tính data-brand");

        // Đầy đủ các hãng cầu lông hàng đầu
        assertTrue(home.contains("data-filter=\"all\""), "Phải có tab lọc Tất cả");
        assertTrue(home.contains("data-filter=\"Yonex\""), "Phải có tab lọc Yonex");
        assertTrue(home.contains("data-filter=\"Victor\""), "Phải có tab lọc Victor");
        assertTrue(home.contains("data-filter=\"Li-Ning\""), "Phải có tab lọc Li-Ning");
        assertTrue(home.contains("data-filter=\"Mizuno\""), "Phải có tab lọc Mizuno");
        assertTrue(home.contains("data-filter=\"Apacs\""), "Phải có tab lọc Apacs");
    }

    @Test
    @DisplayName("3. Kiểm tra Thước Đo Tồn Kho & Bán Chạy (King Stock Meter) trên thẻ sản phẩm")
    void testKingStockMeterComponents() throws IOException {
        Path homePath = Path.of("src/main/webapp/views/client/home_v1.jsp");
        String home = Files.readString(homePath, StandardCharsets.UTF_8);

        assertTrue(home.contains("king-stock-meter-wrap"), "Thẻ sản phẩm phải có khối đo tồn kho king-stock-meter-wrap");
        assertTrue(home.contains("king-stock-bar-track"), "Thẻ sản phẩm phải có thanh ray king-stock-bar-track");
        assertTrue(home.contains("king-stock-bar-fill"), "Thẻ sản phẩm phải có thanh tiến độ king-stock-bar-fill");
    }

    @Test
    @DisplayName("4. Kiểm tra CSS Tokens & Styling King of UI trong luxury-vip-2026.css")
    void testKingUICssTokensAndStyles() throws IOException {
        Path cssPath = Path.of("src/main/webapp/assets/css/luxury-vip-2026.css");
        String css = Files.readString(cssPath, StandardCharsets.UTF_8);

        assertTrue(css.contains(".king-brand-filter-wrapper"), "CSS phải chứa styling .king-brand-filter-wrapper");
        assertTrue(css.contains(".king-filter-tab"), "CSS phải chứa styling .king-filter-tab");
        assertTrue(css.contains(".king-filter-tab.active"), "CSS phải chứa styling .king-filter-tab.active");
        assertTrue(css.contains(".king-stock-meter-wrap"), "CSS phải chứa styling .king-stock-meter-wrap");
        assertTrue(css.contains(".king-stock-bar-fill"), "CSS phải chứa styling .king-stock-bar-fill");
    }

    @Test
    @DisplayName("5. Kiểm tra Tiêu Chuẩn Clean Code (Không có EL ternary trong inline style)")
    void testNoELTernaryInInlineStyles() throws IOException {
        Path homePath = Path.of("src/main/webapp/views/client/home_v1.jsp");
        String home = Files.readString(homePath, StandardCharsets.UTF_8);

        // Kiểm tra không được có cú pháp style="...${...?...:...}..."
        boolean hasTernaryInStyle = home.matches("(?s).*style=\"[^\"]*\\$\\{[^\"]*\\?[^\"]*\"(?s).*");
        assertFalse(hasTernaryInStyle, "home.jsp tuyệt đối không được có EL ternary trong inline style (Zero Warning Standard)");
    }
}
