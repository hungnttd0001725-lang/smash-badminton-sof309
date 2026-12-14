package com.javaweb.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminShiftServlet - Phân ca làm việc và Quản lý ca thu ngân POS đã được loại bỏ.
 * Tự động chuyển hướng an toàn về Admin Dashboard.
 */
@WebServlet(name = "AdminShiftServlet", urlPatterns = {"/admin/shifts", "/admin/shifts/", "/admin/shift", "/admin/pos"})
public class AdminShiftServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/dashboard");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
