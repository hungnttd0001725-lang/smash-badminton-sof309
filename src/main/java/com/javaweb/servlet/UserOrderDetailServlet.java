package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.ThanhToanDAO;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.ThanhToan;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * Xem chi tiết đơn hàng (Client)
 */
@WebServlet(name = "UserOrderDetailServlet", urlPatterns = {"/order-detail", "/order/detail"})
public class UserOrderDetailServlet extends HttpServlet {
    private final OrderDAO orderDAO = new OrderDAO();
    private final ThanhToanDAO thanhToanDAO = new ThanhToanDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/order-history");
            return;
        }

        try {
            int orderId = Integer.parseInt(idStr);
            DonHang order = orderDAO.getOrderById(orderId);
            
            // Bảo mật: Đảm bảo đơn hàng thuộc về user hiện tại (hoặc Admin)
            if (order == null || (order.getMaNguoiDung() != user.getMaNguoiDung() && !"Admin".equalsIgnoreCase(user.getVaiTro()))) {
                response.sendRedirect(request.getContextPath() + "/order-history");
                return;
            }

            List<ChiTietDonHang> details = orderDAO.getOrderDetails(orderId);
            ThanhToan payment = thanhToanDAO.getPaymentByOrderId(orderId);
            
            request.setAttribute("order", order);
            request.setAttribute("orderDetails", details);
            request.setAttribute("payment", payment);
            
            // Tự động bảo đảm và cung cấp mã Serial Laser cho các sản phẩm vợt trong đơn hàng
            try {
                com.javaweb.dao.BaoHanhSanPhamDAO warrantyDAO = new com.javaweb.dao.BaoHanhSanPhamDAO();
                List<com.javaweb.model.BaoHanhSanPham> orderWarranties = warrantyDAO.ensureWarrantiesForOrder(orderId, order.getMaNguoiDung());
                request.setAttribute("orderWarranties", orderWarranties);
            } catch (Exception ew) {
                // Ignore warranty fetch errors gracefully
            }
            request.getRequestDispatcher(ViewResolver.resolve(request, "client", "order_detail")).forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/order-history");
        }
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
        if ("cancel".equals(action)) {
            String idStr = request.getParameter("id");
            String reason = request.getParameter("reason");
            
            try {
                int orderId = Integer.parseInt(idStr);
                DonHang order = orderDAO.getOrderById(orderId);
                
                // Security check
                if (order != null && (order.getMaNguoiDung() == user.getMaNguoiDung() || "Admin".equalsIgnoreCase(user.getVaiTro()))) {
                    String cancelReason = reason != null ? reason : "Khách hàng hủy";
                    boolean isAdmin = "Admin".equalsIgnoreCase(user.getVaiTro());
                    boolean success = isAdmin 
                            ? orderDAO.cancelOrder(orderId, cancelReason) 
                            : orderDAO.cancelOrderByCustomer(orderId, cancelReason);

                    if (success) {
                        try {
                            new com.javaweb.dao.LogHeThongDAO().insertLog(user.getMaNguoiDung(), "Hủy đơn hàng #" + orderId + " - Lý do: " + cancelReason, "DON_HANG");
                        } catch (Exception ignored) {}
                        session.setAttribute("successMessage", "Hủy đơn hàng thành công.");
                    } else {
                        session.setAttribute("errorMessage", "Không thể hủy đơn hàng này. Đơn hàng có thể đã được tiếp nhận xử lý hoặc đang giao hàng. Vui lòng liên hệ CSKH.");
                    }
                }
            } catch (NumberFormatException e) {
                // Ignore
            }
            response.sendRedirect(request.getContextPath() + "/order-detail?id=" + idStr);
        } else {
            response.sendRedirect(request.getContextPath() + "/order-history");
        }
    }
}
