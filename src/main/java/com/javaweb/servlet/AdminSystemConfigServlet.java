package com.javaweb.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminSystemConfigServlet - Quản lý Cấu hình hệ thống đã được loại bỏ.
 * Tự động chuyển hướng an toàn về Admin Dashboard.
 */
@WebServlet(name = "AdminSystemConfigServlet", urlPatterns = {"/admin/system-config", "/admin/system-config/", "/admin/config", "/admin/system"})
public class AdminSystemConfigServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/dashboard");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
