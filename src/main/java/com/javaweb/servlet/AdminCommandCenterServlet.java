package com.javaweb.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminCommandCenterServlet - Chức năng Trung tâm chỉ huy đã được tinh gọn và bãi bỏ.
 * Tự động chuyển hướng an toàn về Admin Dashboard.
 */
@WebServlet(name = "AdminCommandCenterServlet", urlPatterns = {"/admin/command-center", "/admin/command-center/", "/admin/commandcenter", "/admin/cockpit"})
public class AdminCommandCenterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/dashboard");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
