package com.javaweb.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Enterprise Modern Security Filter:
 * - Content-Security-Policy (CSP level 3)
 * - Clickjacking (X-Frame-Options: SAMEORIGIN)
 * - MIME-sniffing (X-Content-Type-Options: nosniff)
 * - Cross-Site Scripting (X-XSS-Protection: 1; mode=block)
 * - Referrer Information Leaks (Referrer-Policy: strict-origin-when-cross-origin)
 * - Permissions-Policy (restrict sensitive hardware API access)
 * - Cross-Origin-Opener-Policy (COOP: same-origin-allow-popups)
 * - Cross-Origin-Resource-Policy (CORP: cross-origin)
 * - Strict-Transport-Security (HSTS) on HTTPS / Cloud Proxies
 * - Path traversal / Null-byte injection block
 */
@WebFilter(filterName = "SecurityFilter", urlPatterns = {"/*"})
public class SecurityFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        if (request instanceof HttpServletRequest httpRequest && response instanceof HttpServletResponse httpResponse) {
            
            // Path traversal & Null-byte defense
            String uri = httpRequest.getRequestURI();
            if (uri != null && (uri.contains("\0") || uri.contains("%00") || uri.contains("/..") || uri.contains("..\\"))) {
                httpResponse.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid request path detected by SecurityFilter");
                return;
            }

            // Tối ưu hóa tải trang mượt mà: Cache tài nguyên tĩnh (CSS, JS, Fonts, Images) 7 ngày
            if (isStaticResource(uri)) {
                httpResponse.setHeader("Cache-Control", "public, max-age=604800, immutable");
            } else {
                // Bảo mật trang dữ liệu động: Không lưu cache dữ liệu cá nhân
                httpResponse.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
                httpResponse.setHeader("Pragma", "no-cache");
                httpResponse.setDateHeader("Expires", 0);
            }

            // Ngăn chặn trang bị nhúng vào iframe từ domain khác (Clickjacking Defense)
            httpResponse.setHeader("X-Frame-Options", "SAMEORIGIN");
            
            // Ngăn trình duyệt cố gắng đoán MIME type ngoài Content-Type đã khai báo
            httpResponse.setHeader("X-Content-Type-Options", "nosniff");
            
            // Kích hoạt bộ lọc XSS tích hợp sẵn trên các trình duyệt cũ/tương thích
            httpResponse.setHeader("X-XSS-Protection", "1; mode=block");
            
            // Bảo vệ thông tin Referer khi chuyển tiếp ra ngoài website
            httpResponse.setHeader("Referrer-Policy", "strict-origin-when-cross-origin");
            
            // Giới hạn quyền truy cập các API thiết bị nhạy cảm
            httpResponse.setHeader("Permissions-Policy", "camera=(), microphone=(), geolocation=()");

            // Cross-Origin Isolation headers for modern enterprise security
            httpResponse.setHeader("Cross-Origin-Opener-Policy", "same-origin-allow-popups");
            httpResponse.setHeader("Cross-Origin-Resource-Policy", "cross-origin");

            // HSTS when over HTTPS or behind reverse proxy with HTTPS termination
            String proto = httpRequest.getHeader("X-Forwarded-Proto");
            if (httpRequest.isSecure() || "https".equalsIgnoreCase(proto)) {
                httpResponse.setHeader("Strict-Transport-Security", "max-age=31536000; includeSubDomains; preload");
            }

            // Content Security Policy tương thích Bootstrap 5, CDN, FontAwesome, Google Fonts, React & Babel
            httpResponse.setHeader("Content-Security-Policy", 
                "default-src 'self'; " +
                "script-src 'self' 'unsafe-inline' 'unsafe-eval' https://cdn.jsdelivr.net https://unpkg.com; " +
                "style-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net https://fonts.googleapis.com https://cdnjs.cloudflare.com; " +
                "font-src 'self' https://cdn.jsdelivr.net https://fonts.gstatic.com https://cdnjs.cloudflare.com data:; " +
                "img-src 'self' data: https: http:; " +
                "connect-src 'self' https://provinces.open-api.vn https://open-api.vn; " +
                "frame-src 'self' https://www.google.com https://maps.google.com; " +
                "object-src 'none'; " +
                "base-uri 'self'; " +
                "frame-ancestors 'self';"
            );
        }
        chain.doFilter(request, response);
    }

    private boolean isStaticResource(String uri) {
        if (uri == null) {
            return false;
        }
        String lower = uri.toLowerCase();
        return lower.endsWith(".css") || lower.endsWith(".js") || lower.endsWith(".png")
                || lower.endsWith(".jpg") || lower.endsWith(".jpeg") || lower.endsWith(".gif")
                || lower.endsWith(".svg") || lower.endsWith(".ico") || lower.endsWith(".woff")
                || lower.endsWith(".woff2") || lower.endsWith(".ttf") || lower.contains("/assets/");
    }

    @Override
    public void destroy() {
    }
}

