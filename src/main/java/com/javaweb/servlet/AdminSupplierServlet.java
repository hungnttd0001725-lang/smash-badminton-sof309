package com.javaweb.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminSupplierServlet - Quản lý Nhà cung cấp đã được loại bỏ.
 * Tự động chuyển hướng an toàn về Admin Dashboard.
 */
@WebServlet(name = "AdminSupplierServlet", urlPatterns = {"/admin/suppliers", "/admin/suppliers/", "/admin/supplier", "/admin/nhacungcap"})
public class AdminSupplierServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/dashboard");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
