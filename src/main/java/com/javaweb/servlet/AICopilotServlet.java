package com.javaweb.servlet;

import com.javaweb.model.AICopilotActionCard;
import com.javaweb.model.AICopilotResponse;
import com.javaweb.model.ConversationContext;
import com.javaweb.model.NguoiDung;
import com.javaweb.service.AICopilotService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.BufferedReader;
import java.io.IOException;

/**
 * Servlet cung cấp API trò chuyện cùng AI Copilot chuẩn 2026
 * Hỗ trợ các endpoint: /api/ai-copilot và /api/copilot/chat
 */
@WebServlet(name = "AICopilotServlet", urlPatterns = {"/api/ai-copilot", "/api/copilot/chat"})
public class AICopilotServlet extends HttpServlet {
    private final AICopilotService copilotService = AICopilotService.getInstance();

    // In-memory Rate Limiter: Tối đa 30 requests / 60 giây theo IP & Session
    private static final java.util.concurrent.ConcurrentHashMap<String, RateLimitTracker> RATE_LIMIT_CACHE = new java.util.concurrent.ConcurrentHashMap<>();

    private static class RateLimitTracker {
        private int requestCount;
        private long windowStartTime;

        RateLimitTracker() {
            this.requestCount = 1;
            this.windowStartTime = System.currentTimeMillis();
        }

        synchronized boolean allowRequest(int maxRequests, long windowMs) {
            long now = System.currentTimeMillis();
            if (now - windowStartTime > windowMs) {
                windowStartTime = now;
                requestCount = 1;
                return true;
            }
            if (requestCount < maxRequests) {
                requestCount++;
                return true;
            }
            return false;
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");

        HttpSession session = req.getSession();
        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");

        // Rate Limiting Protection (Chống DoS / Brute-force flooding)
        String clientIp = req.getHeader("X-Forwarded-For");
        if (clientIp == null || clientIp.isEmpty()) {
            clientIp = req.getRemoteAddr();
        }
        if (clientIp != null && clientIp.contains(",")) {
            clientIp = clientIp.split(",")[0].trim();
        }
        String rateKey = (clientIp != null ? clientIp : "unknown") + "_" + (session != null ? session.getId() : "nosess");
        RateLimitTracker tracker = RATE_LIMIT_CACHE.computeIfAbsent(rateKey, k -> new RateLimitTracker());
        if (!tracker.allowRequest(30, 60_000L)) {
            resp.setStatus(429);
            resp.getWriter().write("{\"success\":false,\"error\":{\"code\":\"RATE_LIMIT_EXCEEDED\",\"message\":\"Quý khách đang gửi yêu cầu quá nhanh. Vui lòng thử lại sau 60 giây.\"}}");
            return;
        }

        String query = req.getParameter("query");
        if (query == null || query.trim().isEmpty()) {
            query = req.getParameter("message");
        }

        String currentPage = req.getParameter("currentPage");
        if (currentPage == null || currentPage.trim().isEmpty()) {
            currentPage = req.getParameter("currentUrl");
        }
        String pageTitle = req.getParameter("pageTitle");
        String entityIdStr = req.getParameter("entityId");
        String entityType = req.getParameter("entityType");

        // Hỗ trợ parse JSON Body nếu Content-Type là application/json
        String contentType = req.getContentType();
        if ((query == null || query.trim().isEmpty()) && contentType != null && contentType.toLowerCase().contains("application/json")) {
            try {
                StringBuilder body = new StringBuilder();
                BufferedReader reader = req.getReader();
                String line;
                while ((line = reader.readLine()) != null) {
                    body.append(line);
                }
                String jsonStr = body.toString();
                query = extractJsonField(jsonStr, "message");
                if (query == null) query = extractJsonField(jsonStr, "query");
                if (currentPage == null) currentPage = extractJsonField(jsonStr, "currentUrl");
                if (currentPage == null) currentPage = extractJsonField(jsonStr, "currentPage");
                if (pageTitle == null) pageTitle = extractJsonField(jsonStr, "pageTitle");
                if (entityIdStr == null) entityIdStr = extractJsonField(jsonStr, "entityId");
                if (entityType == null) entityType = extractJsonField(jsonStr, "entityType");
            } catch (Exception ignored) {}
        }

        // Chống tràn bộ nhớ: Giới hạn độ dài câu truy vấn tối đa 1000 ký tự
        if (query != null && query.length() > 1000) {
            query = query.substring(0, 1000);
        }

        // Lấy hoặc khởi tạo ConversationContext từ session
        ConversationContext context = (ConversationContext) session.getAttribute("ai_copilot_context");
        if (context == null) {
            context = new ConversationContext();
        }

        if (currentPage != null && !currentPage.trim().isEmpty()) {
            context.setCurrentPage(currentPage.trim());
        }
        if (pageTitle != null && !pageTitle.trim().isEmpty()) {
            context.setPageTitle(pageTitle.trim());
        }
        if (entityIdStr != null && !entityIdStr.trim().isEmpty()) {
            try {
                context.setCurrentEntityId(Integer.parseInt(entityIdStr.trim()));
            } catch (NumberFormatException ignored) {}
        }
        if (entityType != null && !entityType.trim().isEmpty()) {
            context.setCurrentEntityType(entityType.trim());
        }

        AICopilotResponse aiResp = copilotService.processQuery(query, currentUser, req.getContextPath(), context);
        session.setAttribute("ai_copilot_context", context);

        // Escape JSON output an toàn và đầy đủ
        StringBuilder sb = new StringBuilder();
        sb.append("{");
        sb.append("\"reply\":").append(escapeJson(aiResp.getReply())).append(",");
        sb.append("\"intent\":").append(escapeJson(aiResp.getIntent())).append(",");
        sb.append("\"actionType\":").append(escapeJson(aiResp.getActionType())).append(",");
        sb.append("\"actionUrl\":").append(escapeJson(aiResp.getActionUrl())).append(",");
        sb.append("\"actionLabel\":").append(escapeJson(aiResp.getActionLabel())).append(",");
        
        // suggestions
        sb.append("\"suggestions\":[");
        if (aiResp.getSuggestions() != null) {
            for (int i = 0; i < aiResp.getSuggestions().size(); i++) {
                if (i > 0) sb.append(",");
                sb.append(escapeJson(aiResp.getSuggestions().get(i)));
            }
        }
        sb.append("],");

        // steps (Stepper UI)
        sb.append("\"steps\":[");
        if (aiResp.getSteps() != null) {
            for (int i = 0; i < aiResp.getSteps().size(); i++) {
                if (i > 0) sb.append(",");
                sb.append(escapeJson(aiResp.getSteps().get(i)));
            }
        }
        sb.append("],");

        // actionCards (Deep linking)
        sb.append("\"actionCards\":[");
        if (aiResp.getActionCards() != null) {
            for (int i = 0; i < aiResp.getActionCards().size(); i++) {
                if (i > 0) sb.append(",");
                AICopilotActionCard card = aiResp.getActionCards().get(i);
                sb.append("{");
                sb.append("\"title\":").append(escapeJson(card.getTitle())).append(",");
                sb.append("\"description\":").append(escapeJson(card.getDescription())).append(",");
                sb.append("\"url\":").append(escapeJson(card.getUrl())).append(",");
                sb.append("\"ctaText\":").append(escapeJson(card.getCtaText())).append(",");
                sb.append("\"badge\":").append(escapeJson(card.getBadge())).append(",");
                sb.append("\"icon\":").append(escapeJson(card.getIcon()));
                sb.append("}");
            }
        }
        sb.append("]");

        sb.append("}");

        resp.getWriter().write(sb.toString());
    }

    private String extractJsonField(String json, String field) {
        if (json == null) return null;
        String pattern = "\"" + field + "\"\\s*:\\s*\"([^\"]*)\"";
        java.util.regex.Matcher m = java.util.regex.Pattern.compile(pattern).matcher(json);
        if (m.find()) {
            return m.group(1);
        }
        return null;
    }

    private String escapeJson(String s) {
        if (s == null) return "null";
        StringBuilder sb = new StringBuilder("\"");
        for (char c : s.toCharArray()) {
            switch (c) {
                case '"' -> sb.append("\\\"");
                case '\\' -> sb.append("\\\\");
                case '\b' -> sb.append("\\b");
                case '\f' -> sb.append("\\f");
                case '\n' -> sb.append("\\n");
                case '\r' -> sb.append("\\r");
                case '\t' -> sb.append("\\t");
                default -> {
                    if (c < ' ') {
                        String t = "000" + Integer.toHexString(c);
                        sb.append("\\u").append(t.substring(t.length() - 4));
                    } else {
                        sb.append(c);
                    }
                }
            }
        }
        sb.append("\"");
        return sb.toString();
    }
}
