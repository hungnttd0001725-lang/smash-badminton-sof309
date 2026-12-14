package com.javaweb.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * UTF-8 Encoding Filter -- Fix loi font tieng Viet tren toan bo website.
 * Dat truoc tat ca filter khac (order = 1) de dam bao encoding duoc thiet lap
 * truoc khi bat ky response nao duoc ghi ra.
 *
 * Giai phap:
 *  - request.setCharacterEncoding("UTF-8")  : doc du lieu POST dung UTF-8
 *  - response.setCharacterEncoding("UTF-8") : tra ve HTML/CSS dung UTF-8
 *  - Content-Type header ro rang             : buoc browser hieu UTF-8
 */
@WebFilter(
    filterName = "EncodingFilter",
    urlPatterns = {"/*"},
    dispatcherTypes = {
        DispatcherType.REQUEST,
        DispatcherType.FORWARD,
        DispatcherType.INCLUDE,
        DispatcherType.ERROR
    }
)
public class EncodingFilter implements Filter {

    private static final String UTF8 = "UTF-8";

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // No-op
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        // 1. Dat encoding cho request (du lieu POST form, JSON body...)
        if (request.getCharacterEncoding() == null ||
            !UTF8.equalsIgnoreCase(request.getCharacterEncoding())) {
            request.setCharacterEncoding(UTF8);
        }

        // 2. Dat encoding cho response truoc khi chain chay
        response.setCharacterEncoding(UTF8);

        // 3. Neu la HTTP response, them Content-Type header ro rang neu chua co
        if (response instanceof HttpServletResponse httpResp &&
            request instanceof HttpServletRequest httpReq) {

            String uri = httpReq.getRequestURI();
            String contentType = httpResp.getContentType();

            // Chi set Content-Type cho cac response HTML (JSP pages)
            // Khong ghi de len CSS/JS/image resources
            if (contentType == null) {
                if (uri.endsWith(".css")) {
                    httpResp.setContentType("text/css;charset=UTF-8");
                } else if (uri.endsWith(".js")) {
                    httpResp.setContentType("application/javascript;charset=UTF-8");
                } else if (uri.endsWith(".json")) {
                    httpResp.setContentType("application/json;charset=UTF-8");
                } else if (!uri.matches(".*\\.(png|jpg|jpeg|gif|webp|svg|ico|woff|woff2|ttf|eot)$")) {
                    // Mac dinh la HTML cho tat ca JSP/Servlet responses
                    httpResp.setContentType("text/html;charset=UTF-8");
                }
            } else if (!contentType.toLowerCase().contains("charset")) {
                // Co content type nhung chua co charset -- them vao
                if (contentType.contains("text/html")) {
                    httpResp.setContentType("text/html;charset=UTF-8");
                } else if (contentType.contains("text/css")) {
                    httpResp.setContentType("text/css;charset=UTF-8");
                }
            }

            // 4. Them response header bao dam browser doc UTF-8
            httpResp.setHeader("Content-Language", "vi-VN");
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // No-op
    }
}
