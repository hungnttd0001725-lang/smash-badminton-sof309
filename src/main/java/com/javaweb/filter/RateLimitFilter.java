package com.javaweb.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * NFR-03: Rate Limiting & DoS / Brute-force Protection Filter.
 * Áp dụng cơ chế In-Memory Sliding Window / Token Bucket theo IP khách hàng.
 * Bảo vệ tối đa các endpoint nhạy cảm:
 * - /login (Brute-force password attack)
 * - /register (Spam account creation)
 * - /forgot-password, /reset-password (Token generation spam)
 * - /api/ai-copilot (Resource exhaustion)
 * - /contact, /newsletter (Spam submissions)
 */
@WebFilter(filterName = "RateLimitFilter", urlPatterns = {"/*"})
public class RateLimitFilter implements Filter {

    /**
     * Cấu trúc lưu vết số request của một IP trong cửa sổ thời gian 1 phút
     */
    public static class RequestCounter {
        private final long windowStartTime;
        private final AtomicInteger count;

        public RequestCounter(long windowStartTime) {
            this.windowStartTime = windowStartTime;
            this.count = new AtomicInteger(1);
        }

        public int increment() {
            return count.incrementAndGet();
        }

        public long getWindowStartTime() {
            return windowStartTime;
        }

        public int getCount() {
            return count.get();
        }
    }

    // Bộ nhớ lưu trữ theo "IP:EndpointCategory"
    private static final ConcurrentHashMap<String, RequestCounter> CLIENT_REQUEST_MAP = new ConcurrentHashMap<>();
    
    // Chu kỳ làm sạch bộ nhớ: mỗi 60 giây
    private static final long WINDOW_MS = 60 * 1000L;
    private static volatile long lastCleanupTime = System.currentTimeMillis();

    // Giới hạn số lượng request tối đa trong 1 phút cho từng nhóm
    public static final int LIMIT_LOGIN = 15;             // Tối đa 15 lần login/phút per IP
    public static final int LIMIT_REGISTER = 6;           // Tối đa 6 lần đăng ký/phút per IP
    public static final int LIMIT_FORGOT_PW = 6;          // Tối đa 6 lần quên mật khẩu/phút per IP
    public static final int LIMIT_AI_COPILOT = 35;        // Tối đa 35 lượt AI query/phút per IP
    public static final int LIMIT_FORM_SUBMISSION = 15;   // Tối đa 15 lần gửi form liên hệ/newsletter
    public static final int LIMIT_DEFAULT_WRITE = 60;     // Tối đa 60 POST/PUT/DELETE khác
    public static final int LIMIT_GLOBAL_GET = 240;       // Tối đa 240 GET/phút per IP

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        if (!(request instanceof HttpServletRequest httpRequest) || !(response instanceof HttpServletResponse httpResponse)) {
            chain.doFilter(request, response);
            return;
        }

        // Bỏ qua tài nguyên tĩnh (css, js, images, webfonts)
        String uri = httpRequest.getRequestURI();
        if (isStaticResource(uri)) {
            chain.doFilter(request, response);
            return;
        }

        cleanupExpiredWindows();

        String clientIp = extractClientIp(httpRequest);
        String method = httpRequest.getMethod();
        String path = getRelativePath(httpRequest);

        int maxAllowed = resolveLimit(method, path);
        String category = resolveCategory(method, path);
        String trackerKey = clientIp + ":" + category;

        long now = System.currentTimeMillis();
        RequestCounter counter = CLIENT_REQUEST_MAP.compute(trackerKey, (key, existing) -> {
            if (existing == null || (now - existing.getWindowStartTime() > WINDOW_MS)) {
                return new RequestCounter(now);
            } else {
                existing.increment();
                return existing;
            }
        });

        if (counter.getCount() > maxAllowed) {
            long retryAfterSeconds = Math.max(1, (WINDOW_MS - (now - counter.getWindowStartTime())) / 1000L);
            httpResponse.setStatus(429); // 429 Too Many Requests
            httpResponse.setHeader("Retry-After", String.valueOf(retryAfterSeconds));

            // Trả về định dạng JSON nếu là AJAX/API hoặc HTML nếu là web thông thường
            boolean isApiOrAjax = "XMLHttpRequest".equalsIgnoreCase(httpRequest.getHeader("X-Requested-With"))
                    || uri.contains("/api/")
                    || "application/json".equalsIgnoreCase(httpRequest.getContentType());

            if (isApiOrAjax) {
                httpResponse.setContentType("application/json;charset=UTF-8");
                httpResponse.getWriter().write(String.format(
                        "{\"success\": false, \"code\": 429, \"message\": \"Bạn thao tác quá nhanh. Vui lòng thử lại sau %d giây.\", \"retryAfter\": %d}",
                        retryAfterSeconds, retryAfterSeconds
                ));
            } else {
                httpResponse.setContentType("text/html;charset=UTF-8");
                httpResponse.getWriter().write(String.format(
                        "<!DOCTYPE html><html lang='vi'><head><meta charset='UTF-8'><title>429 - Thao tác quá nhanh</title>" +
                        "<style>body{font-family:sans-serif;display:flex;align-items:center;justify-content:center;height:100vh;margin:0;background:#f8fafc;color:#1e293b;}" +
                        ".card{background:#fff;padding:2.5rem;border-radius:1rem;box-shadow:0 10px 25px rgba(0,0,0,0.05);text-align:center;max-width:480px;}" +
                        "h1{color:#ef4444;margin-top:0;font-size:2rem;}p{color:#64748b;line-height:1.6;}" +
                        "a{display:inline-block;margin-top:1.5rem;padding:0.75rem 1.5rem;background:#0ea5e9;color:#fff;border-radius:0.5rem;text-decoration:none;font-weight:600;}" +
                        "</style></head><body><div class='card'><h1>429 - Quá Nhiều Yêu Cầu</h1>" +
                        "<p>Hệ thống phát hiện tần suất gửi yêu cầu quá nhanh từ thiết bị của bạn nhằm bảo vệ an ninh hệ thống.<br>" +
                        "Vui lòng đợi <strong>%d giây</strong> trước khi thực hiện lại thao tác.</p>" +
                        "<a href='%s/home'>Quay về Trang Chủ</a></div></body></html>",
                        retryAfterSeconds, httpRequest.getContextPath()
                ));
            }
            return;
        }

        chain.doFilter(request, response);
    }

    private static final java.util.regex.Pattern IPV4_PATTERN =
            java.util.regex.Pattern.compile("^((25[0-5]|(2[0-4]|1\\d|[1-9]|)\\d)\\.?\\b){4}$");

    /**
     * Phân giải Client IP an toàn, chống giả mạo X-Forwarded-For khi kết nối trực tiếp
     */
    public static String extractClientIp(HttpServletRequest request) {
        String remoteAddr = request.getRemoteAddr();
        boolean isLocalProxy = "127.0.0.1".equals(remoteAddr)
                || "0:0:0:0:0:0:0:1".equals(remoteAddr)
                || "::1".equals(remoteAddr)
                || "localhost".equalsIgnoreCase(remoteAddr);

        if (isLocalProxy) {
            String ip = request.getHeader("X-Forwarded-For");
            if (ip != null && !ip.trim().isEmpty() && !"unknown".equalsIgnoreCase(ip)) {
                String candidate = ip.split(",")[0].trim();
                if (IPV4_PATTERN.matcher(candidate).matches() || candidate.contains(":")) {
                    return candidate;
                }
            }
            ip = request.getHeader("X-Real-IP");
            if (ip != null && !ip.trim().isEmpty() && !"unknown".equalsIgnoreCase(ip)) {
                String candidate = ip.trim();
                if (IPV4_PATTERN.matcher(candidate).matches() || candidate.contains(":")) {
                    return candidate;
                }
            }
        }
        return remoteAddr != null ? remoteAddr : "127.0.0.1";
    }

    private String getRelativePath(HttpServletRequest request) {
        String ctx = request.getContextPath();
        String uri = request.getRequestURI();
        String path = uri.substring(ctx.length());
        int q = path.indexOf('?');
        return q >= 0 ? path.substring(0, q) : path;
    }

    public static int resolveLimit(String method, String path) {
        boolean isPost = "POST".equalsIgnoreCase(method) || "PUT".equalsIgnoreCase(method) || "DELETE".equalsIgnoreCase(method);
        if (isPost) {
            if ("/login".equalsIgnoreCase(path)) return LIMIT_LOGIN;
            if ("/register".equalsIgnoreCase(path)) return LIMIT_REGISTER;
            if ("/forgot-password".equalsIgnoreCase(path) || "/reset-password".equalsIgnoreCase(path)) return LIMIT_FORGOT_PW;
            if ("/api/ai-copilot".equalsIgnoreCase(path)) return LIMIT_AI_COPILOT;
            if ("/contact".equalsIgnoreCase(path) || "/newsletter".equalsIgnoreCase(path)) return LIMIT_FORM_SUBMISSION;
            return LIMIT_DEFAULT_WRITE;
        }
        return LIMIT_GLOBAL_GET;
    }

    public static String resolveCategory(String method, String path) {
        if ("POST".equalsIgnoreCase(method)) {
            if ("/login".equalsIgnoreCase(path)) return "AUTH_LOGIN";
            if ("/register".equalsIgnoreCase(path)) return "AUTH_REGISTER";
            if ("/forgot-password".equalsIgnoreCase(path) || "/reset-password".equalsIgnoreCase(path)) return "AUTH_FORGOT";
            if ("/api/ai-copilot".equalsIgnoreCase(path)) return "AI_COPILOT";
            if ("/contact".equalsIgnoreCase(path) || "/newsletter".equalsIgnoreCase(path)) return "SUBMIT_FORM";
            return "WRITE_OP";
        }
        return "READ_OP";
    }

    private boolean isStaticResource(String uri) {
        if (uri == null) return false;
        String lower = uri.toLowerCase();
        return lower.endsWith(".css") || lower.endsWith(".js") || lower.endsWith(".png")
                || lower.endsWith(".jpg") || lower.endsWith(".jpeg") || lower.endsWith(".gif")
                || lower.endsWith(".svg") || lower.endsWith(".ico") || lower.endsWith(".woff")
                || lower.endsWith(".woff2") || lower.endsWith(".ttf") || lower.contains("/assets/");
    }

    private void cleanupExpiredWindows() {
        long now = System.currentTimeMillis();
        if (now - lastCleanupTime > WINDOW_MS * 2) {
            synchronized (RateLimitFilter.class) {
                if (now - lastCleanupTime > WINDOW_MS * 2) {
                    CLIENT_REQUEST_MAP.entrySet().removeIf(entry -> (now - entry.getValue().getWindowStartTime()) > WINDOW_MS);
                    lastCleanupTime = now;
                }
            }
        }
    }

    /**
     * Dùng cho Unit Test để reset bộ nhớ
     */
    public static void resetMemoryForTesting() {
        CLIENT_REQUEST_MAP.clear();
    }

    @Override
    public void destroy() {
        CLIENT_REQUEST_MAP.clear();
    }
}
