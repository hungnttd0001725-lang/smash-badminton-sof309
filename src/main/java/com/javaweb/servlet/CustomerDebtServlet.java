package com.javaweb.servlet;

import com.javaweb.utils.ViewResolver;
import com.javaweb.connect.DBConnection;
import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.ThanhToanDAO;
import com.javaweb.dao.ThongBaoDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.ThanhToan;
import com.javaweb.model.ThongBao;
import com.javaweb.utils.CSRFUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Quản lý công nợ khách hàng & thanh toán chuyển khoản (Customer Debt
 * Management).
 * - Hiển thị danh sách chi tiết các đơn hàng còn công nợ cần thanh toán.
 * - Khách hàng bấm chuyển khoản, hiển thị thông tin ngân hàng / QR và xác nhận
 * đã chuyển.
 * - Khi ADMIN duyệt thanh toán trên hệ thống (/admin/payments), trạng thái đổi
 * thành "Đã thanh toán"
 * và khoản công nợ lập tức biến mất hoàn toàn khỏi danh sách công nợ của khách
 * hàng!
 */
@WebServlet(name = "CustomerDebtServlet", urlPatterns = { "/customer/debt", "/customer/debt/", "/debt", "/debt/" })
public class CustomerDebtServlet extends HttpServlet {
    private static final Logger LOGGER = Logger.getLogger(CustomerDebtServlet.class.getName());

    private final OrderDAO orderDAO = new OrderDAO();
    private final ThanhToanDAO thanhToanDAO = new ThanhToanDAO();
    private final ThongBaoDAO thongBaoDAO = new ThongBaoDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;

        if (currentUser == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login?redirect=" + request.getContextPath() + "/customer/debt");
            return;
        }

        // Lấy danh sách các đơn hàng còn công nợ (chưa hủy và chưa thanh toán)
        List<DonHang> debtOrders = orderDAO.getUnpaidOrdersByUserId(currentUser.getMaNguoiDung());
        // Lấy danh sách các đơn hàng đã thanh toán đối soát thành công (lịch sử giao
        // dịch)
        List<DonHang> paidOrders = orderDAO.getPaidOrdersByUserId(currentUser.getMaNguoiDung());
        BigDecimal totalPaid = orderDAO.getTotalPaidByUserId(currentUser.getMaNguoiDung());
        if (totalPaid == null)
            totalPaid = BigDecimal.ZERO;

        Map<Integer, List<ChiTietDonHang>> orderDetailsMap = new HashMap<>();
        Map<Integer, ThanhToan> paymentMap = new HashMap<>();
        BigDecimal totalDebt = BigDecimal.ZERO;
        BigDecimal pendingDebt = BigDecimal.ZERO;
        int pendingCount = 0;

        for (DonHang dh : debtOrders) {
            if (dh.getTongTien() != null) {
                totalDebt = totalDebt.add(dh.getTongTien());
            }
            List<ChiTietDonHang> details = orderDAO.getOrderDetails(dh.getMaDonHang());
            orderDetailsMap.put(dh.getMaDonHang(), details);

            ThanhToan pt = thanhToanDAO.getPaymentByOrderId(dh.getMaDonHang());
            if (pt != null) {
                paymentMap.put(dh.getMaDonHang(), pt);
                String stt = pt.getTrangThai();
                if ("Cho xac nhan".equalsIgnoreCase(stt) || "Chờ xác nhận".equalsIgnoreCase(stt)) {
                    pendingCount++;
                    if (dh.getTongTien() != null) {
                        pendingDebt = pendingDebt.add(dh.getTongTien());
                    }
                }
            }
        }

        // Lấy chi tiết cho các đơn đã thanh toán để hiển thị lịch sử
        for (DonHang dh : paidOrders) {
            if (!orderDetailsMap.containsKey(dh.getMaDonHang())) {
                orderDetailsMap.put(dh.getMaDonHang(), orderDAO.getOrderDetails(dh.getMaDonHang()));
            }
            if (!paymentMap.containsKey(dh.getMaDonHang())) {
                ThanhToan pt = thanhToanDAO.getPaymentByOrderId(dh.getMaDonHang());
                if (pt != null)
                    paymentMap.put(dh.getMaDonHang(), pt);
            }
        }

        BigDecimal totalAll = totalDebt.add(totalPaid);
        BigDecimal unpaidDebt = totalDebt.subtract(pendingDebt);
        int unpaidCount = debtOrders.size() - pendingCount;

        request.setAttribute("debtOrders", debtOrders);
        request.setAttribute("paidOrders", paidOrders);
        request.setAttribute("orderDetailsMap", orderDetailsMap);
        request.setAttribute("paymentMap", paymentMap);
        request.setAttribute("totalDebt", totalDebt);
        request.setAttribute("totalPaid", totalPaid);
        request.setAttribute("totalAll", totalAll);
        request.setAttribute("debtCount", debtOrders.size());
        request.setAttribute("pendingCount", pendingCount);
        request.setAttribute("pendingDebt", pendingDebt);
        request.setAttribute("unpaidCount", Math.max(0, unpaidCount));
        request.setAttribute("unpaidDebt", unpaidDebt.compareTo(BigDecimal.ZERO) > 0 ? unpaidDebt : BigDecimal.ZERO);

        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "debt")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;

        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Kiểm tra CSRF Token bảo mật
        String sessionCsrf = (String) session.getAttribute(CSRFUtils.CSRF_TOKEN_SESSION_ATTR);
        String requestCsrf = request.getParameter(CSRFUtils.CSRF_TOKEN_REQ_PARAM);
        if (!CSRFUtils.validateToken(sessionCsrf, requestCsrf)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "CSRF token validation failed");
            return;
        }

        String action = request.getParameter("action");
        if ("confirmTransfer".equalsIgnoreCase(action)) {
            String orderIdStr = request.getParameter("orderId");
            String bankCode = request.getParameter("bankCode");
            String note = request.getParameter("note");

            if (orderIdStr == null || orderIdStr.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/customer/debt?error=invalid_order");
                return;
            }

            try {
                int orderId = Integer.parseInt(orderIdStr.trim());
                DonHang dh = orderDAO.getOrderById(orderId);

                // Chống IDOR: Khách hàng chỉ được phép thao tác trên đơn hàng thuộc sở hữu của
                // mình. Admin được phép hỗ trợ mọi đơn hàng.
                boolean isAdmin = currentUser.isAdmin() || "Admin".equalsIgnoreCase(currentUser.getVaiTro());
                if (!isAdmin && (dh == null || dh.getMaNguoiDung() != currentUser.getMaNguoiDung())) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN,
                            "Bạn không có quyền thao tác trên khoản nợ này.");
                    return;
                }

                // Không xử lý nếu đơn đã thanh toán hoặc đã hủy
                if ("Đã thanh toán".equalsIgnoreCase(dh.getTrangThaiThanhToan())
                        || "Đã hủy".equalsIgnoreCase(dh.getTrangThaiDonHang())) {
                    session.setAttribute("toastMessage",
                            "Đơn hàng #" + orderId + " đã được thanh toán hoặc đã bị hủy.");
                    response.sendRedirect(request.getContextPath() + "/customer/debt");
                    return;
                }

                // Ghi nhận giao dịch chuyển khoản với trạng thái "Cho xac nhan"
                ThanhToan existing = thanhToanDAO.getPaymentByOrderId(orderId);
                String pMethod = (bankCode != null && !bankCode.trim().isEmpty())
                        ? ("Chuyển khoản (" + bankCode.trim() + ")")
                        : "Chuyển khoản QR";

                if (existing != null) {
                    String updateSql = "UPDATE THANH_TOAN SET TrangThai = ?, PhuongThucThanhToan = ?, ThoiGianThanhToan = GETDATE() WHERE MaThanhToan = ?";
                    try (Connection conn = DBConnection.getConnection();
                            PreparedStatement ps = conn.prepareStatement(updateSql)) {
                        ps.setString(1, com.javaweb.constant.PaymentStatus.PENDING_CONFIRMATION.getValue());
                        ps.setString(2, pMethod);
                        ps.setInt(3, existing.getMaThanhToan());
                        ps.executeUpdate();
                    }
                } else {
                    ThanhToan tt = new ThanhToan();
                    tt.setMaDonHang(orderId);
                    tt.setMaGiaoDich("CK_" + orderId + "_" + System.currentTimeMillis());
                    tt.setPhuongThucThanhToan(pMethod);
                    tt.setTrangThai(com.javaweb.constant.PaymentStatus.PENDING_CONFIRMATION.getValue());
                    thanhToanDAO.insertThanhToan(tt);
                }

                // Cập nhật trạng thái thanh toán của đơn hàng về "Chờ xác nhận"
                orderDAO.updatePaymentStatus(orderId, "Chờ xác nhận");

                // Tạo thông báo xác nhận cho khách hàng
                ThongBao tb = new ThongBao();
                tb.setMaNguoiDung(currentUser.getMaNguoiDung());
                tb.setLoaiThongBao("PAYMENT");
                double tongTienOrder = (dh.getTongTien() != null) ? dh.getTongTien().doubleValue() : 0.0;
                tb.setTieuDe("Đã gửi thông tin chuyển khoản #" + orderId);
                tb.setNoiDung("Quý khách vừa xác nhận chuyển khoản cho đơn hàng #" + orderId
                        + " (" + String.format("%,.0f đồng", tongTienOrder)
                        + "). Vui lòng chờ Admin kiểm tra và duyệt thanh toán để xuất hóa đơn điện tử.");
                tb.setLienKet(request.getContextPath() + "/customer/debt");
                thongBaoDAO.insertNotification(tb);

                // Yêu cầu 1: Gửi thông báo cho toàn bộ Admin để duyệt thanh toán khách hàng này
                try {
                    List<NguoiDung> adminList = userDAO.getAdminUsers();
                    String phoneInfo = (currentUser.getSoDienThoai() != null
                            && !currentUser.getSoDienThoai().trim().isEmpty())
                                    ? currentUser.getSoDienThoai().trim()
                                    : "Chưa cập nhật";
                    for (NguoiDung admin : adminList) {
                        ThongBao adminTb = new ThongBao();
                        adminTb.setMaNguoiDung(admin.getMaNguoiDung());
                        adminTb.setLoaiThongBao("PAYMENT");
                        adminTb.setTieuDe(
                                "Khách hàng " + currentUser.getHoTen() + " đã gửi xác nhận chuyển khoản #" + orderId);
                        adminTb.setNoiDung("Khách hàng " + currentUser.getHoTen() + " (SĐT: " + phoneInfo
                                + ", Email: " + currentUser.getEmail()
                                + ") vừa gửi thông báo xác nhận chuyển khoản cho đơn hàng #" + orderId
                                + " với số tiền " + String.format("%,.0f đồng", tongTienOrder) + " qua " + pMethod
                                + (note != null && !note.trim().isEmpty() ? (" (Ghi chú: " + note.trim() + ")") : "")
                                + ". Vui lòng kiểm tra và duyệt thanh toán.");
                        adminTb.setLienKet(request.getContextPath() + "/admin/payments");
                        thongBaoDAO.insertNotification(adminTb);
                    }
                } catch (Exception exAdmin) {
                    LOGGER.log(Level.WARNING, "Không thể gửi thông báo cho Admin: " + exAdmin.getMessage(), exAdmin);
                }

                session.setAttribute("toastMessage", "Đã gửi thông tin chuyển khoản đơn hàng #" + orderId
                        + ". Sau khi Ban Quản Trị duyệt thanh toán, khoản nợ sẽ tự động xóa khỏi danh sách công nợ!");

            } catch (NumberFormatException e) {
                LOGGER.log(Level.WARNING, "Mã đơn hàng không hợp lệ: " + orderIdStr, e);
            } catch (Exception e) {
                LOGGER.log(Level.SEVERE, "Lỗi xác nhận chuyển khoản công nợ: " + e.getMessage(), e);
            }
        }

        response.sendRedirect(request.getContextPath() + "/customer/debt");
    }
}
