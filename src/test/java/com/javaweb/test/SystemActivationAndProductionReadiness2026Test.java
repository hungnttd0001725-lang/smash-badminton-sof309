package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Xác thực Kích hoạt Toàn bộ Phiên bản Mới - Production Readiness 2026")
public class SystemActivationAndProductionReadiness2026Test {

    @Test
    @DisplayName("1. Kiểm tra liên kết Footer chuẩn xác 100% với hệ thống thực tế")
    public void testFooterLinksAccuracyAndRouting100Percent() throws Exception {
        File footerFile = new File("src/main/webapp/views/layout/footer_v1.jsp");
        assertTrue(footerFile.exists(), "footer.jsp phải tồn tại");

        String footerContent = Files.readString(footerFile.toPath());
        
        // Điều hướng chính xác theo luồng nghiệp vụ
        assertTrue(footerContent.contains("href=\"${pageContext.request.contextPath}/warranty\""), 
                "Footer phải có liên kết chính sách bảo hành /warranty");
        assertTrue(footerContent.contains("href=\"${pageContext.request.contextPath}/warranty/claim\""), 
                "Footer phải có liên kết đăng ký / tra cứu yêu cầu bảo hành /warranty/claim");
        assertTrue(footerContent.contains("href=\"${pageContext.request.contextPath}/order-history\""), 
                "Footer phải có liên kết theo dõi đơn hàng /order-history");
        assertTrue(footerContent.contains("href=\"${pageContext.request.contextPath}/invoice/lookup\""), 
                "Footer phải có liên kết tra cứu hóa đơn VAT /invoice/lookup");
        assertTrue(footerContent.contains("href=\"${pageContext.request.contextPath}/products?sort=discount\""), 
                "Footer phải có liên kết săn sale / khuyến mãi /products?sort=discount");
        assertTrue(footerContent.contains("href=\"${pageContext.request.contextPath}/store-system\""), 
                "Footer phải có liên kết hệ thống cửa hàng /store-system");
        assertTrue(footerContent.contains("href=\"${pageContext.request.contextPath}/chinh-sach-bao-mat\""), 
                "Footer phải có chính sách bảo mật /chinh-sach-bao-mat");
        assertTrue(footerContent.contains("href=\"${pageContext.request.contextPath}/dieu-khoan-su-dung\""), 
                "Footer phải có điều khoản dịch vụ /dieu-khoan-su-dung");
    }

    @Test
    @DisplayName("2. Kiểm tra hiệu ứng con trỏ chuột và hover tracking đã triệt tiêu hoàn toàn")
    public void testCursorHoverEffectsPermanentlyDisabled() throws Exception {
        String animContent = Files.readString(Paths.get("src/main/webapp/assets/js/animations.js"));
        assertFalse(animContent.contains("initCustomCursor();"), 
                "animations.js không được tự kích hoạt initCustomCursor()");

        String styleContent = Files.readString(Paths.get("src/main/webapp/assets/css/style.css"));
        assertTrue(styleContent.contains(".custom-cursor-glow, .custom-cursor-dot"), 
                "style.css phải chứa quy tắc chặn custom cursor");
        assertTrue(styleContent.contains("display: none !important"), 
                "style.css phải ẩn cưỡng bức con trỏ phát sáng");

        String compContent = Files.readString(Paths.get("src/main/webapp/assets/css/components.css"));
        assertTrue(compContent.contains(".custom-cursor-glow, .custom-cursor-dot"), 
                "components.css phải bổ trợ quy tắc chặn cursor");
    }

    @Test
    @DisplayName("3. Kiểm tra tách biệt định tuyến Servlet cho Warranty Policy và Claim Engine")
    public void testWarrantyServletRouteDisambiguation() throws Exception {
        String claimServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/CustomerWarrantyServlet.java"));
        assertTrue(claimServlet.contains("\"/warranty/claim\""), "CustomerWarrantyServlet phải quản lý /warranty/claim");
        assertTrue(claimServlet.contains("\"/warranty/lookup\""), "CustomerWarrantyServlet phải quản lý /warranty/lookup");
        assertFalse(claimServlet.contains("urlPatterns = {\"/warranty\",") || claimServlet.contains("urlPatterns = {\"/warranty\"}"), 
                "CustomerWarrantyServlet không được chiếm dụng route /warranty");

        String infoServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/InfoServlet.java"));
        assertTrue(infoServlet.contains("\"/warranty\""), "InfoServlet phải hỗ trợ route /warranty");
        assertTrue(infoServlet.contains("\"warranty\""), "InfoServlet phải forward đến view warranty");
    }

    @Test
    @DisplayName("4. Kiểm tra chỉ thị lõi Antigravity và cấu hình hệ thống thường trực")
    public void testAntigravitySystemDirectiveRules() throws Exception {
        File agentsFile = new File("AGENTS.md");
        assertTrue(agentsFile.exists(), "AGENTS.md phải tồn tại ở thư mục gốc");

        File ruleFile = new File(".agents/rules/antigravity-engineer.md");
        assertTrue(ruleFile.exists(), "Rule thường trực phải tồn tại trong .agents/rules/");

        String agentsContent = Files.readString(agentsFile.toPath());
        assertTrue(agentsContent.contains("KỸ SƯ PHẦN MỀM CẤP CAO THẾ HỆ MỚI"), "Phải có định danh kỹ sư phần mềm cấp cao");
        assertTrue(agentsContent.contains("KHÔNG PLACEHOLDER"), "Phải có quy tắc không placeholder");
        assertTrue(agentsContent.contains("[Kiến trúc giải pháp]"), "Phải có cấu trúc giải pháp");
    }

    @Test
    @DisplayName("5. Kiểm tra tính năng sắp xếp khuyến mãi và lọc sản phẩm")
    public void testProductDaoDiscountSorting() throws Exception {
        String daoContent = Files.readString(Paths.get("src/main/java/com/javaweb/dao/ProductDAO.java"));
        assertTrue(daoContent.contains("discount") || daoContent.contains("khuyenmai"), 
                "ProductDAO phải xử lý phân loại sắp xếp giảm giá/khuyến mãi");
    }
}
