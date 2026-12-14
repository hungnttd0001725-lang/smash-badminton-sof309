package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.UserDAO;
import com.javaweb.service.PasswordResetService;
import com.javaweb.utils.ValidationUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ResetPasswordServlet", urlPatterns = {"/reset-password"})
public class ResetPasswordServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String token = request.getParameter("token");
        if (token == null || token.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Token không hợp lệ hoặc đã bị thiếu.");
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "forgot_password")).forward(request, response);
            return;
        }

        String email = PasswordResetService.validateToken(token);
        if (email == null) {
            request.setAttribute("errorMessage", "Liên kết đặt lại mật khẩu đã hết hạn hoặc không tồn tại.");
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "forgot_password")).forward(request, response);
            return;
        }

        request.setAttribute("token", token);
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "reset_password")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String token = request.getParameter("token");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (token == null || token.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/forgot-password");
            return;
        }

        if (!ValidationUtils.isValidPassword(newPassword)) {
            request.setAttribute("errorMessage", "Mật khẩu mới phải có ít nhất 8 ký tự, bao gồm cả chữ cái và chữ số.");
            request.setAttribute("token", token);
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "reset_password")).forward(request, response);
            return;
        }

        if (!ValidationUtils.isPasswordMatching(newPassword, confirmPassword)) {
            request.setAttribute("errorMessage", "Mật khẩu xác nhận không khớp.");
            request.setAttribute("token", token);
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "reset_password")).forward(request, response);
            return;
        }

        // Tiêu thụ token nguyên tử chống race condition
        Integer userId = PasswordResetService.consumeTokenAndGetUserId(token);
        if (userId == null) {
            request.setAttribute("errorMessage", "Liên kết đặt lại mật khẩu đã hết hạn hoặc đã được sử dụng.");
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "forgot_password")).forward(request, response);
            return;
        }

        boolean updated = userDAO.updatePassword(userId, newPassword);
        if (updated) {
            // Chuyển hướng về login với thông báo thành công
            response.sendRedirect(request.getContextPath() + "/login?message=reset_success");
            return;
        } else {
            request.setAttribute("errorMessage", "Đã xảy ra lỗi khi cập nhật mật khẩu. Vui lòng thử lại sau.");
        }

        request.setAttribute("token", token);
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "reset_password")).forward(request, response);
    }
}
