package com.javaweb.servlet;

import com.javaweb.dao.HoaDonDAO;
import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.HoaDon;
import com.javaweb.model.NguoiDung;
import com.javaweb.service.DocxInvoiceService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Servlet xuất file Microsoft Word (.DOCX) chuẩn OpenXML (ECMA-376 / ISO/IEC 29500) cho Hóa Đơn Điện Tử.
 * Cung cấp khả năng tải trực tiếp văn bản hóa đơn đã được định dạng và đóng dấu điện tử.
 * Bảo mật: Chống IDOR (Kiểm tra quyền sở hữu đơn hàng của khách hàng hoặc đặc quyền Admin).
 */
@WebServlet(name = "InvoiceDocxExportServlet", urlPatterns = {"/order/invoice/docx", "/admin/orders/invoice/docx", "/invoice/lookup/docx"})
public class InvoiceDocxExportServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger LOGGER = Logger.getLogger(InvoiceDocxExportServlet.class.getName());

    private final transient HoaDonDAO hoaDonDAO = new HoaDonDAO();
    private final transient OrderDAO orderDAO = new OrderDAO();
    private final transient UserDAO userDAO = new UserDAO();
    private final transient DocxInvoiceService docxInvoiceService = new DocxInvoiceService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = session != null ? (NguoiDung) session.getAttribute("user") : null;

        String idStr = request.getParameter("id");
        String code = request.getParameter("code");

        HoaDon hoaDon = null;
        DonHang order = null;

        // 1. Tìm theo Order ID nếu có
        if (idStr != null && !idStr.trim().isEmpty()) {
            try {
                int orderId = Integer.parseInt(idStr.trim());
                order = orderDAO.getOrderById(orderId);
                hoaDon = hoaDonDAO.getHoaDonByMaDonHang(orderId);
            } catch (NumberFormatException ignored) {}
        }
        // 2. Hoặc tìm theo Mã Tra Cứu (Lookup Code)
        else if (code != null && !code.trim().isEmpty()) {
            hoaDon = hoaDonDAO.getHoaDonByMaTraCuu(code.trim());
            if (hoaDon != null) {
                order = orderDAO.getOrderById(hoaDon.getMaDonHang());
            }
        }

        if (hoaDon == null && order == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy thông tin hóa đơn.");
            return;
        }

        // BẢO MẬT & CHỐNG IDOR:
        // Khách hàng bắt buộc phải đăng nhập và chỉ được tải hóa đơn của chính mình.
        // Quản trị viên (Admin) được phép tải mọi hóa đơn.
        if (currentUser == null) {
            String redirectUrl = request.getContextPath() + "/login?message=login_required";
            response.sendRedirect(redirectUrl);
            return;
        }

        boolean isAdmin = (currentUser != null && (currentUser.isAdmin() || "Admin".equalsIgnoreCase(currentUser.getVaiTro())));
        int ownerId = hoaDon != null ? hoaDon.getMaNguoiDung() : (order != null ? order.getMaNguoiDung() : -1);

        if (!isAdmin && currentUser.getMaNguoiDung() != ownerId) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền tải hóa đơn này.");
            return;
        }

        try {
            int orderId = order != null ? order.getMaDonHang() : (hoaDon != null ? hoaDon.getMaDonHang() : 0);
            List<ChiTietDonHang> items = orderDAO.getOrderDetails(orderId);
            NguoiDung customer = userDAO.findById(ownerId);

            String webappRoot = request.getServletContext().getRealPath("/");
            byte[] docxBytes = docxInvoiceService.generateInvoiceDocx(hoaDon, order, items, customer, webappRoot);

            String invoiceCode = hoaDon != null && hoaDon.getSoHoaDon() != null
                    ? hoaDon.getSoHoaDon()
                    : String.format("HD%06d", orderId);
            String fileName = "HoaDon_" + invoiceCode + ".docx";

            response.setContentType("application/vnd.openxmlformats-officedocument.wordprocessingml.document");
            response.setContentLength(docxBytes.length);
            response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"; filename*=UTF-8''" + URLEncoder.encode(fileName, StandardCharsets.UTF_8));
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);

            response.getOutputStream().write(docxBytes);
            response.getOutputStream().flush();

        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi kết xuất file hóa đơn .docx: " + e.getMessage(), e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Đã xảy ra lỗi khi tạo file hóa đơn Word.");
        }
    }
}
