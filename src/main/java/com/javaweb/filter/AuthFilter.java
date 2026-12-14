package com.javaweb.filter;


import com.javaweb.utils.ViewResolver;
import com.javaweb.model.NguoiDung;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Filter bảo vệ các route /admin/*.
 * Chỉ cho phép user đã đăng nhập với vai trò Admin truy cập.
 * NFR-02: Authorization, Access Control.
 */
@WebFilter(filterName = "AuthFilter", urlPatterns = {"/admin/*"})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        boolean isLoggedIn = (session != null && session.getAttribute("user") != null);
        boolean isAuthorized = false;

        if (isLoggedIn) {
            Object userObj = session.getAttribute("user");
            if (userObj instanceof NguoiDung) {
                NguoiDung user = (NguoiDung) userObj;
                
                // Đồng bộ vai trò mới nhất từ CSDL định kỳ (60 giây một lần) để tránh nghẽn Database
                Long lastRoleCheck = (Long) session.getAttribute("LAST_ROLE_CHECK");
                long now = System.currentTimeMillis();
                if (lastRoleCheck == null || (now - lastRoleCheck) > 60_000L) {
                    try {
                        com.javaweb.dao.UserDAO uDao = new com.javaweb.dao.UserDAO();
                        NguoiDung dbUser = uDao.findById(user.getMaNguoiDung());
                        if (dbUser != null) {
                            user = dbUser;
                            session.setAttribute("user", dbUser);
                        }
                    } catch (Exception ignored) {
                    }
                    session.setAttribute("LAST_ROLE_CHECK", now);
                }

                String path = httpRequest.getRequestURI();

                // 1. Admin: Toàn quyền truy cập tất cả chức năng
                if (user.isAdmin()) {
                    isAuthorized = true;
                }
                // 2. Staff: Truy cập Đơn hàng, Sản phẩm, Dashboard
                else if (user.isStaff()) {
                    if (path.contains("/admin/orders") || path.contains("/admin/products")
                            || path.contains("/admin/dashboard")) {
                        isAuthorized = true;
                    }
                }
                // 3. Warehouse: Truy cập Kho hàng, Sản phẩm, Dashboard
                else if (user.isWarehouse()) {
                    if (path.contains("/admin/inventory") || path.contains("/admin/products")
                            || path.contains("/admin/dashboard")) {
                        isAuthorized = true;
                    }
                }
                // 4. Technician: Truy cập Đan vợt, Bảo hành, Dashboard
                else if (user.isTechnician()) {
                    if (path.contains("/admin/stringing") || path.contains("/admin/warranty") || path.contains("/admin/dashboard")) {
                        isAuthorized = true;
                    }
                }
            }
        }

        if (!isAuthorized) {
            if (isLoggedIn) {
                // Đã đăng nhập nhưng không đủ quyền (Customer truy cập /admin) -> Trả về màn hình 403 tuyệt đẹp, không redirect loop!
                httpResponse.setStatus(HttpServletResponse.SC_FORBIDDEN);
                httpRequest.setAttribute("deniedPath", httpRequest.getRequestURI());
                NguoiDung u = (NguoiDung) session.getAttribute("user");
                if (u != null) {
                    httpRequest.setAttribute("userRole", u.getVaiTro());
                    httpRequest.setAttribute("userName", u.getHoTen());
                }
                httpRequest.getRequestDispatcher(ViewResolver.resolve(httpRequest, "error", "403")).forward(httpRequest, httpResponse);
                return;
            }

            // Chưa đăng nhập -> chuyển hướng sang trang đăng nhập
            String returnUrl = httpRequest.getRequestURI();
            if (httpRequest.getQueryString() != null) {
                returnUrl += "?" + httpRequest.getQueryString();
            }
            if (session != null) {
                session.setAttribute("errorMessage", "Vui lòng đăng nhập với tài khoản có quyền Quản trị viên để tiếp tục.");
            }
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login?returnUrl=" + java.net.URLEncoder.encode(returnUrl, java.nio.charset.StandardCharsets.UTF_8));
            return;
        }

        // Preload admin UI data to eliminate DB queries from JSP scriptlets
        try {
            com.javaweb.dao.ThanhToanDAO ttDao = new com.javaweb.dao.ThanhToanDAO();
            com.javaweb.dao.ThongBaoDAO tbDao = new com.javaweb.dao.ThongBaoDAO();
            int pendingPaymentCount = ttDao.countPendingPayments();
            NguoiDung currentAdmin = (NguoiDung) session.getAttribute("user");
            java.util.List<com.javaweb.model.ThongBao> adminNotifications = null;
            int adminUnreadCount = 0;
            if (currentAdmin != null) {
                adminNotifications = tbDao.getRecentNotifications(currentAdmin.getMaNguoiDung(), 6);
                adminUnreadCount = tbDao.getUnreadCount(currentAdmin.getMaNguoiDung());
            }
            httpRequest.setAttribute("pendingPaymentCount", pendingPaymentCount);
            httpRequest.setAttribute("adminNotifications", adminNotifications);
            httpRequest.setAttribute("adminUnreadCount", adminUnreadCount);
        } catch (Exception ignored) {}

        String reqPath = httpRequest.getRequestURI();
        if (reqPath != null) {
            String lowerPath = reqPath.toLowerCase();
            if (lowerPath.endsWith("/admin/dashboard/v2") || lowerPath.endsWith("/admin/dashboard/v2/")) {
                httpRequest.getRequestDispatcher("/admin/dashboard?v=2").forward(request, response);
                return;
            }
            if (lowerPath.endsWith("/admin/dashboard/v1") || lowerPath.endsWith("/admin/dashboard/v1/")) {
                httpRequest.getRequestDispatcher("/admin/dashboard?v=1").forward(request, response);
                return;
            }
        }

        chain.doFilter(request, response);
    }
}
