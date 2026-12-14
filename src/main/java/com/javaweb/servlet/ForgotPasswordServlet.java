package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.service.PasswordResetService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * FR-06: Quên mật khẩu (Mô phỏng gửi email)
 */
@WebServlet(name = "ForgotPasswordServlet", urlPatterns = {"/forgot-password"})
public class ForgotPasswordServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "forgot_password")).forward(request, response);
    }

    private static final java.util.logging.Logger LOGGER = java.util.logging.Logger.getLogger(ForgotPasswordServlet.class.getName());

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");

        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Vui lòng nhập địa chỉ email của bạn.");
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "forgot_password")).forward(request, response);
            return;
        }

        NguoiDung user = userDAO.findByEmail(email.trim());
        if (user != null) {
            String token = PasswordResetService.generateToken(email.trim());
            // Log audit an toan: hanh dong, user identifier, khong log token hay URL chua credential
            LOGGER.log(java.util.logging.Level.INFO, "[AUDIT] Yeu cau dat lai mat khau cho email={0}", email.trim());

            // Ho tro kiem thu cuc bo (khi chua cau hinh external SMTP server)
            String resetUrl = request.getContextPath() + "/reset-password?token=" + token;
            request.setAttribute("devResetUrl", resetUrl);

            try {
                com.javaweb.dao.ThongBaoDAO thongBaoDAO = new com.javaweb.dao.ThongBaoDAO();
                com.javaweb.model.ThongBao tb = new com.javaweb.model.ThongBao();
                tb.setMaNguoiDung(user.getMaNguoiDung());
                tb.setTieuDe("Yêu cầu đặt lại mật khẩu tài khoản");
                tb.setNoiDung("Hệ thống đã nhận yêu cầu đặt lại mật khẩu cho tài khoản của bạn. Vui lòng sử dụng liên kết để tạo mật khẩu mới.");
                tb.setLoaiThongBao("SECURITY");
                tb.setLienKet(resetUrl);
                thongBaoDAO.insertNotification(tb);
            } catch (Exception e) {
                LOGGER.log(java.util.logging.Level.WARNING, "Không thể tạo thông báo reset mật khẩu: {0}", e.getMessage());
            }
        }
        
        // Thông báo an toàn chống Account Enumeration & Account Takeover
        request.setAttribute("successMessage", "Nếu địa chỉ email tồn tại trong hệ thống, hướng dẫn đặt lại mật khẩu đã được gửi đến hòm thư của bạn. Vui lòng kiểm tra hộp thư đến hoặc mục thư rác (Spam).");
        request.setAttribute("email", email);
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "forgot_password")).forward(request, response);
    }
}