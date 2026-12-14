package com.javaweb.servlet;

import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.dao.DichVuDanCuocDAO;
import com.javaweb.dao.OrderDAO;
import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.model.DonHang;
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

/**
 * Tổng Quan Tài Khoản & Vận Hành Khách Hàng (Customer Dashboard 2026).
 * Đồng bộ toàn diện hệ sinh thái vận hành cá nhân của khách hàng:
 * 1. Tổng hợp chi tiêu & Lịch sử đơn hàng 360
 * 2. Hàng đợi đan vợt trực tiếp (Tiếp nhận -> Đang căng cước -> Hoàn tất)
 * 3. Bảo hành điện tử Serial Khắc Laser chính hãng & Trạng thái thẩm định
 * 4. Quản lý công nợ & Quyết toán tức thì qua VietQR chuẩn NAPAS 24/7
 * 5. Điểm thưởng & Hạng thẻ thành viên VIP 2026
 */
@WebServlet(name = "CustomerCommandCenterServlet", urlPatterns = { "/customer/dashboard", "/customer/dashboard/",
        "/customer/command-center", "/customer/command-center/", "/customer/hub", "/customer/hub/", "/command-center" })
public class CustomerCommandCenterServlet extends HttpServlet {
    private final OrderDAO orderDAO = new OrderDAO();
    private final DichVuDanCuocDAO stringingDAO = new DichVuDanCuocDAO();
    private final BaoHanhSanPhamDAO warrantyDAO = new BaoHanhSanPhamDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;

        if (currentUser == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login?redirect=" + request.getContextPath() + "/customer/dashboard");
            return;
        }

        int userId = currentUser.getMaNguoiDung();
        String userPhone = currentUser.getSoDienThoai();

        // 1. Đơn hàng & Chi tiêu
        List<DonHang> allOrders = orderDAO.getOrdersByUserId(userId);
        if (allOrders == null)
            allOrders = new ArrayList<>();

        int totalOrders = allOrders.size();
        int completedOrders = 0;
        BigDecimal totalSpent = BigDecimal.ZERO;

        for (DonHang dh : allOrders) {
            String status = dh.getTrangThaiDonHang();
            if (status != null && (status.contains("Đã giao") || status.contains("Hoàn thành")
                    || "HOAN_THANH".equalsIgnoreCase(status))) {
                completedOrders++;
            }
            if (status != null && !status.contains("Hủy") && !"DA_HUY".equalsIgnoreCase(status)
                    && dh.getTongTien() != null) {
                totalSpent = totalSpent.add(dh.getTongTien());
            }
        }

        // 2. Công nợ khách hàng (Unpaid orders)
        List<DonHang> debtOrders = orderDAO.getUnpaidOrdersByUserId(userId);
        if (debtOrders == null)
            debtOrders = new ArrayList<>();

        BigDecimal totalDebt = BigDecimal.ZERO;
        for (DonHang d : debtOrders) {
            if (d.getTongTien() != null) {
                totalDebt = totalDebt.add(d.getTongTien());
            }
        }
        int unpaidCount = debtOrders.size();

        // 3. Tiến độ căng cước đan vợt của khách hàng
        List<DichVuDanCuoc> myTickets = stringingDAO.getTicketsByUserIdOrPhone(userId, userPhone);
        if (myTickets == null)
            myTickets = new ArrayList<>();

        int stringingPending = 0;
        int stringingInProgress = 0;
        int stringingCompleted = 0;

        for (DichVuDanCuoc t : myTickets) {
            String st = t.getTrangThai();
            if (DichVuDanCuoc.STATUS_RECEIVED.equalsIgnoreCase(st) || "CHO_DAN".equalsIgnoreCase(st)) {
                stringingPending++;
            } else if (DichVuDanCuoc.STATUS_STRINGING.equalsIgnoreCase(st) || "DANG_CANG".equalsIgnoreCase(st)) {
                stringingInProgress++;
            } else if (DichVuDanCuoc.STATUS_COMPLETED.equalsIgnoreCase(st)
                    || DichVuDanCuoc.STATUS_DELIVERED.equalsIgnoreCase(st)) {
                stringingCompleted++;
            }
        }

        // 4. Bảo hành Serial Laser của khách hàng
        List<BaoHanhSanPham> myWarranties = warrantyDAO.getWarrantiesByUserId(userId);
        if (myWarranties == null)
            myWarranties = new ArrayList<>();

        int warrantyProcessing = 0;
        int warrantyActive = 0;

        for (BaoHanhSanPham w : myWarranties) {
            if (BaoHanhSanPham.STATUS_PROCESSING.equalsIgnoreCase(w.getTrangThai())) {
                warrantyProcessing++;
            } else if (BaoHanhSanPham.STATUS_ACTIVE.equalsIgnoreCase(w.getTrangThai())) {
                warrantyActive++;
            }
        }

        // 5. Thẻ thành viên VIP 2026 & Điểm thưởng
        int points = currentUser.getDiemThuong();
        String vipTier = "Thành Viên Tiêu Chuẩn";
        String vipBadgeClass = "bg-secondary";
        int discountPercent = 0;

        if (totalSpent.compareTo(new BigDecimal("20000000")) >= 0 || points >= 500) {
            vipTier = "VIP Kim Cương (Diamond)";
            vipBadgeClass = "bg-info text-dark";
            discountPercent = 10;
        } else if (totalSpent.compareTo(new BigDecimal("10000000")) >= 0 || points >= 200) {
            vipTier = "VIP Vàng (Gold)";
            vipBadgeClass = "bg-warning text-dark";
            discountPercent = 7;
        } else if (totalSpent.compareTo(new BigDecimal("3000000")) >= 0 || points >= 50) {
            vipTier = "VIP Bạc (Silver)";
            vipBadgeClass = "bg-light text-dark border";
            discountPercent = 5;
        }

        // Đẩy dữ liệu ra Request Scope
        request.setAttribute("currentUser", currentUser);
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("completedOrders", completedOrders);
        request.setAttribute("totalSpent", totalSpent);
        request.setAttribute("debtOrders", debtOrders);
        request.setAttribute("totalDebt", totalDebt);
        request.setAttribute("unpaidCount", unpaidCount);

        request.setAttribute("myTickets", myTickets);
        request.setAttribute("stringingPending", stringingPending);
        request.setAttribute("stringingInProgress", stringingInProgress);
        request.setAttribute("stringingCompleted", stringingCompleted);
        request.setAttribute("totalStringing", myTickets.size());

        request.setAttribute("myWarranties", myWarranties);
        request.setAttribute("warrantyProcessing", warrantyProcessing);
        request.setAttribute("warrantyActive", warrantyActive);
        request.setAttribute("totalWarranties", myWarranties.size());

        request.setAttribute("points", points);
        request.setAttribute("vipTier", vipTier);
        request.setAttribute("vipBadgeClass", vipBadgeClass);
        request.setAttribute("discountPercent", discountPercent);

        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "customer_command_center"))
                .forward(request, response);
    }
}
