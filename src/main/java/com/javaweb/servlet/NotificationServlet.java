package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.ThongBaoDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.ThongBao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "NotificationServlet", urlPatterns = {"/notifications", "/notifications/read", "/notifications/read-all"})
public class NotificationServlet extends HttpServlet {
    private final ThongBaoDAO thongBaoDAO = new ThongBaoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=" + request.getContextPath() + "/notifications");
            return;
        }

        String action = request.getParameter("action");
        if ("unread-count".equals(action)) {
            int count = thongBaoDAO.getUnreadCount(user.getMaNguoiDung());
            response.setContentType("text/plain;charset=UTF-8");
            response.getWriter().write(String.valueOf(count));
            return;
        }

        List<ThongBao> notifications = thongBaoDAO.getNotificationsByUserId(user.getMaNguoiDung());
        int unreadCount = thongBaoDAO.getUnreadCount(user.getMaNguoiDung());
        session.setAttribute("unreadNotificationCount", unreadCount);

        request.setAttribute("notifications", notifications);
        request.setAttribute("unreadCount", unreadCount);
        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "notifications")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");
        if (user == null) {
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
        if (action == null) {
            String path = request.getServletPath();
            if ("/notifications/read-all".equals(path)) {
                action = "read-all";
            } else if ("/notifications/read".equals(path)) {
                action = "read";
            }
        }

        if ("read-all".equals(action)) {
            thongBaoDAO.markAllAsRead(user.getMaNguoiDung());
            session.setAttribute("unreadNotificationCount", 0);
        } else if ("read".equals(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                try {
                    int id = Integer.parseInt(idStr);
                    thongBaoDAO.markAsRead(id, user.getMaNguoiDung());
                    session.setAttribute("unreadNotificationCount", thongBaoDAO.getUnreadCount(user.getMaNguoiDung()));
                } catch (NumberFormatException ignored) {}
            }
        } else if ("delete".equals(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                try {
                    int id = Integer.parseInt(idStr);
                    thongBaoDAO.deleteNotification(id, user.getMaNguoiDung());
                    session.setAttribute("unreadNotificationCount", thongBaoDAO.getUnreadCount(user.getMaNguoiDung()));
                } catch (NumberFormatException ignored) {}
            }
        }

        String redirect = request.getParameter("redirect");
        response.sendRedirect(com.javaweb.utils.RedirectUtil.sanitize(request, redirect, "/notifications"));
    }
}
