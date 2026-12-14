package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.utils.ValidationUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * FR-05: Đổi mật khẩu - sử dụng SHA-256 + Salt (không BCrypt)
 */
@WebServlet(name = "ChangePasswordServlet", urlPatterns = {"/change-password"})
public class ChangePasswordServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(ChangePasswordServlet.class.getName());
    private UserDAO userDAO = new UserDAO();
    private final com.javaweb.dao.LogHeThongDAO logDAO = new com.javaweb.dao.LogHeThongDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "change_password")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Validate CSRF Token
        String sessionCsrf = (String) session.getAttribute("csrfToken");
        String requestCsrf = request.getParameter("csrfToken");
        if (sessionCsrf != null && (requestCsrf == null || !sessionCsrf.equals(requestCsrf))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
            return;
        }

        NguoiDung sessionUser = (NguoiDung) session.getAttribute("user");
        NguoiDung currentUser = userDAO.findById(sessionUser.getMaNguoiDung());

        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmNewPassword = request.getParameter("confirmNewPassword");

        if (currentPassword == null || newPassword == null || confirmNewPassword == null ||
            currentPassword.isEmpty() || newPassword.isEmpty() || confirmNewPassword.isEmpty()) {
            request.setAttribute("errorMessage", "Vui lòng nhập đầy đủ các trường.");
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "change_password")).forward(request, response);
            return;
        }

        if (!ValidationUtils.isValidPassword(newPassword)) {
            request.setAttribute("errorMessage", "Mật khẩu mới phải có ít nhất 8 ký tự, bao gồm cả chữ cái và chữ số.");
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "change_password")).forward(request, response);
            return;
        }

        if (!ValidationUtils.isPasswordMatching(newPassword, confirmNewPassword)) {
            request.setAttribute("errorMessage", "Mật khẩu mới và xác nhận không khớp.");
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "change_password")).forward(request, response);
            return;
        }

        // Verify current password via database credentials check
        boolean match = userDAO.verifyPassword(currentUser.getMaNguoiDung(), currentPassword);

        if (!match) {
            try {
                logDAO.insertLog(currentUser.getMaNguoiDung(), "Đổi mật khẩu thất bại (sai mật khẩu cũ)", "NGUOI_DUNG");
            } catch (Exception ignored) {}
            request.setAttribute("errorMessage", "Mật khẩu hiện tại không đúng.");
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "change_password")).forward(request, response);
            return;
        }

        boolean success = userDAO.updatePassword(currentUser.getMaNguoiDung(), newPassword);
        if (success) {
            try {
                logDAO.insertLog(currentUser.getMaNguoiDung(), "Đổi mật khẩu thành công", "NGUOI_DUNG");
            } catch (Exception ignored) {}
            currentUser.setMatKhau(null);
            currentUser.setSalt(null);
            session.setAttribute("user", currentUser);
            request.setAttribute("successMessage", "Đổi mật khẩu thành công!");
            LOGGER.log(Level.INFO, "User {0} changed password successfully.", currentUser.getMaNguoiDung());
        } else {
            request.setAttribute("errorMessage", "Có lỗi xảy ra. Vui lòng thử lại sau.");
        }
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "change_password")).forward(request, response);
    }
}
