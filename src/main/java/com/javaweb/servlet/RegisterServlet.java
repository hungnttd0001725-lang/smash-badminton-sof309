package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.service.ProvinceService;
import com.javaweb.service.UserService;
import com.javaweb.utils.ValidationUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * FR-01: Đăng ký tài khoản — Hỗ trợ đầy đủ thông tin khách hàng, CCCD, Địa chỉ phân cấp và SĐT duy nhất.
 */
@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {
    private final UserService userService = new UserService();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "register")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // Phòng thủ kiểm tra CSRF token
        HttpSession sessionCheck = request.getSession(false);
        String sessionCsrf = sessionCheck != null ? (String) sessionCheck.getAttribute(com.javaweb.utils.CSRFUtils.CSRF_TOKEN_SESSION_ATTR) : null;
        String reqCsrf = request.getParameter(com.javaweb.utils.CSRFUtils.CSRF_TOKEN_REQ_PARAM);
        if (!com.javaweb.utils.CSRFUtils.validateToken(sessionCsrf, reqCsrf)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Yêu cầu không hợp lệ hoặc phiên làm việc đã hết hạn (CSRF).");
            return;
        }

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String phone = request.getParameter("phone");
        String cccd = request.getParameter("cccd");
        String mst = request.getParameter("MST");
        if (mst == null || mst.trim().isEmpty()) {
            mst = request.getParameter("maSoThue");
        }
        // Tự động gắn liên kết Mã số thuế theo số CCCD (Luật Quản lý thuế số 38/2019/QH14 & Đề án 06)
        if ((mst == null || mst.trim().isEmpty()) && (cccd != null && !cccd.trim().isEmpty())) {
            mst = cccd.trim();
        }

        // Địa chỉ phân cấp
        String street = request.getParameter("street");
        String ward = request.getParameter("ward");
        String district = request.getParameter("district");
        String province = request.getParameter("province");

        // Server-side validation (NFR-08) qua centralized ValidationUtils
        if (!ValidationUtils.isValidFullName(fullName)) {
            setErrorAndForward(request, response, "Vui lòng nhập họ và tên của bạn");
            return;
        }
        if (!ValidationUtils.isValidEmail(email)) {
            setErrorAndForward(request, response, "Địa chỉ Email không hợp lệ (Ví dụ: name@example.com)");
            return;
        }
        if (!ValidationUtils.isValidPassword(password)) {
            setErrorAndForward(request, response, "Mật khẩu bảo mật phải có tối thiểu 8 ký tự, bao gồm cả chữ cái và chữ số");
            return;
        }
        if (!ValidationUtils.isPasswordMatching(password, confirmPassword)) {
            setErrorAndForward(request, response, "Mật khẩu xác nhận không khớp");
            return;
        }
        if (!ValidationUtils.isValidPhone(phone)) {
            setErrorAndForward(request, response, "Số điện thoại không hợp lệ (Bắt đầu bằng 0 và có 10-11 chữ số)");
            return;
        }

        // Validate CCCD nếu nhập
        if (!ValidationUtils.isValidCccd(cccd)) {
            setErrorAndForward(request, response, "Số CCCD/CMND phải gồm 9 đến 12 chữ số hợp lệ");
            return;
        }

        // Validate MST nếu nhập
        if (!ValidationUtils.isValidTaxCode(mst)) {
            setErrorAndForward(request, response, "Mã số thuế cá nhân (theo CCCD 12 số) hoặc doanh nghiệp (10 hoặc 13-14 ký tự) không hợp lệ");
            return;
        }

        // Kiểm tra Email tồn tại
        if (userService.isEmailExist(email.trim())) {
            setErrorAndForward(request, response, "Email này đã được sử dụng bởi một tài khoản khác");
            return;
        }

        // Kiểm tra Số điện thoại duy nhất (Quy định: Mỗi khách hàng 1 SĐT, riêng Admin được có thêm 1 tài khoản khách hàng)
        if (!userDAO.checkPhoneAvailable(phone.trim(), 0, "Customer")) {
            setErrorAndForward(request, response, "Số điện thoại này đã được đăng ký bởi tài khoản khác. Vui lòng sử dụng số điện thoại của bạn.");
            return;
        }

        // Server-side validation địa chỉ bắt buộc theo danh mục hành chính chính thức (01/07/2025)
        ProvinceService provinceService = ProvinceService.getInstance();
        if (province == null || province.trim().isEmpty()) {
            setErrorAndForward(request, response, "Vui lòng chọn Tỉnh/Thành phố.");
            return;
        }
        if (!provinceService.isValidProvince(province.trim())) {
            setErrorAndForward(request, response, "Tỉnh/Thành phố không thuộc danh mục 34 đơn vị hành chính cấp tỉnh chính thức của Nhà nước.");
            return;
        }
        if (ward == null || ward.trim().isEmpty()) {
            setErrorAndForward(request, response, "Vui lòng chọn Phường/Xã/Đặc khu.");
            return;
        }
        if (!provinceService.isValidWard(province.trim(), ward.trim())) {
            setErrorAndForward(request, response, "Phường/Xã/Đặc khu không thuộc Tỉnh/Thành phố đã chọn theo danh mục hành chính chính thức.");
            return;
        }
        if (street == null || street.trim().isEmpty()) {
            setErrorAndForward(request, response, "Vui lòng nhập số nhà, tên đường chi tiết.");
            return;
        }

        // Trích xuất ngày tháng năm sinh & Xác thực đủ 18 tuổi (Năm hiện tại - Năm sinh >= 18)
        String dobStr = request.getParameter("dob");
        String birthDayStr = request.getParameter("birthDay");
        String birthMonthStr = request.getParameter("birthMonth");
        String birthYearStr = request.getParameter("birthYear");
        java.sql.Date ngaySinh = null;
        int birthYear = 0;

        try {
            if (dobStr != null && !dobStr.trim().isEmpty()) {
                ngaySinh = java.sql.Date.valueOf(dobStr.trim());
                java.util.Calendar c = java.util.Calendar.getInstance();
                c.setTime(ngaySinh);
                birthYear = c.get(java.util.Calendar.YEAR);
            } else if (birthYearStr != null && !birthYearStr.trim().isEmpty()) {
                birthYear = Integer.parseInt(birthYearStr.trim());
                int day = (birthDayStr != null && !birthDayStr.trim().isEmpty()) ? Integer.parseInt(birthDayStr.trim()) : 1;
                int month = (birthMonthStr != null && !birthMonthStr.trim().isEmpty()) ? Integer.parseInt(birthMonthStr.trim()) : 1;
                java.time.LocalDate ld = java.time.LocalDate.of(birthYear, month, day);
                ngaySinh = java.sql.Date.valueOf(ld);
            }
        } catch (Exception e) {
            setErrorAndForward(request, response, "Ngày tháng năm sinh không hợp lệ! Vui lòng kiểm tra lại.");
            return;
        }

        if (ngaySinh == null || birthYear <= 1900) {
            setErrorAndForward(request, response, "Vui lòng nhập đầy đủ ngày, tháng, năm sinh của bạn.");
            return;
        }

        // Tự động tính số tuổi = Năm hiện tại - Năm sinh
        int currentYear = java.util.Calendar.getInstance().get(java.util.Calendar.YEAR);
        int age = currentYear - birthYear;
        if (age < 18) {
            setErrorAndForward(request, response, "Bạn chưa đủ tuổi! Bạn phải từ đủ 18 tuổi trở lên mới được phép truy cập và đăng ký tài khoản (Tuổi hiện tại: " + age + " tuổi).");
            return;
        }

        // Xây dựng địa chỉ chuẩn hóa 2 cấp (hoặc bảo toàn nếu có quận/huyện từ client cũ)
        String standardizedAddress = provinceService.formatAddressWithHistoricalSupport(street, ward, district, province);

        // Khởi tạo người dùng
        NguoiDung user = new NguoiDung();
        user.setHoTen(fullName.trim());
        user.setEmail(email.trim());
        user.setMatKhau(password);
        user.setSoDienThoai(phone.trim());
        user.setDiaChi(standardizedAddress);
        user.setCccd(cccd != null && !cccd.trim().isEmpty() ? cccd.trim() : null);
        user.setMaSoThue(mst != null && !mst.trim().isEmpty() ? mst.trim().toUpperCase() : null);
        user.setVaiTro("Customer");
        user.setTrangThai("Active");
        user.setDiemThuong(0);
        user.setNgaySinh(ngaySinh);

        boolean success = userDAO.register(user);
        if (success) {
            // Auto-login sau khi đăng ký thành công với Session Fixation Protection
            NguoiDung loggedIn = userDAO.login(email.trim(), password);
            if (loggedIn != null) {
                HttpSession oldSession = request.getSession(false);
                Object oldCart = (oldSession != null) ? oldSession.getAttribute("cart") : null;
                Object oldTotal = (oldSession != null) ? oldSession.getAttribute("totalCartPrice") : null;
                Object oldTotalFormatted = (oldSession != null) ? oldSession.getAttribute("totalCartPriceFormatted") : null;
                Object oldWishlistCount = (oldSession != null) ? oldSession.getAttribute("wishlistCount") : null;

                if (oldSession != null) {
                    oldSession.invalidate();
                }
                HttpSession session = request.getSession(true);
                session.setAttribute("user", loggedIn);
                session.setMaxInactiveInterval(30 * 60);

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
                session.setAttribute("csrfToken", java.util.UUID.randomUUID().toString());
                if (oldCart != null && !((java.util.List<?>) oldCart).isEmpty()) {
                    session.setAttribute("successMessage", "Đăng ký tài khoản Khách hàng thành công! Sản phẩm đã được lưu sẵn trong giỏ hàng để bạn tiến hành thanh toán.");
                    response.sendRedirect(request.getContextPath() + "/cart");
                } else {
                    response.sendRedirect(request.getContextPath() + "/home?register=success");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/login?message=success");
            }
        } else {
            // Chống race condition: kiểm tra duplicate email hoặc phone
            if (userService.isEmailExist(email.trim())) {
                setErrorAndForward(request, response, "Email này đã được sử dụng bởi một tài khoản khác.");
                return;
            }
            if (!userDAO.checkPhoneAvailable(phone.trim(), 0, "Customer")) {
                setErrorAndForward(request, response, "Số điện thoại này đã được đăng ký bởi tài khoản khác. Vui lòng sử dụng số điện thoại của bạn.");
                return;
            }
            setErrorAndForward(request, response, "Đăng ký không thành công do lỗi hệ thống. Vui lòng thử lại sau.");
        }
    }

    private void setErrorAndForward(HttpServletRequest request, HttpServletResponse response, String message)
            throws ServletException, IOException {
        request.setAttribute("errorMessage", message);
        request.setAttribute("fullName", request.getParameter("fullName"));
        request.setAttribute("email", request.getParameter("email"));
        request.setAttribute("phone", request.getParameter("phone"));
        request.setAttribute("cccd", request.getParameter("cccd"));
        String forwardMst = request.getParameter("MST") != null ? request.getParameter("MST") : request.getParameter("maSoThue");
        String forwardCccd = request.getParameter("cccd");
        if ((forwardMst == null || forwardMst.trim().isEmpty()) && (forwardCccd != null && !forwardCccd.trim().isEmpty())) {
            forwardMst = forwardCccd.trim();
        }
        request.setAttribute("MST", forwardMst);
        request.setAttribute("street", request.getParameter("street"));
        request.setAttribute("ward", request.getParameter("ward"));
        request.setAttribute("district", request.getParameter("district"));
        request.setAttribute("province", request.getParameter("province"));
        request.setAttribute("dob", request.getParameter("dob"));
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "register")).forward(request, response);
    }
}
