package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.HoaDonDAO;
import com.javaweb.model.HoaDon;
import com.javaweb.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Quản lý Hóa Đơn Bán Hàng Điện Tử — Quản trị viên (Admin Panel).
 * Cung cấp tra cứu, lọc trạng thái, xem snapshot chi tiết và hủy/phục hồi hóa đơn.
 */
@WebServlet(name = "AdminInvoiceServlet", urlPatterns = {"/admin/invoices"})
public class AdminInvoiceServlet extends HttpServlet {
    private static final Logger LOGGER = Logger.getLogger(AdminInvoiceServlet.class.getName());
    private final HoaDonDAO hoaDonDAO = new HoaDonDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null ||
                !"Admin".equals(((NguoiDung) session.getAttribute("user")).getVaiTro())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String keyword = request.getParameter("keyword");
        String statusFilter = request.getParameter("status");

        List<HoaDon> invoices;
        if (keyword != null && !keyword.trim().isEmpty()) {
            invoices = hoaDonDAO.searchHoaDon(keyword.trim());
        } else {
            invoices = hoaDonDAO.getAllHoaDon();
        }

        // Lọc theo trạng thái nếu có
        if (statusFilter != null && !statusFilter.trim().isEmpty() && !"all".equalsIgnoreCase(statusFilter)) {
            List<HoaDon> filtered = new ArrayList<>();
            for (HoaDon hd : invoices) {
                if (statusFilter.equalsIgnoreCase(hd.getTrangThai())) {
                    filtered.add(hd);
                }
            }
            invoices = filtered;
        }

        int totalCount = hoaDonDAO.countHoaDon();
        BigDecimal totalRevenue = hoaDonDAO.getTotalRevenueBigDecimal();

        int validCount = 0;
        int cancelledCount = 0;
        for (HoaDon hd : hoaDonDAO.getAllHoaDon()) {
            if ("Đã hủy".equalsIgnoreCase(hd.getTrangThai())) {
                cancelledCount++;
            } else {
                validCount++;
            }
        }

        List<com.javaweb.model.DonHang> eligibleOrders = hoaDonDAO.getOrdersWithoutInvoice();

        request.setAttribute("invoices", invoices);
        request.setAttribute("eligibleOrders", eligibleOrders);
        request.setAttribute("totalCount", totalCount);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("validCount", validCount);
        request.setAttribute("cancelledCount", cancelledCount);
        request.setAttribute("keyword", keyword);
        request.setAttribute("statusFilter", statusFilter);

        request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_invoice")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null ||
                !"Admin".equals(((NguoiDung) session.getAttribute("user")).getVaiTro())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // CSRF verification
        String sessionCsrf = (String) session.getAttribute("csrfToken");
        String requestCsrf = request.getParameter("csrfToken");
        if (sessionCsrf != null && (requestCsrf == null || !sessionCsrf.equals(requestCsrf))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
            return;
        }

        String action = request.getParameter("action");
        String idStr = request.getParameter("id");
        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
        com.javaweb.dao.LogHeThongDAO logDAO = new com.javaweb.dao.LogHeThongDAO();

        try {
            // ── ACTION: EDIT (Cập nhật thông tin hóa đơn) ──────────────────────
            if ("edit".equalsIgnoreCase(action)) {
                if (idStr != null && !idStr.trim().isEmpty()) {
                    int maHoaDon = Integer.parseInt(idStr.trim());
                    HoaDon hd = new HoaDon();
                    hd.setMaHoaDon(maHoaDon);
                    hd.setTenKhachHang(request.getParameter("tenKhachHang"));
                    hd.setSoDienThoaiKhachHang(request.getParameter("soDienThoaiKhachHang"));
                    hd.setEmailKhachHang(request.getParameter("emailKhachHang"));
                    hd.setDiaChiKhachHang(request.getParameter("diaChiKhachHang"));
                    hd.setMaSoThueKhachHang(request.getParameter("maSoThueKhachHang"));
                    hd.setCccd(request.getParameter("cccd"));
                    hd.setPhuongThucThanhToan(request.getParameter("phuongThucThanhToan"));
                    hd.setTrangThai(request.getParameter("trangThai"));

                    boolean ok = hoaDonDAO.updateHoaDon(hd);
                    if (ok) {
                        try {
                            logDAO.insertLog(currentUser.getMaNguoiDung(), "Cập nhật thông tin hóa đơn #" + maHoaDon, "HOA_DON");
                        } catch (Exception ignored) {}
                        response.sendRedirect(request.getContextPath() + "/admin/invoices?msg=updated");
                        return;
                    }
                }
            }

            // ── ACTION: DELETE (Xóa hoàn toàn hóa đơn) ─────────────────────────
            else if ("delete".equalsIgnoreCase(action)) {
                if (idStr != null && !idStr.trim().isEmpty()) {
                    int maHoaDon = Integer.parseInt(idStr.trim());
                    boolean ok = hoaDonDAO.deleteHoaDon(maHoaDon);
                    if (ok) {
                        try {
                            logDAO.insertLog(currentUser.getMaNguoiDung(), "Xóa hoàn toàn hóa đơn #" + maHoaDon, "HOA_DON");
                        } catch (Exception ignored) {}
                        response.sendRedirect(request.getContextPath() + "/admin/invoices?msg=deleted");
                        return;
                    }
                }
            }

            // ── ACTION: CREATE FROM ORDER (Xuất hóa đơn từ đơn hàng) ───────────
            else if ("createFromOrder".equalsIgnoreCase(action)) {
                String orderIdStr = request.getParameter("maDonHang");
                int orderId = com.javaweb.utils.ValidationUtils.parseIntSafe(orderIdStr, -1);
                if (orderId > 0) {
                    com.javaweb.dao.OrderDAO orderDAO = new com.javaweb.dao.OrderDAO();
                    com.javaweb.model.DonHang order = orderDAO.getOrderById(orderId);
                    if (order != null && ("Cancelled".equalsIgnoreCase(order.getTrangThaiDonHang()) || "Đã hủy".equalsIgnoreCase(order.getTrangThaiDonHang()))) {
                        session.setAttribute("errorMessage", "Không thể xuất hóa đơn cho đơn hàng đã bị hủy!");
                        response.sendRedirect(request.getContextPath() + "/admin/invoices?error=order_cancelled");
                        return;
                    }
                    HoaDon newHd = hoaDonDAO.createHoaDonForOrder(orderId);
                    if (newHd != null) {
                        try {
                            logDAO.insertLog(currentUser.getMaNguoiDung(), "Xuất hóa đơn điện tử cho đơn hàng #" + orderId + " (" + newHd.getSoHoaDon() + ")", "HOA_DON");
                        } catch (Exception ignored) {}
                        response.sendRedirect(request.getContextPath() + "/admin/invoices?msg=created");
                        return;
                    } else {
                        response.sendRedirect(request.getContextPath() + "/admin/invoices?error=create_failed");
                        return;
                    }
                }
            }

            // ── ACTION: CREATE MANUAL (Tạo hóa đơn bán lẻ trực tiếp) ───────────
            else if ("createManual".equalsIgnoreCase(action)) {
                HoaDon hd = new HoaDon();
                hd.setMaDonHang(0);
                hd.setSoHoaDon(request.getParameter("soHoaDon"));
                hd.setTenKhachHang(request.getParameter("tenKhachHang"));
                hd.setSoDienThoaiKhachHang(request.getParameter("soDienThoaiKhachHang"));
                hd.setEmailKhachHang(request.getParameter("emailKhachHang"));
                hd.setDiaChiKhachHang(request.getParameter("diaChiKhachHang"));
                hd.setMaSoThueKhachHang(request.getParameter("maSoThueKhachHang"));
                hd.setCccd(request.getParameter("cccd"));
                hd.setPhuongThucThanhToan(request.getParameter("phuongThucThanhToan"));
                hd.setTrangThai("Hợp lệ");

                String tenSP = request.getParameter("tenSanPham");
                int soLuong = 1;
                try { soLuong = Integer.parseInt(request.getParameter("soLuong")); } catch (Exception ignored) {}
                BigDecimal donGia = BigDecimal.ZERO;
                try {
                    donGia = com.javaweb.utils.ValidationUtils.parseCurrency(request.getParameter("donGia"));
                } catch (Exception ignored) {}

                HoaDon newHd = hoaDonDAO.createManualHoaDon(hd, tenSP, soLuong, donGia);
                if (newHd != null) {
                    try {
                        logDAO.insertLog(currentUser.getMaNguoiDung(), "Tạo hóa đơn bán lẻ thủ công #" + newHd.getSoHoaDon(), "HOA_DON");
                    } catch (Exception ignored) {}
                    response.sendRedirect(request.getContextPath() + "/admin/invoices?msg=created");
                    return;
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/invoices?error=create_failed");
                    return;
                }
            }

            // ── ACTION: APPROVE (Duyệt & Đóng dấu điện tử) ──────────────────────
            else if ("approve".equalsIgnoreCase(action)) {
                if (idStr != null && !idStr.trim().isEmpty()) {
                    int maHoaDon = Integer.parseInt(idStr.trim());
                    hoaDonDAO.approveHoaDon(maHoaDon, currentUser.getHoTen());
                    try {
                        logDAO.insertLog(currentUser.getMaNguoiDung(), "Duyệt & Đóng dấu điện tử hóa đơn #" + maHoaDon, "HOA_DON");
                    } catch (Exception ignored) {}
                    response.sendRedirect(request.getContextPath() + "/admin/invoices?msg=approved");
                    return;
                }
            }

            // ── ACTION: CANCEL (Hủy hóa đơn) ───────────────────────────────────
            else if ("cancel".equalsIgnoreCase(action)) {
                if (idStr != null && !idStr.trim().isEmpty()) {
                    int maHoaDon = Integer.parseInt(idStr.trim());
                    hoaDonDAO.updateTrangThai(maHoaDon, "Đã hủy");
                    try {
                        logDAO.insertLog(currentUser.getMaNguoiDung(), "Hủy hóa đơn điện tử #" + maHoaDon, "HOA_DON");
                    } catch (Exception ignored) {}
                    response.sendRedirect(request.getContextPath() + "/admin/invoices?msg=cancelled");
                    return;
                }
            }

            // ── ACTION: RESTORE (Phục hồi hóa đơn) ──────────────────────────────
            else if ("restore".equalsIgnoreCase(action)) {
                if (idStr != null && !idStr.trim().isEmpty()) {
                    int maHoaDon = Integer.parseInt(idStr.trim());
                    hoaDonDAO.updateTrangThai(maHoaDon, "Hợp lệ");
                    try {
                        logDAO.insertLog(currentUser.getMaNguoiDung(), "Phục hồi hóa đơn điện tử #" + maHoaDon, "HOA_DON");
                    } catch (Exception ignored) {}
                    response.sendRedirect(request.getContextPath() + "/admin/invoices?msg=restored");
                    return;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi xử lý nghiệp vụ hóa đơn: " + e.getMessage(), e);
        }

        response.sendRedirect(request.getContextPath() + "/admin/invoices");
    }
}
