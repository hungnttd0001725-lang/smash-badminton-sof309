package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminRewardServlet", urlPatterns = {"/admin/rewards"})
public class AdminRewardServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = session != null ? (NguoiDung) session.getAttribute("user") : null;
        if (currentUser == null || !"Admin".equalsIgnoreCase(currentUser.getVaiTro())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // List all users to manage their points
        List<NguoiDung> users = userDAO.getAllUsers();
        request.setAttribute("users", users);
        request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_reward")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Auth check
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = session != null ? (NguoiDung) session.getAttribute("user") : null;
        if (currentUser == null || !"Admin".equalsIgnoreCase(currentUser.getVaiTro())) {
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

        String action = request.getParameter("action");
        if ("sync".equals(action)) {
            try {
                String userIdStr = request.getParameter("userId");
                if (userIdStr != null && !userIdStr.trim().isEmpty()) {
                    int userId = Integer.parseInt(userIdStr.trim());
                    com.javaweb.service.LoyaltyService.getInstance().syncCustomerLoyalty(userId);
                } else {
                    List<NguoiDung> allUsers = userDAO.getAllUsers();
                    for (NguoiDung u : allUsers) {
                        com.javaweb.service.LoyaltyService.getInstance().syncCustomerLoyalty(u.getMaNguoiDung());
                    }
                }
                response.sendRedirect(request.getContextPath() + "/admin/rewards?message=synced");
                return;
            } catch (Exception e) {
                response.sendRedirect(request.getContextPath() + "/admin/rewards?error=sync_failed");
                return;
            }
        } else if ("update".equals(action)) {
            try {
                int userId = Integer.parseInt(request.getParameter("userId"));
                int points = Integer.parseInt(request.getParameter("points"));
                points = Math.max(0, points);
                
                boolean success = userDAO.updateUserPoints(userId, points);
                if (success) {
                    try {
                        new com.javaweb.dao.LogHeThongDAO().insertLog(currentUser.getMaNguoiDung(), "Cập nhật điểm thưởng thành viên #" + userId + " thành: " + points + " điểm", "DIEM_THUONG");
                    } catch (Exception ignored) {}
                    response.sendRedirect(request.getContextPath() + "/admin/rewards?message=success");
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/rewards?error=failed");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/admin/rewards?error=invalid_number");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/rewards");
        }
    }
}
