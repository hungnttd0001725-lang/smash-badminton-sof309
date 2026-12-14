package com.javaweb.test;

import com.javaweb.filter.RequestTracingFilter;
import com.javaweb.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.annotation.WebServlet;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.file.Files;
import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("TIER-5: Kiểm Định Hồi Quy Bằng 0 (Zero-Regression) & Phân Tích Gốc Rễ 5-Whys")
public class ZeroRegressionAnd5WhysMasterVerificationTest {

    @Test
    @DisplayName("REG-01: HealthCheckServlet & RequestTracingFilter phải được mapping chính xác")
    void testHealthCheckAndTracingFilterMapping() {
        WebServlet healthAnnotation = HealthCheckServlet.class.getAnnotation(WebServlet.class);
        assertNotNull(healthAnnotation, "HealthCheckServlet phải có annotation @WebServlet");
        List<String> healthUrls = Arrays.asList(healthAnnotation.urlPatterns());
        assertTrue(healthUrls.contains("/health"), "Phải hỗ trợ endpoint /health");
        assertTrue(healthUrls.contains("/api/system/health"), "Phải hỗ trợ endpoint /api/system/health");
        assertTrue(healthUrls.contains("/telemetry"), "Phải hỗ trợ endpoint /telemetry");

        WebFilter filterAnnotation = RequestTracingFilter.class.getAnnotation(WebFilter.class);
        assertNotNull(filterAnnotation, "RequestTracingFilter phải có annotation @WebFilter");
        List<String> filterUrls = Arrays.asList(filterAnnotation.urlPatterns());
        assertTrue(filterUrls.contains("/*"), "RequestTracingFilter phải áp dụng cho /*");
    }

    @Test
    @DisplayName("REG-02: Toàn bộ Servlet nghiệp vụ phải hỗ trợ bí danh URL (URL Aliases) để chống 404")
    void testServletUrlAliasesCoverage() {
        // 1. Admin Stringing
        WebServlet adminStringing = AdminStringingServlet.class.getAnnotation(WebServlet.class);
        assertNotNull(adminStringing);
        List<String> asUrls = Arrays.asList(adminStringing.urlPatterns());
        assertTrue(asUrls.contains("/admin/stringing"));
        assertTrue(asUrls.contains("/admin/stringing/"));

        // 2. Admin Warranty
        WebServlet adminWarranty = AdminWarrantyServlet.class.getAnnotation(WebServlet.class);
        assertNotNull(adminWarranty);
        List<String> awUrls = Arrays.asList(adminWarranty.urlPatterns());
        assertTrue(awUrls.contains("/admin/warranty"));
        assertTrue(awUrls.contains("/admin/warranty/"));

        // 3. Customer Command Center
        WebServlet customerHub = CustomerCommandCenterServlet.class.getAnnotation(WebServlet.class);
        assertNotNull(customerHub);
        List<String> chUrls = Arrays.asList(customerHub.urlPatterns());
        assertTrue(chUrls.contains("/customer/command-center"));
        assertTrue(chUrls.contains("/customer/hub"));

        // 4. Customer Debt
        WebServlet customerDebt = CustomerDebtServlet.class.getAnnotation(WebServlet.class);
        assertNotNull(customerDebt);
        List<String> cdUrls = Arrays.asList(customerDebt.urlPatterns());
        assertTrue(cdUrls.contains("/customer/debt"));
        assertTrue(cdUrls.contains("/customer/debt/"));
    }

    @Test
    @DisplayName("REG-03: AuthFilter không được gọi sendError(SC_FORBIDDEN) gây cụt ngõ người dùng")
    void testAuthFilterNoRawForbidden() throws Exception {
        File authFilterFile = new File("src/main/java/com/javaweb/filter/AuthFilter.java");
        assertTrue(authFilterFile.exists(), "AuthFilter.java phải tồn tại");

        String content = Files.readString(authFilterFile.toPath());
        assertFalse(content.contains("sendError(HttpServletResponse.SC_FORBIDDEN)"),
                "AuthFilter không được gọi sendError SC_FORBIDDEN trực tiếp; phải redirect mượt mà về /login");
        assertTrue(content.contains("sendRedirect"), "AuthFilter phải dùng sendRedirect kèm returnUrl");
    }

    @Test
    @DisplayName("REG-04: Đảm bảo 100% tệp JSP trong views/layout không chứa biểu thức EL ${ trong style inline")
    void testLayoutJspsZeroStyleElWarnings() throws Exception {
        File layoutDir = new File("src/main/webapp/views/layout");
        assertTrue(layoutDir.exists() && layoutDir.isDirectory());

        File[] files = layoutDir.listFiles((dir, name) -> name.endsWith(".jsp"));
        assertNotNull(files);

        for (File jsp : files) {
            String content = Files.readString(jsp.toPath());
            boolean hasElInStyle = content.matches("(?s).*style=\"[^\"]*\\$\\{[^\"]*\"(?s).*");
            assertFalse(hasElInStyle, "Tệp " + jsp.getName() + " không được chứa EL trong thuộc tính style (tránh tam giác vàng IDE)");
        }
    }
}
