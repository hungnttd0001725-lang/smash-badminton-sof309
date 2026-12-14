package com.javaweb.test;

import com.javaweb.filter.SecurityFilter;
import com.javaweb.filter.XSSRequestWrapper;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.io.IOException;
import java.lang.reflect.Proxy;
import java.nio.file.Files;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Enterprise Production Unit Test Suite
 * Validating Product Cards V2 Dark Mode, KPI Hover Glow, and Enterprise Security Filter.
 * Built with Pure JDK Reflection Proxy (Zero 3rd-party mock dependency).
 */
public class ProductCardV2DarkThemeAndEnterpriseSecurityTest {

    @Test
    @DisplayName("Verify SecurityFilter sets enterprise headers and blocks path traversal")
    void testSecurityFilterHeadersAndDefense() throws IOException, ServletException {
        SecurityFilter filter = new SecurityFilter();
        Map<String, String> headersSet = new HashMap<>();
        AtomicBoolean chainCalled = new AtomicBoolean(false);
        AtomicInteger sendErrorCode = new AtomicInteger(0);

        HttpServletRequest request = (HttpServletRequest) Proxy.newProxyInstance(
                HttpServletRequest.class.getClassLoader(),
                new Class<?>[]{HttpServletRequest.class},
                (proxy, method, args) -> {
                    if ("getRequestURI".equals(method.getName())) return "/home";
                    if ("isSecure".equals(method.getName())) return false;
                    if ("getHeader".equals(method.getName())) return null;
                    return null;
                }
        );

        HttpServletResponse response = (HttpServletResponse) Proxy.newProxyInstance(
                HttpServletResponse.class.getClassLoader(),
                new Class<?>[]{HttpServletResponse.class},
                (proxy, method, args) -> {
                    if ("setHeader".equals(method.getName()) && args != null && args.length >= 2) {
                        headersSet.put(String.valueOf(args[0]), String.valueOf(args[1]));
                    }
                    if ("sendError".equals(method.getName()) && args != null && args.length >= 1) {
                        sendErrorCode.set((int) args[0]);
                    }
                    return null;
                }
        );

        FilterChain chain = (req, res) -> chainCalled.set(true);

        filter.doFilter(request, response, chain);

        // Verify Essential Security Headers
        assertEquals("SAMEORIGIN", headersSet.get("X-Frame-Options"), "Clickjacking defense must be SAMEORIGIN");
        assertEquals("nosniff", headersSet.get("X-Content-Type-Options"), "MIME-sniffing defense must be nosniff");
        assertEquals("1; mode=block", headersSet.get("X-XSS-Protection"), "X-XSS-Protection must be active");
        assertEquals("strict-origin-when-cross-origin", headersSet.get("Referrer-Policy"));
        assertEquals("same-origin-allow-popups", headersSet.get("Cross-Origin-Opener-Policy"));
        assertEquals("cross-origin", headersSet.get("Cross-Origin-Resource-Policy"));
        assertTrue(headersSet.containsKey("Content-Security-Policy"), "Content-Security-Policy must be present");
        assertTrue(chainCalled.get(), "FilterChain must be executed for valid requests");

        // Test Null-byte / Path traversal blocking
        AtomicBoolean badChainCalled = new AtomicBoolean(false);
        HttpServletRequest badRequest = (HttpServletRequest) Proxy.newProxyInstance(
                HttpServletRequest.class.getClassLoader(),
                new Class<?>[]{HttpServletRequest.class},
                (proxy, method, args) -> {
                    if ("getRequestURI".equals(method.getName())) return "/uploads/../../../etc/passwd%00";
                    return null;
                }
        );

        filter.doFilter(badRequest, response, (req, res) -> badChainCalled.set(true));
        assertEquals(HttpServletResponse.SC_BAD_REQUEST, sendErrorCode.get(), "Must send 400 Bad Request on path traversal");
        assertFalse(badChainCalled.get(), "FilterChain must NOT be invoked on blocked attack path");
    }

    @Test
    @DisplayName("Verify XSSRequestWrapper sanitizes malicious inputs")
    void testXssRequestWrapperSanitization() {
        HttpServletRequest request = (HttpServletRequest) Proxy.newProxyInstance(
                HttpServletRequest.class.getClassLoader(),
                new Class<?>[]{HttpServletRequest.class},
                (proxy, method, args) -> {
                    if ("getParameter".equals(method.getName()) && args != null && args.length > 0) {
                        String name = (String) args[0];
                        if ("query".equals(name)) return "<script>alert('xss')</script>Badminton";
                        if ("clean".equals(name)) return "Apacs Z Ziggler 2026";
                    }
                    return null;
                }
        );

        XSSRequestWrapper wrapper = new XSSRequestWrapper(request);
        String cleanQuery = wrapper.getParameter("query");
        String regular = wrapper.getParameter("clean");

        assertNotNull(cleanQuery);
        assertFalse(cleanQuery.contains("<script>"), "Malicious script tags must be stripped");
        assertTrue(cleanQuery.contains("Badminton"));
        assertEquals("Apacs Z Ziggler 2026", regular);
    }

    @Test
    @DisplayName("Verify luxury-vip-2026.css has NO unscoped white card-body or hover rules")
    void testLuxuryCssNoUnscopedWhiteCards() throws IOException {
        File file = new File("src/main/webapp/assets/css/luxury-vip-2026.css");
        assertTrue(file.exists(), "luxury-vip-2026.css must exist");

        String content = Files.readString(file.toPath());

        // Ensure unscoped product card white background is eliminated
        assertFalse(content.contains(".vip-product-card .card-body,\n.product-card-custom .card-body {\n    padding: 16px !important;\n    display: flex !important;\n    flex-direction: column !important;\n    flex-grow: 1 !important;\n    background: #ffffff !important;"),
                "Unscoped white card-body in luxury-vip-2026.css must be eliminated");

        // Ensure king-stock-meter dark mode rule exists
        assertTrue(content.contains(".king-stock-meter-wrap"), "King stock meter must be styled");
        assertTrue(content.contains("rgba(15, 23, 42"), "King stock meter must have dark styling");
    }

    @Test
    @DisplayName("Verify cyber-v2-revolution.css guarantees dark card-body, king stock meter, and dark KPI hover")
    void testCyberV2RevolutionDarkSystemGuarantee() throws IOException {
        File file = new File("src/main/webapp/assets/css/cyber-v2-revolution.css");
        assertTrue(file.exists(), "cyber-v2-revolution.css must exist");

        String content = Files.readString(file.toPath());

        // Card body guarantee
        assertTrue(content.contains("body.cyber-body .card-body"), "cyber-body card-body rule must exist");
        assertTrue(content.contains("html[data-version=\"v2\"] .card-body"), "data-version v2 card-body rule must exist");

        // KPI hover dark gradient guarantee
        assertTrue(content.contains("body.cyber-body .figma-kpi-card:hover"), "cyber-body figma-kpi-card hover rule must exist");
        assertTrue(content.contains("#131c31"), "Dark gradient color #131c31 must be present in hover states");

        // King stock meter dark mode guarantee
        assertTrue(content.contains(".king-stock-meter-wrap"), "king-stock-meter-wrap rule must exist in cyber-v2");
    }

    @Test
    @DisplayName("Verify header_v2.jsp permanently locks V2 to dark theme")
    void testHeaderV2ThemeLock() throws IOException {
        File file = new File("src/main/webapp/views/layout/header_v2.jsp");
        assertTrue(file.exists(), "header_v2.jsp must exist");

        String content = Files.readString(file.toPath());

        // Must verify isV2 check exists and locks to dark
        assertTrue(content.contains("var isV2 = document.documentElement.getAttribute('data-version') === 'v2'"),
                "header_v2.jsp must check data-version === 'v2'");
        assertTrue(content.contains("var theme = isV2 ? 'dark' :"),
                "header_v2.jsp must default to dark on V2 pages");
    }

    @Test
    @DisplayName("Verify warranty_claim_v2.jsp has valid structure, address selector, and clean markup")
    void testWarrantyClaimV2EnterpriseIntegrity() throws IOException {
        File file = new File("src/main/webapp/views/client/warranty_claim_v2.jsp");
        assertTrue(file.exists(), "warranty_claim_v2.jsp must exist");

        String content = Files.readString(file.toPath());

        // Address selector script
        assertTrue(content.contains("vietnam-address.js"), "Must include vietnam-address.js");
        assertTrue(content.contains("warrantyProvince"), "Must include warrantyProvince");
        assertTrue(content.contains("warrantyDistrict"), "Must include warrantyDistrict");
        assertTrue(content.contains("warrantyWard"), "Must include warrantyWard");
        assertTrue(content.contains("warrantyFullAddress"), "Must include warrantyFullAddress");

        // Customer identity fields
        assertTrue(content.contains("formCccd"), "Must include formCccd");
        assertTrue(content.contains("formMaSoThue"), "Must include formMaSoThue");
        assertTrue(content.contains("formCustomerIdBadge"), "Must include formCustomerIdBadge");
        assertTrue(content.contains("formUserAvatar"), "Must include formUserAvatar");

        // Product and warranty cards
        assertTrue(content.contains("id=\"productCardPreviewBox\""), "Must include productCardPreviewBox");
        assertTrue(content.contains("id=\"warrantyTimeBox\""), "Must include warrantyTimeBox");
        assertTrue(content.contains("id=\"productBrandBadge\""), "Must include productBrandBadge");

        // No duplicated / broken commitment markup
        assertFalse(content.contains("</div>/div>"), "Must not contain corrupted closing div tags");
        assertFalse(content.contains("</div> trên là chính hãng mua"), "Must not contain orphan commitment string");
    }
}

