package com.javaweb.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Điều phối định tuyến 3 tầng URL linh hoạt cho toàn hệ thống:
 * 1. Link gốc : http://localhost:8080/badmintonshop.vn/admin/ (đọc session/cookie)
 * 2. Link V1  : http://localhost:8080/badmintonshop.vn/v1/admin/ (ép buộc V1)
 * 3. Link V2  : http://localhost:8080/badmintonshop.vn/v2/admin/ (ép buộc V2)
 */
@WebFilter(filterName = "VersionRoutingFilter", urlPatterns = {"/*"})
public class VersionRoutingFilter implements Filter {

    public static final String SESSION_VERSION = "SITE_VERSION";
    public static final String COOKIE_VERSION = "badminton_site_version";

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(true);

        String uri = req.getRequestURI();
        String contextPath = req.getContextPath();
        String path = (contextPath != null && !contextPath.isEmpty() && uri.startsWith(contextPath))
                ? uri.substring(contextPath.length())
                : uri;

        // Bỏ qua tài nguyên tĩnh (css, js, hình ảnh, font chữ, webp, svg...)
        if (path.startsWith("/assets/") || path.startsWith("/views/") || path.contains(".css")
                || path.contains(".js") || path.contains(".png") || path.contains(".jpg")
                || path.contains(".svg") || path.contains(".webp") || path.contains(".woff")
                || path.contains(".ttf")) {
            chain.doFilter(request, response);
            return;
        }

        // Hỗ trợ tham số URL query ?site_version=v1 hoặc ?site_version=v2
        String queryVersion = req.getParameter("site_version");
        if (queryVersion != null && (queryVersion.equalsIgnoreCase("v1") || queryVersion.equalsIgnoreCase("v2"))) {
            String v = queryVersion.toLowerCase();
            session.setAttribute(SESSION_VERSION, v);
            setVersionCookie(res, v);
        }

        // 1. Phân giải URL cố định Phiên bản V1 (/v1/...)
        if (path.startsWith("/v1/") || path.equals("/v1")) {
            session.setAttribute(SESSION_VERSION, "v1");
            setVersionCookie(res, "v1");
            String targetPath = path.length() > 3 ? path.substring(3) : "/home";
            if (targetPath.isEmpty() || targetPath.equals("/")) {
                targetPath = "/home";
            }
            targetPath = sanitizeTargetPath(targetPath);
            req.getRequestDispatcher(targetPath).forward(req, res);
            return;
        }

        // 2. Phân giải URL cố định Phiên bản V2 (/v2/...)
        if (path.startsWith("/v2/") || path.equals("/v2")) {
            session.setAttribute(SESSION_VERSION, "v2");
            setVersionCookie(res, "v2");
            String targetPath = path.length() > 3 ? path.substring(3) : "/home";
            if (targetPath.isEmpty() || targetPath.equals("/")) {
                targetPath = "/home";
            }
            targetPath = sanitizeTargetPath(targetPath);
            req.getRequestDispatcher(targetPath).forward(req, res);
            return;
        }

        // 3. Link gốc không tiền tố (/admin/..., /home, ...)
        // Khi mở trang web lên, nếu chưa có session thì kiểm tra Cookie hoặc mặc định là V1.
        if (session.getAttribute(SESSION_VERSION) == null) {
            String cookieV = getVersionFromCookie(req);
            if (cookieV != null && (cookieV.equals("v1") || cookieV.equals("v2"))) {
                session.setAttribute(SESSION_VERSION, cookieV);
            } else {
                session.setAttribute(SESSION_VERSION, "v1");
            }
        }

        chain.doFilter(request, response);
    }

    private void setVersionCookie(HttpServletResponse res, String version) {
        Cookie c = new Cookie(COOKIE_VERSION, version);
        c.setMaxAge(30 * 24 * 60 * 60); // 30 ngày
        c.setPath("/");
        c.setHttpOnly(false);
        res.addCookie(c);
    }

    private String getVersionFromCookie(HttpServletRequest req) {
        if (req.getCookies() != null) {
            for (Cookie c : req.getCookies()) {
                if (COOKIE_VERSION.equals(c.getName())) {
                    return c.getValue();
                }
            }
        }
        return null;
    }

    private String sanitizeTargetPath(String targetPath) {
        if (targetPath == null || targetPath.isEmpty() || targetPath.equals("/")) {
            return "/home";
        }
        if (targetPath.startsWith("/views/")) {
            if (targetPath.contains("home")) return "/home";
            if (targetPath.contains("product_list")) return "/products";
            if (targetPath.contains("product_detail")) return "/products";
            if (targetPath.contains("cart")) return "/cart";
            if (targetPath.contains("checkout")) return "/checkout";
            if (targetPath.contains("profile")) return "/profile";
            if (targetPath.contains("login")) return "/login";
            if (targetPath.contains("register")) return "/register";
            if (targetPath.contains("dashboard") || targetPath.contains("/admin/")) return "/admin/dashboard";
            return "/home";
        }
        return targetPath;
    }
}
