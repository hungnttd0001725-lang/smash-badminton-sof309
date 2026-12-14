package com.javaweb.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.Serial;

/**
 * Controller chuyển đổi giao diện hệ thống giữa Phiên bản V1 và Phiên bản V2 Pro.
 * Cập nhật đồng bộ cả Session và Cookie 30 ngày, tự động chuyển tiếp an toàn (Zero-404).
 */
@WebServlet(name = "VersionSwitchServlet", urlPatterns = {"/switch-version", "/set-version"})
public class VersionSwitchServlet extends HttpServlet {
    @Serial
    private static final long serialVersionUID = 1L;

    public static final String SESSION_VERSION = "SITE_VERSION";
    public static final String COOKIE_VERSION = "badminton_site_version";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        handleVersionSwitch(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        handleVersionSwitch(request, response);
    }

    private void handleVersionSwitch(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String versionParam = request.getParameter("v");
        if (versionParam == null || versionParam.trim().isEmpty()) {
            versionParam = request.getParameter("version");
        }

        String targetVersion = "v2".equalsIgnoreCase(versionParam) ? "v2" : "v1";

        // 1. Cập nhật Session
        HttpSession session = request.getSession(true);
        session.setAttribute(SESSION_VERSION, targetVersion);

        // 2. Cập nhật Cookie dài hạn (30 ngày)
        Cookie versionCookie = new Cookie(COOKIE_VERSION, targetVersion);
        versionCookie.setMaxAge(30 * 24 * 60 * 60);
        versionCookie.setPath("/");
        versionCookie.setHttpOnly(false);
        response.addCookie(versionCookie);

        // 3. Hỗ trợ AJAX / Fetch
        String requestedWith = request.getHeader("X-Requested-With");
        String accept = request.getHeader("Accept");
        if ("XMLHttpRequest".equalsIgnoreCase(requestedWith) || (accept != null && accept.contains("application/json"))) {
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().write(String.format("{\"success\":true,\"version\":\"%s\"}", targetVersion));
            return;
        }

        // 4. Xác định URL chuyển hướng an toàn
        String redirectUrl = request.getParameter("redirect");
        if (redirectUrl == null || redirectUrl.trim().isEmpty()) {
            redirectUrl = request.getHeader("Referer");
        }

        String contextPath = request.getContextPath();
        String finalUrl = contextPath + "/home";

        if (redirectUrl != null && !redirectUrl.trim().isEmpty()) {
            // Không chuyển hướng lại trang báo lỗi 404/500
            if (!redirectUrl.contains("/404") && !redirectUrl.contains("/500") && !redirectUrl.contains("/views/")) {
                // Làm sạch các query parameter site_version cũ để tránh xung đột
                String cleaned = redirectUrl.replaceAll("[?&]site_version=[^&]*", "");
                cleaned = cleaned.replaceAll("[?&]v=[^&]*", "");
                cleaned = cleaned.replaceAll("[?&]version=[^&]*", "");
                // Xóa tiền tố /v1/ hoặc /v2/ nếu có trong URL referer
                cleaned = cleaned.replace("/v1/", "/").replace("/v2/", "/");
                finalUrl = cleaned;
            }
        }

        response.sendRedirect(finalUrl);
    }
}
