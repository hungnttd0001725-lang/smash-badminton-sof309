package com.javaweb.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.UUID;

/**
 * Enterprise Request Tracing & Correlation Filter (ISO/IEC 25010 Observability)
 * Tự động gắn và lan truyền mã Request Correlation ID (X-Request-ID) qua mọi yêu cầu HTTP,
 * phục vụ việc giám sát thời gian thực, tracing lỗi và đo lường độ trễ hệ thống.
 */
@WebFilter(filterName = "RequestTracingFilter", urlPatterns = {"/*"})
public class RequestTracingFilter implements Filter {

    public static final String REQUEST_ID_HEADER = "X-Request-ID";
    public static final String REQUEST_ID_ATTR = "requestId";

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        if (request instanceof HttpServletRequest && response instanceof HttpServletResponse) {
            HttpServletRequest httpRequest = (HttpServletRequest) request;
            HttpServletResponse httpResponse = (HttpServletResponse) response;

            String requestId = httpRequest.getHeader(REQUEST_ID_HEADER);
            if (requestId == null || requestId.trim().isEmpty()) {
                requestId = "REQ-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
            }

            httpRequest.setAttribute(REQUEST_ID_ATTR, requestId);
            httpResponse.setHeader(REQUEST_ID_HEADER, requestId);
        }

        chain.doFilter(request, response);
    }
}
