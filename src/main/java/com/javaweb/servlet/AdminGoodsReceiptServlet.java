package com.javaweb.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminGoodsReceiptServlet - Quản lý Nhập hàng / Phiếu nhập kho đã được loại bỏ.
 * Tự động chuyển hướng an toàn về Admin Dashboard hoặc Kho & Tồn kho.
 */
@WebServlet(name = "AdminGoodsReceiptServlet", urlPatterns = {"/admin/goods-receipts", "/admin/goods-receipts/", "/admin/goods-receipt", "/admin/phieunhap"})
public class AdminGoodsReceiptServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/inventory");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
