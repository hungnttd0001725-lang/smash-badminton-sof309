package com.javaweb.servlet;

import com.javaweb.utils.ViewResolver;
import com.javaweb.model.NguoiDung;
import com.javaweb.service.UserService;
import com.javaweb.utils.ValidationUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Cookie;

import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * FR-02: Đăng nhập - sử dụng SHA-256 + Salt, session fixation protection.
 */
@WebServlet(name = "LoginServlet", urlPatterns = { "/login" })
public class LoginServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(LoginServlet.class.getName());
    private final UserService userService = new UserService();
    private final com.javaweb.dao.LogHeThongDAO logDAO = new com.javaweb.dao.LogHeThongDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String returnUrl = request.getParameter("returnUrl");
        if (returnUrl == null || returnUrl.trim().isEmpty()) {
            returnUrl = request.getParameter("redirect");
        }

        // Nếu đã đăng nhập, redirect thẳng
        HttpSession existingSession = request.getSession(false);
        if (existingSession != null && existingSession.getAttribute("user") != null) {
            NguoiDung user = (NguoiDung) existingSession.getAttribute("user");
            if (user.isAdmin()) {
                String adminDashboard = request.getContextPath() + "/admin/dashboard";
                if (returnUrl != null && returnUrl.contains("/admin/")) {
                    response.sendRedirect(com.javaweb.utils.RedirectUtil.sanitize(returnUrl, request.getContextPath(),
                            adminDashboard));
                } else {
                    response.sendRedirect(adminDashboard);
                }
                return;
            }
            String defaultTarget = user.isTechnician() ? (request.getContextPath() + "/technician")
                    : (request.getContextPath() + "/home");

            // Bảo vệ: Khách hàng không được redirect vào khu vực /admin/*
            if (!user.isAdmin() && !user.isStaff() && !user.isWarehouse() && !user.isTechnician()
                    && returnUrl != null && returnUrl.contains("/admin/")) {
                returnUrl = null;
            }
            String safeRedirect = com.javaweb.utils.RedirectUtil.sanitize(returnUrl, request.getContextPath(),
                    defaultTarget);
            response.sendRedirect(safeRedirect);
            return;
        }

        if (returnUrl != null && !returnUrl.trim().isEmpty()) {
            request.setAttribute("returnUrl", returnUrl.trim());
        }

        // Kiểm tra cookie remember me
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("rememberEmail".equals(cookie.getName())) {
                    request.setAttribute("rememberedEmail", cookie.getValue());
                }
            }
        }
        request.getRequestDispatcher(com.javaweb.utils.ViewResolver.resolve(request, "client", "login"))
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        if (email == null || email.trim().isEmpty()) {
            email = request.getParameter("identifier");
        }
        if (email == null || email.trim().isEmpty()) {
            email = request.getParameter("username");
        }
        if (email == null || email.trim().isEmpty()) {
            email = request.getParameter("account");
        }

        String password = request.getParameter("password");
        if (password == null || password.trim().isEmpty()) {
            password = request.getParameter("matKhau");
        }
        if (password == null || password.trim().isEmpty()) {
            password = request.getParameter("pwd");
        }

        String remember = request.getParameter("remember");
        if (remember == null || remember.trim().isEmpty()) {
            remember = request.getParameter("rememberMe");
        }

        String returnUrl = request.getParameter("returnUrl");
        if (returnUrl == null || returnUrl.trim().isEmpty()) {
            returnUrl = request.getParameter("redirect");
        }

        // Server validation
        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Vui lòng nhập đầy đủ thông tin đăng nhập.");
            if (returnUrl != null)
                request.setAttribute("returnUrl", returnUrl);
            request.getRequestDispatcher(com.javaweb.utils.ViewResolver.resolve(request, "client", "login"))
                    .forward(request, response);
            return;
        }

        String identifier = email; // Hỗ trợ cả Email và Username
        if (identifier.contains("@")) {
            if (!ValidationUtils.isValidEmail(identifier)) {
                request.setAttribute("errorMessage", "Định dạng Email không hợp lệ.");
                request.setAttribute("email", identifier);
                if (returnUrl != null)
                    request.setAttribute("returnUrl", returnUrl);
                request.getRequestDispatcher(com.javaweb.utils.ViewResolver.resolve(request, "client", "login"))
                        .forward(request, response);
                return;
            }
        } else {
            // Xác thực định dạng Username
            if (!identifier.trim().matches("^[a-zA-Z0-9_]{3,50}$")) {
                request.setAttribute("errorMessage",
                        "Tên đăng nhập (Username) phải từ 3 đến 50 ký tự và không chứa ký tự đặc biệt.");
                request.setAttribute("email", identifier);
                if (returnUrl != null)
                    request.setAttribute("returnUrl", returnUrl);
                request.getRequestDispatcher(com.javaweb.utils.ViewResolver.resolve(request, "client", "login"))
                        .forward(request, response);
                return;
            }
        }

        // Phòng thủ Brute-force & Credential Stuffing: Kiểm tra khóa tạm thời
        if (com.javaweb.utils.LoginSecurityManager.isAccountLocked(identifier)) {
            long waitSec = com.javaweb.utils.LoginSecurityManager.getRemainingLockSeconds(identifier);
            request.setAttribute("errorMessage", "Tài khoản đang bị tạm khóa đăng nhập do nhập sai quá nhiều lần. Vui lòng thử lại sau " + waitSec + " giây.");
            request.setAttribute("email", identifier);
            if (returnUrl != null) {
                request.setAttribute("returnUrl", returnUrl);
            }
            request.getRequestDispatcher(com.javaweb.utils.ViewResolver.resolve(request, "client", "login"))
                    .forward(request, response);
            return;
        }

        NguoiDung user = userService.login(identifier.trim(), password);
        if (user != null) {
            com.javaweb.utils.LoginSecurityManager.recordLoginSuccess(identifier);
            // Đảm bảo vai trò Khách hàng (Customer) đối với tài khoản người dùng mua hàng
            if (user.getVaiTro() == null || user.getVaiTro().trim().isEmpty()) {
                user.setVaiTro("Customer");
            }

            // Kiểm tra điều kiện đủ 18 tuổi đối với Khách hàng (Customer)
            if ("Customer".equalsIgnoreCase(user.getVaiTro()) && user.getNgaySinh() != null && !user.isDu18Tuoi()) {
                try {
                    logDAO.insertLog(user.getMaNguoiDung(),
                            "Từ chối truy cập: Khách hàng chưa đủ 18 tuổi (" + user.getTuoi() + " tuổi)", "BAO_MAT");
                } catch (Exception ignored) {
                }

                request.setAttribute("errorMessage",
                        "Bạn chưa đủ tuổi! Bạn phải từ đủ 18 tuổi trở lên mới được phép truy cập hệ thống (Tuổi tính toán: "
                                + user.getTuoi() + " tuổi).");
                request.setAttribute("email", identifier);
                if (returnUrl != null)
                    request.setAttribute("returnUrl", returnUrl);
                request.getRequestDispatcher(com.javaweb.utils.ViewResolver.resolve(request, "client", "login"))
                        .forward(request, response);
                return;
            }

            // Session Fixation Protection: Bảo toàn giỏ hàng & phiên bản giao diện trước
            // khi invalidate
            HttpSession oldSession = request.getSession(false);
            Object oldCart = (oldSession != null) ? oldSession.getAttribute("cart") : null;
            Object oldTotal = (oldSession != null) ? oldSession.getAttribute("totalCartPrice") : null;
            Object oldTotalFormatted = (oldSession != null) ? oldSession.getAttribute("totalCartPriceFormatted") : null;
            Object oldWishlistCount = (oldSession != null) ? oldSession.getAttribute("wishlistCount") : null;
            Object oldSiteVersion = (oldSession != null) ? oldSession.getAttribute("SITE_VERSION") : null;

            if (oldSession != null) {
                oldSession.invalidate();
            }
            HttpSession session = request.getSession(true);
            session.setAttribute("user", user);
            session.setMaxInactiveInterval(30 * 60); // 30 phút

            // Khôi phục phiên bản giao diện người dùng đang chọn
            if (oldSiteVersion != null) {
                session.setAttribute("SITE_VERSION", oldSiteVersion);
            }

            // Khôi phục giỏ hàng vào session mới đã xác thực
            if (oldCart != null) {
                session.setAttribute("cart", oldCart);
            }
            if (oldTotal != null) {
                session.setAttribute("totalCartPrice", oldTotal);
            }
            if (oldTotalFormatted != null) {
                session.setAttribute("totalCartPriceFormatted", oldTotalFormatted);
            }
            if (oldWishlistCount != null) {
                session.setAttribute("wishlistCount", oldWishlistCount);
            }
            com.javaweb.utils.CSRFUtils.generateToken(session);

            // Ghi nhận thành công chuyển sang Customer và giữ sẵn giỏ hàng
            if (oldCart != null && !((java.util.List<?>) oldCart).isEmpty()) {
                session.setAttribute("successMessage",
                        "Đăng nhập thành công! Sản phẩm đã được lưu sẵn trong giỏ hàng để bạn tiến hành thanh toán.");
            }

            // Ghi nhật ký đăng nhập thành công
            try {
                logDAO.insertLog(user.getMaNguoiDung(), "Đăng nhập thành công - " + user.getVaiTro(), "DANG_NHAP");
            } catch (Exception ignored) {
            }

            // Cookie ghi nhớ đăng nhập
            if ("on".equals(remember) || "true".equalsIgnoreCase(remember)) {
                Cookie emailCookie = new Cookie("rememberEmail", email.trim());
                emailCookie.setMaxAge(7 * 24 * 60 * 60); // 7 ngày
                emailCookie.setPath("/");
                emailCookie.setHttpOnly(true);
                response.addCookie(emailCookie);
            } else {
                Cookie emailCookie = new Cookie("rememberEmail", "");
                emailCookie.setMaxAge(0);
                emailCookie.setPath("/");
                response.addCookie(emailCookie);
            }

            LOGGER.log(Level.INFO, "User logged in: {0}", email);

            // Redirect an toàn theo vai trò: Admin luôn luôn đưa vào giao diện Quản trị
            // viên admin
            if (user.isAdmin()) {
                String adminDashboard = request.getContextPath() + "/admin/dashboard";
                if (returnUrl != null && returnUrl.contains("/admin/")) {
                    response.sendRedirect(com.javaweb.utils.RedirectUtil.sanitize(returnUrl, request.getContextPath(),
                            adminDashboard));
                } else {
                    response.sendRedirect(adminDashboard);
                }
                return;
            }

            String defaultTarget;
            if (user.isTechnician()) {
                defaultTarget = request.getContextPath() + "/technician";
            } else if (oldCart != null && !((java.util.List<?>) oldCart).isEmpty()) {
                defaultTarget = request.getContextPath() + "/cart";
            } else {
                defaultTarget = request.getContextPath() + "/home";
            }

            // Chặn chuyển hướng khách hàng vào khu vực /admin/* sau đăng nhập
            if (!user.isAdmin() && !user.isStaff() && !user.isWarehouse() && !user.isTechnician()
                    && returnUrl != null && returnUrl.contains("/admin/")) {
                returnUrl = null;
            }

            String safeRedirect = com.javaweb.utils.RedirectUtil.sanitize(returnUrl, request.getContextPath(),
                    defaultTarget);
            response.sendRedirect(safeRedirect);
        } else {
            // Ghi nhận số lần đăng nhập thất bại và kiểm tra khóa tài khoản
            com.javaweb.utils.LoginSecurityManager.recordLoginFailure(identifier);

            // Ghi nhật ký đăng nhập thất bại
            try {
                logDAO.insertLog(null, "Đăng nhập thất bại - Email: " + email.trim(), "DANG_NHAP");
            } catch (Exception ignored) {
            }

            if (com.javaweb.utils.LoginSecurityManager.isAccountLocked(identifier)) {
                request.setAttribute("errorMessage", "Bạn đã nhập sai mật khẩu 5 lần liên tiếp. Tài khoản tạm thời bị khóa 5 phút để bảo đảm an toàn.");
            } else {
                request.setAttribute("errorMessage", "Tài khoản không tồn tại hoặc sai mật khẩu");
            }
            request.setAttribute("email", email);
            if (returnUrl != null)
                request.setAttribute("returnUrl", returnUrl);
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "login")).forward(request, response);
        }
    }
}
