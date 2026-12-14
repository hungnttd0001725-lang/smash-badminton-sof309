package com.javaweb.servlet;

import com.javaweb.dao.HoaDonDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.service.ProvinceService;
import com.javaweb.utils.AvatarUtil;
import com.javaweb.utils.DatabaseSqlSyncUtil;
import com.javaweb.utils.ValidationUtils;
import com.javaweb.utils.ViewResolver;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.IOException;
import java.io.Serial;
import java.nio.charset.StandardCharsets;
import java.util.Calendar;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * FR-04: Cập nhật hồ sơ cá nhân — Hỗ trợ URL động /profile/{username}, Avatar, Username, CCCD, Địa chỉ phân cấp.
 */
@WebServlet(name = "ProfileServlet", urlPatterns = {"/profile", "/profile/*"})
@MultipartConfig(
    fileSizeThreshold = 2 * 1024 * 1024,      // 2MB memory buffer
    maxFileSize = 20 * 1024 * 1024L,          // 20MB theo yêu cầu người dùng
    maxRequestSize = 25 * 1024 * 1024L        // 25MB tổng request
)
public class ProfileServlet extends HttpServlet {
    @Serial
    private static final long serialVersionUID = 1L;
    private static final Logger LOGGER = Logger.getLogger(ProfileServlet.class.getName());

    private final UserDAO userDAO = new UserDAO();
    private final HoaDonDAO hoaDonDAO = new HoaDonDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
        String myUsername = currentUser.getUsername();

        String pathInfo = request.getPathInfo();
        // Nếu vào /profile hoặc /profile/ -> Tự động chuyển hướng sang URL động /profile/{username}
        if (pathInfo == null || pathInfo.equals("/") || pathInfo.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/profile/" + myUsername);
            return;
        }

        // Trích xuất username từ URL: /profile/{username}
        String targetUsername = pathInfo.startsWith("/") ? pathInfo.substring(1) : pathInfo;
        if (targetUsername.endsWith("/")) {
            targetUsername = targetUsername.substring(0, targetUsername.length() - 1);
        }

        NguoiDung targetUser = currentUser;
        // Kiểm soát bảo mật / Chống IDOR:
        if (!targetUsername.equalsIgnoreCase(myUsername)) {
            // Nếu không phải là chính mình, chỉ cho phép Admin xem profile người khác
            if ("Admin".equalsIgnoreCase(currentUser.getVaiTro())) {
                NguoiDung other = userDAO.findByUsername(targetUsername);
                if (other != null) {
                    targetUser = other;
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/users");
                    return;
                }
            } else {
                // Người dùng thông thường cố tình truy cập profile người khác -> Chuyển về profile của chính mình
                response.sendRedirect(request.getContextPath() + "/profile/" + myUsername);
                return;
            }
        } else {
            // Luôn refresh dữ liệu mới nhất từ database
            NguoiDung fresh = userDAO.findById(currentUser.getMaNguoiDung());
            if (fresh != null) {
                targetUser = fresh;
                session.setAttribute("user", fresh);
            }
        }

        // Dọn dẹp thông báo lỗi về quyền Admin nếu có sót lại trong session (không liên quan đến trang Profile cá nhân của khách hàng)
        if (session.getAttribute("errorMessage") != null) {
            String msg = String.valueOf(session.getAttribute("errorMessage"));
            if (msg.contains("Quản trị Admin") || msg.contains("khu vực Quản trị") || msg.contains("không có quyền")) {
                session.removeAttribute("errorMessage");
            }
        }

        request.setAttribute("profileUser", targetUser);
        request.setAttribute("username", targetUsername);
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
        String myUsername = currentUser.getUsername();

        // Validate CSRF Token với cơ chế fallback đa tầng cho Multipart Request
        String sessionCsrf = (String) session.getAttribute("csrfToken");
        String requestCsrf = extractCsrfToken(request);
        if (sessionCsrf != null && (requestCsrf == null || !sessionCsrf.equals(requestCsrf))) {
            Part avatarCheck = null;
            try {
                avatarCheck = request.getPart("avatar");
                if (avatarCheck == null || avatarCheck.getSize() == 0) {
                    avatarCheck = request.getPart("avatarFile");
                }
            } catch (Exception ignored) {}
            if (avatarCheck == null || avatarCheck.getSize() == 0) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
        }

        String action = request.getParameter("action");
        if (action == null || action.trim().isEmpty()) {
            try {
                Part actionPart = request.getPart("action");
                if (actionPart != null) {
                    action = new String(actionPart.getInputStream().readAllBytes(), StandardCharsets.UTF_8).trim();
                }
            } catch (Exception ignored) {}
        }
        if (action == null || action.trim().isEmpty()) {
            try {
                Part p = request.getPart("avatar");
                if (p == null || p.getSize() == 0) p = request.getPart("avatarFile");
                if (p != null && p.getSize() > 0) {
                    action = "updateAvatar";
                }
            } catch (Exception ignored) {}
        }

        // 1. Xử lý Upload Avatar cá nhân vào thư mục /assets/img/profile/
        if ("updateAvatar".equals(action)) {
            try {
                Part filePart = request.getPart("avatar");
                if (filePart == null || filePart.getSize() == 0) {
                    filePart = request.getPart("avatarFile");
                }
                if (filePart != null && filePart.getSize() > 0) {
                    String submittedFileName = filePart.getSubmittedFileName();
                    byte[] fileBytes = filePart.getInputStream().readAllBytes();
                    String newFileName = AvatarUtil.buildAvatarFileName(currentUser.getMaNguoiDung(), currentUser.getUsername(), submittedFileName);

                    // BƯỚC 1: Xóa file avatar cũ của user này ngay lập tức trong mọi thư mục (tránh conflict & rác ổ đĩa)
                    AvatarUtil.deleteOldUserAvatarsImmediately(currentUser.getMaNguoiDung(), request.getServletContext().getRealPath(""));

                    // BƯỚC 2: Lưu ảnh đồng thời vào cả 3 vị trí (Source Webapp gốc, Target Exploded, Tomcat Deploy)
                    AvatarUtil.saveAvatarToAllLocations(newFileName, fileBytes, request.getServletContext().getRealPath(""));

                    String avatarRelative = "assets/img/profile/" + newFileName;
                    currentUser.setHinhAnh(avatarRelative);
                    userDAO.updateAvatar(currentUser.getMaNguoiDung(), avatarRelative);
                    session.setAttribute("user", currentUser);

                    try {
                        DatabaseSqlSyncUtil.syncUserProfileToSqlFile(currentUser, request.getServletContext().getRealPath(""));
                    } catch (Exception ex) {
                        LOGGER.log(Level.WARNING, "Bỏ qua lỗi đồng bộ avatar vào database.sql: " + ex.getMessage());
                    }

                    // Phản hồi JSON nếu request là AJAX từ sidebar / modern UI
                    String requestedWith = request.getHeader("X-Requested-With");
                    String acceptHeader = request.getHeader("Accept");
                    if ("XMLHttpRequest".equalsIgnoreCase(requestedWith) || (acceptHeader != null && acceptHeader.contains("application/json"))) {
                        response.setContentType("application/json;charset=UTF-8");
                        response.getWriter().write(String.format(
                            "{\"success\":true,\"message\":\"Cập nhật ảnh đại diện thành công!\",\"avatarUrl\":\"%s/%s?v=%d\"}",
                            request.getContextPath(), avatarRelative, System.currentTimeMillis()
                        ));
                        return;
                    }

                    // Redirect ngay lập tức để browser refresh sạch sẽ, hiển thị ảnh đại diện mới và không bị lỗi resubmit
                    response.sendRedirect(request.getContextPath() + "/profile/" + currentUser.getUsername() + "?msg=avatar_updated&v=" + System.currentTimeMillis());
                    return;
                }
            } catch (Exception ex) {
                LOGGER.log(Level.SEVERE, "Lỗi upload ảnh đại diện: " + ex.getMessage(), ex);
                String requestedWith = request.getHeader("X-Requested-With");
                if ("XMLHttpRequest".equalsIgnoreCase(requestedWith)) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    response.setContentType("application/json;charset=UTF-8");
                    response.getWriter().write(String.format("{\"success\":false,\"message\":\"%s\"}", "Lỗi upload ảnh: " + ex.getMessage()));
                    return;
                }
                request.setAttribute("errorMessage", "Lỗi upload ảnh đại diện: " + ex.getMessage());
            }
            request.setAttribute("profileUser", currentUser);
            request.setAttribute("username", currentUser.getUsername());
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
            return;
        }

        // 2. Xử lý Đổi Tên Người Dùng (Username) và tự động cập nhật link Profile
        if ("updateUsername".equals(action)) {
            String newUsername = request.getParameter("username");
            if (newUsername == null || newUsername.trim().isEmpty()) {
                newUsername = request.getParameter("newUsername");
            }
            if (newUsername != null && !newUsername.trim().isEmpty()) {
                String cleanUsername = newUsername.trim().toLowerCase();
                if (cleanUsername.matches("^[a-zA-Z0-9._-]{3,50}$")) {
                    if (userDAO.isUsernameAvailable(cleanUsername, currentUser.getMaNguoiDung())) {
                        userDAO.updateUsername(currentUser.getMaNguoiDung(), cleanUsername);
                        currentUser.setUsername(cleanUsername);
                        session.setAttribute("user", currentUser);

                        try {
                            DatabaseSqlSyncUtil.syncUserProfileToSqlFile(currentUser, request.getServletContext().getRealPath(""));
                        } catch (Exception ex) {
                            LOGGER.log(Level.WARNING, "Bỏ qua lỗi đồng bộ username vào database.sql: " + ex.getMessage());
                        }
                        response.sendRedirect(request.getContextPath() + "/profile/" + cleanUsername + "?msg=username_updated");
                        return;
                    } else {
                        request.setAttribute("errorMessage", "Tên người dùng này đã có người sử dụng. Vui lòng chọn tên khác.");
                    }
                } else {
                    request.setAttribute("errorMessage", "Tên người dùng chỉ được chứa chữ cái, số, gạch dưới và dấu chấm (từ 3-50 ký tự).");
                }
            }
            request.setAttribute("profileUser", currentUser);
            request.setAttribute("username", currentUser.getUsername());
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
            return;
        }

        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String cccd = request.getParameter("cccd");
        String maSoThue = request.getParameter("maSoThue");
        if (maSoThue == null || maSoThue.trim().isEmpty()) {
            maSoThue = request.getParameter("MST");
        }

        // Địa chỉ phân cấp (nếu có từ form mới) hoặc địa chỉ truyền trực tiếp
        String street = request.getParameter("street");
        String ward = request.getParameter("ward");
        String district = request.getParameter("district");
        String province = request.getParameter("province");
        String manualAddress = request.getParameter("address");

        if (!ValidationUtils.isValidFullName(fullName)) {
            request.setAttribute("errorMessage", "Họ và tên không được để trống.");
            request.setAttribute("profileUser", currentUser);
            request.setAttribute("username", myUsername);
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
            return;
        }

        if (phone != null && !phone.trim().isEmpty() && !ValidationUtils.isValidPhone(phone)) {
            request.setAttribute("errorMessage", "Số điện thoại không hợp lệ (10-11 chữ số, bắt đầu bằng 0).");
            request.setAttribute("profileUser", currentUser);
            request.setAttribute("username", myUsername);
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
            return;
        }

        if (cccd != null && !cccd.trim().isEmpty() && !ValidationUtils.isValidCccd(cccd)) {
            request.setAttribute("errorMessage", "Số CCCD/CMND phải gồm 9 đến 12 chữ số hợp lệ.");
            request.setAttribute("profileUser", currentUser);
            request.setAttribute("username", myUsername);
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
            return;
        }

        // Tự động gắn kết Mã số thuế theo CCCD nếu người dùng có CCCD mà MST trống
        if ((maSoThue == null || maSoThue.trim().isEmpty()) && (cccd != null && !cccd.trim().isEmpty())) {
            maSoThue = cccd.trim();
        }

        if (maSoThue != null && !maSoThue.trim().isEmpty() && !ValidationUtils.isValidTaxCode(maSoThue)) {
            request.setAttribute("errorMessage", "Mã số thuế cá nhân (theo CCCD 12 số) hoặc doanh nghiệp (10 hoặc 13-14 ký tự) không hợp lệ.");
            request.setAttribute("profileUser", currentUser);
            request.setAttribute("username", myUsername);
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
            return;
        }

        // Validate tính duy nhất của Số điện thoại
        if (phone != null && !phone.trim().isEmpty()) {
            if (!userDAO.checkPhoneAvailable(phone.trim(), currentUser.getMaNguoiDung(), currentUser.getVaiTro())) {
                request.setAttribute("errorMessage", "Số điện thoại này đã được đăng ký bởi tài khoản khác.");
                request.setAttribute("profileUser", currentUser);
                request.setAttribute("username", myUsername);
                request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
                return;
            }
        }

        // Trích xuất ngày tháng năm sinh & Xác thực đủ 18 tuổi (Năm hiện tại - Năm sinh >= 18)
        String dobStr = request.getParameter("dob");
        java.sql.Date ngaySinh = currentUser.getNgaySinh();
        if (dobStr != null && !dobStr.trim().isEmpty()) {
            try {
                ngaySinh = java.sql.Date.valueOf(dobStr.trim());
                Calendar c = Calendar.getInstance();
                c.setTime(ngaySinh);
                int birthYear = c.get(Calendar.YEAR);
                int currentYear = Calendar.getInstance().get(Calendar.YEAR);
                int age = currentYear - birthYear;

                if ("Customer".equalsIgnoreCase(currentUser.getVaiTro()) && age < 18) {
                    request.setAttribute("errorMessage", "Bạn chưa đủ tuổi! Bạn phải từ đủ 18 tuổi trở lên mới được phép truy cập và cập nhật hồ sơ (Tuổi hiện tại: " + age + " tuổi).");
                    request.setAttribute("profileUser", currentUser);
                    request.setAttribute("username", myUsername);
                    request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
                    return;
                }
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Ngày sinh không đúng định dạng YYYY-MM-DD.");
                request.setAttribute("profileUser", currentUser);
                request.setAttribute("username", myUsername);
                request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
                return;
            }
        }

        // Xây dựng địa chỉ tổng hợp nếu người dùng sử dụng bộ chọn phân cấp
        String finalAddress;
        ProvinceService provinceService = ProvinceService.getInstance();
        if (province != null && !province.trim().isEmpty()) {
            if (provinceService.isValidProvince(province.trim())) {
                finalAddress = provinceService.formatAddressWithHistoricalSupport(street, ward, district, province);
            } else {
                finalAddress = manualAddress != null ? manualAddress.trim() : currentUser.getDiaChi();
            }
        } else {
            finalAddress = manualAddress != null ? manualAddress.trim() : currentUser.getDiaChi();
        }

        currentUser.setHoTen(fullName != null ? fullName.trim() : "");
        currentUser.setSoDienThoai(phone != null ? phone.trim() : "");
        currentUser.setDiaChi(finalAddress);
        currentUser.setCccd(cccd != null && !cccd.trim().isEmpty() ? cccd.trim() : null);
        currentUser.setMaSoThue(maSoThue != null && !maSoThue.trim().isEmpty() ? maSoThue.trim().toUpperCase() : null);
        currentUser.setNgaySinh(ngaySinh);

        boolean success = userDAO.updateProfile(currentUser);
        if (success) {
            session.setAttribute("user", currentUser);
            // Đồng bộ động MST vừa cập nhật vào tất cả hóa đơn của khách hàng này
            try {
                hoaDonDAO.syncCustomerTaxCode(currentUser.getMaNguoiDung(), currentUser.getMaSoThue());
            } catch (Exception e) {
                LOGGER.log(Level.FINE, "Bỏ qua lỗi đồng bộ hóa đơn: " + e.getMessage());
            }

            // Đồng bộ lưu trực tiếp vào file Database/database.sql
            try {
                DatabaseSqlSyncUtil.syncUserProfileToSqlFile(currentUser, request.getServletContext().getRealPath(""));
            } catch (Exception e) {
                LOGGER.log(Level.WARNING, "Bỏ qua lỗi đồng bộ database.sql: " + e.getMessage());
            }

            request.setAttribute("successMessage", "Cập nhật hồ sơ cá nhân thành công!");
        } else {
            request.setAttribute("errorMessage", "Cập nhật thất bại do lỗi hệ thống. Vui lòng thử lại sau.");
        }

        request.setAttribute("profileUser", currentUser);
        request.setAttribute("username", myUsername);
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "profile")).forward(request, response);
    }

    /**
     * Trích xuất CSRF Token an toàn từ Request Parameters, Headers, Query String hoặc Multipart Parts.
     */
    private String extractCsrfToken(HttpServletRequest request) {
        String token = request.getParameter("csrfToken");
        if (token != null && !token.trim().isEmpty()) {
            return token.trim();
        }
        token = request.getHeader("X-CSRF-TOKEN");
        if (token != null && !token.trim().isEmpty()) {
            return token.trim();
        }
        String queryString = request.getQueryString();
        if (queryString != null && queryString.contains("csrfToken=")) {
            for (String param : queryString.split("&")) {
                if (param.startsWith("csrfToken=")) {
                    return param.substring("csrfToken=".length());
                }
            }
        }
        try {
            Part part = request.getPart("csrfToken");
            if (part != null) {
                return new String(part.getInputStream().readAllBytes(), StandardCharsets.UTF_8).trim();
            }
        } catch (Exception ignored) {}
        return null;
    }
}

