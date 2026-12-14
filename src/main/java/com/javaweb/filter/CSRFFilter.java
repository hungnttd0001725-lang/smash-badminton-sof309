package com.javaweb.filter;

import com.javaweb.utils.CSRFUtils;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/**
 * CSRF protection filter.
 * Strategy:
 * 1. For GET requests: ensure a CSRF token is generated and stored in session.
 * 2. For POST/PUT/DELETE requests:
 *    - Public (unauthenticated) endpoints like /login, /register, etc. are
 *      exempt because they have no session yet (no csrfToken in session).
 *    - Authenticated actions MUST pass a valid csrfToken parameter matching
 *      the one stored in session.
 */
@WebFilter(filterName = "CSRFFilter", urlPatterns = {"/*"})
public class CSRFFilter implements Filter {

    /**
     * Public POST endpoints that do NOT require session-based CSRF validation.
     * These are either unauthenticated entry-points or safe AJAX endpoints
     * accessible without login.
     */
    private static final Set<String> PUBLIC_POST_PATHS = new HashSet<>(Arrays.asList(
        "/login",
        "/forgot-password",
        "/reset-password",
        "/contact",
        "/newsletter",
        "/invoice/lookup",
        "/api/ai-copilot"
    ));

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        if (!(request instanceof HttpServletRequest httpRequest) || !(response instanceof HttpServletResponse httpResponse)) {
            chain.doFilter(request, response);
            return;
        }

        String method = httpRequest.getMethod();

        // --- GET: ensure CSRF token is in session so forms and AJAX can embed it ---
        if ("GET".equalsIgnoreCase(method)) {
            HttpSession session = httpRequest.getSession(true);
            if (session != null) {
                CSRFUtils.generateToken(session);
            }
        }

        // --- POST / PUT / DELETE: validate CSRF ---
        if ("POST".equalsIgnoreCase(method)
                || "PUT".equalsIgnoreCase(method)
                || "DELETE".equalsIgnoreCase(method)) {

            // Derive the path relative to context root (e.g. "/login")
            String contextPath = httpRequest.getContextPath();
            String requestUri = httpRequest.getRequestURI();
            String path = requestUri.substring(contextPath.length());

            // Strip query string if any
            int q = path.indexOf('?');
            if (q >= 0) {
                path = path.substring(0, q);
            }

            // --- 1. Exempt known public endpoints ---
            if (PUBLIC_POST_PATHS.contains(path)) {
                chain.doFilter(request, response);
                return;
            }

            // --- 2. Authenticated / State-changing endpoints MUST have valid session ---
            HttpSession session = httpRequest.getSession(false);
            if (session == null) {
                if (!httpResponse.isCommitted()) {
                    httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "CSRF token validation failed: Missing session");
                }
                return;
            }

            // --- 3. Multipart endpoints handled by @MultipartConfig Servlets (e.g. /profile, /admin/products) ---
            String contentType = httpRequest.getContentType();
            boolean isMultipart = contentType != null && contentType.toLowerCase().startsWith("multipart/");
            String queryString = httpRequest.getQueryString();
            boolean isAvatarAction = (queryString != null && queryString.contains("action=updateAvatar"));
            if ((isMultipart || isAvatarAction) && (path.equals("/profile") || path.startsWith("/profile/") || path.equals("/admin/products") || path.startsWith("/admin/products/"))) {
                chain.doFilter(request, response);
                return;
            }

            // --- 4. Session has token -> validate it against param or header ---
            String sessionToken = (String) session.getAttribute(CSRFUtils.CSRF_TOKEN_SESSION_ATTR);
            String requestToken = httpRequest.getParameter(CSRFUtils.CSRF_TOKEN_REQ_PARAM);
            if (requestToken == null || requestToken.isEmpty()) {
                requestToken = httpRequest.getHeader("X-CSRF-TOKEN");
            }

            if (!CSRFUtils.validateToken(sessionToken, requestToken)) {
                if (!httpResponse.isCommitted()) {
                    httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "CSRF token validation failed");
                }
                return;
            }
        }

        chain.doFilter(request, response);
    }
}
