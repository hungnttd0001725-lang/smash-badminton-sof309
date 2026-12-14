package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.HoaDonDAO;
import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.ThanhToanDAO;
import com.javaweb.dao.ThongBaoDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.HoaDon;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.ThanhToan;
import com.javaweb.model.ThongBao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Quản lý giao dịch thanh toán — Admin duyệt/từ chối chuyển khoản, phát hành hóa đơn bán hàng & phát sinh thông báo (FR-NEW-01).
 */
@WebServlet(name = "AdminPaymentServlet", urlPatterns = {"/admin/payments"})
public class AdminPaymentServlet extends HttpServlet {
    private static final Logger LOGGER = Logger.getLogger(AdminPaymentServlet.class.getName());
    private final ThanhToanDAO thanhToanDAO = new ThanhToanDAO();
    private final OrderDAO orderDAO = new OrderDAO();
    private final ThongBaoDAO thongBaoDAO = new ThongBaoDAO();
    private final HoaDonDAO hoaDonDAO = new HoaDonDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null ||
                !"Admin".equals(((NguoiDung) session.getAttribute("user")).getVaiTro())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<ThanhToan> payments = thanhToanDAO.getAllPayments();
        request.setAttribute("payments", payments);
        request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_payment")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null ||
                !"Admin".equals(((NguoiDung) session.getAttribute("user")).getVaiTro())) {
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
        String maThanhToanStr = request.getParameter("maThanhToan");

        if (maThanhToanStr == null || action == null) {
            response.sendRedirect(request.getContextPath() + "/admin/payments?message=invalid");
            return;
        }

        try {
            int maThanhToan = Integer.parseInt(maThanhToanStr);
            ThanhToan payment = thanhToanDAO.getPaymentById(maThanhToan);
            if (payment == null) {
                response.sendRedirect(request.getContextPath() + "/admin/payments?message=notfound");
                return;
            }

            DonHang dh = orderDAO.getOrderById(payment.getMaDonHang());
            if (dh == null) {
                response.sendRedirect(request.getContextPath() + "/admin/payments?message=order_not_found");
                return;
            }

            // State Machine Guard: Cấm thanh toán / duyệt thanh toán cho đơn hàng đã bị hủy
            if ("Đã hủy".equalsIgnoreCase(dh.getTrangThaiDonHang())) {
                response.sendRedirect(request.getContextPath() + "/admin/payments?message=order_cancelled");
                return;
            }

            String currentStatus = payment.getTrangThai();
            // State Machine Guard: Không cho phép chuyển từ "Đã thanh toán" sang "Từ chối" hoặc "Chờ xác nhận"
            if ("Đã thanh toán".equalsIgnoreCase(currentStatus)) {
                if ("approve".equals(action)) {
                    // Idempotent: Đã thanh toán rồi, không thực hiện lại
                    response.sendRedirect(request.getContextPath() + "/admin/payments?message=already_approved");
                    return;
                } else {
                    // Cấm chuyển từ Đã thanh toán sang Từ chối
                    response.sendRedirect(request.getContextPath() + "/admin/payments?message=invalid_transition");
                    return;
                }
            }

            String newStatus;
            if ("approve".equals(action)) {
                newStatus = "Đã thanh toán";
            } else if ("reject".equals(action)) {
                newStatus = "Từ chối";
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/payments?message=invalid");
                return;
            }

            boolean ok = thanhToanDAO.updatePaymentStatus(maThanhToan, newStatus);
            if (ok) {
                if ("approve".equals(action)) {
                    // Đồng bộ trạng thái thanh toán của Đơn Hàng sang "Đã thanh toán"
                    orderDAO.updatePaymentStatus(dh.getMaDonHang(), "Đã thanh toán");

                    // Đồng bộ phiếu căng cước nếu đơn hàng gắn liền với phiếu dịch vụ #DV-xxx
                    try {
                        String orderNote = dh.getGhiChu();
                        if (orderNote != null && orderNote.contains("#DV-")) {
                            java.util.regex.Matcher m = java.util.regex.Pattern.compile("#DV-(\\d+)").matcher(orderNote);
                            if (m.find()) {
                                int ticketId = Integer.parseInt(m.group(1));
                                com.javaweb.dao.DichVuDanCuocDAO stringingDAO = new com.javaweb.dao.DichVuDanCuocDAO();
                                com.javaweb.model.DichVuDanCuoc t = stringingDAO.getTicketById(ticketId);
                                if (t != null) {
                                    String curNote = t.getGhiChu() != null ? t.getGhiChu() : "";
                                    if (!curNote.contains("ĐÃ THANH TOÁN")) {
                                        stringingDAO.updateByTechnician(ticketId, t.getTrangThai(), t.getKyThuatVien(),
                                                "[ĐÃ THANH TOÁN - DUYỆT BỞI ADMIN] " + curNote,
                                                t.getSoKyCangKg(), t.getKieuDan());
                                    }
                                }
                            }
                        }
                    } catch (Exception exSync) {
                        LOGGER.log(Level.WARNING, "Không thể đồng bộ phiếu căng cước: " + exSync.getMessage());
                    }

                    // 1. Tự động phát hành Hóa đơn bán hàng điện tử snapshot (chống duplicate)
                    NguoiDung customer = userDAO.findById(dh.getMaNguoiDung());
                    List<ChiTietDonHang> items = orderDAO.getOrderDetails(dh.getMaDonHang());
                    HoaDon hoaDon = hoaDonDAO.createHoaDon(dh, payment, customer, items);

                        // 2. Tạo duy nhất 1 thông báo chuẩn hóa đơn điện tử cho khách hàng
                        String customerName = customer != null && customer.getHoTen() != null && !customer.getHoTen().trim().isEmpty()
                                ? customer.getHoTen().trim() : (dh.getSoDienThoaiNhan() != null ? "Quý khách hàng" : "Khách hàng");
                        String customerId = customer != null ? ("KH" + String.format("%05d", customer.getMaNguoiDung())) : ("KH" + String.format("%05d", dh.getMaNguoiDung()));
                        String centerName = com.javaweb.utils.SellerConfig.SELLER_NAME;
                        String sellerTaxCode = com.javaweb.utils.SellerConfig.SELLER_TAX_CODE;
                        String templateCode = hoaDon != null && hoaDon.getMauSo() != null ? hoaDon.getMauSo() : com.javaweb.utils.SellerConfig.INVOICE_TEMPLATE_CODE;
                        String series = hoaDon != null && hoaDon.getKyHieu() != null ? hoaDon.getKyHieu() : com.javaweb.utils.SellerConfig.INVOICE_SERIES;
                        String invoiceNo = hoaDon != null && hoaDon.getSoHoaDon() != null ? hoaDon.getSoHoaDon() : ("HD-" + dh.getMaDonHang());
                        String lookupCode = hoaDon != null ? hoaDon.getMaTraCuu() : ("HD" + dh.getMaDonHang());

                        java.util.Date issueDate = hoaDon != null && hoaDon.getNgayLap() != null ? hoaDon.getNgayLap() : new java.util.Date();
                        String monthYearStr = new SimpleDateFormat("'tháng' M/yyyy").format(issueDate);
                        String nowFormatted = new SimpleDateFormat("dd-MM-yyyy HH:mm:ss").format(issueDate);
                        String dateOnly = new SimpleDateFormat("dd-MM-yyyy").format(issueDate);
                        String refNo = new SimpleDateFormat("yyMMddHHmmss").format(issueDate) + String.format("%05d", dh.getMaDonHang());

                        String portalUrl = request.getContextPath() + "/invoice/lookup?code=" + lookupCode;
                        String pdfUrl = request.getContextPath() + "/order/invoice?id=" + dh.getMaDonHang() + "&autoprint=true";
                        String orderUrl = request.getContextPath() + "/order-detail?id=" + dh.getMaDonHang();

                        double tongDh = (dh.getTongTien() != null) ? dh.getTongTien().doubleValue() : 0.0;
                        String custAccount = (customer != null && customer.getHoTen() != null ? customer.getHoTen().toUpperCase() : "NGUYEN TIEN DAT") 
                                + " - " + (dh.getSoDienThoaiNhan() != null ? dh.getSoDienThoaiNhan() : "0914340309") + " (VND)";
                        String beneficiary = "SMASH BADMINTON STORE - 0914340309 (MB BANK)";
                        String amountStr = "(VND) " + String.format(java.util.Locale.US, "%,.2f", tongDh);
                        String transferContent = "DH" + dh.getMaDonHang() + " " + (customer != null && customer.getHoTen() != null ? customer.getHoTen() : "") + " thanh toan cong no";

                        StringBuilder sb = new StringBuilder();
                        sb.append("Ngày, giờ giao dịch    : ").append(nowFormatted).append("\n");
                        sb.append("Loại giao dịch         : Chuyển tiền nhanh ngoài MB\n");
                        sb.append("Số tham chiếu          : ").append(refNo).append("\n");
                        sb.append("Tài khoản trích nợ     : ").append(custAccount).append("\n");
                        sb.append("Người thụ hưởng        : ").append(beneficiary).append("\n");
                        sb.append("Số tiền giao dịch      : ").append(amountStr).append("\n");
                        sb.append("Nội dung chuyển tiền   : ").append(transferContent).append("\n");
                        sb.append("Cách thức lệnh         : Thanh toán ngay\n");
                        sb.append("Ngày nhập lệnh         : ").append(dateOnly).append("\n");
                        sb.append("Thời gian              : ").append(nowFormatted).append("\n");
                        sb.append("Tình trạng             : Giao dịch thành công\n\n");
                        sb.append("--------------------------------------------------\n");
                        sb.append("Kính gửi Quý khách hàng : ").append(customerName).append("\n");
                        sb.append("Xin trân trọng cảm ơn Quý khách hàng đã sử dụng dịch vụ Hóa đơn điện tử của ").append(centerName).append("\n");
                        sb.append("Đơn vị ").append(centerName).append(" vừa phát hành hóa đơn điện tử ").append(monthYearStr)
                          .append(" của Quý khách hàng ").append(customerName).append(".\n\n");

                        sb.append("1. Hóa đơn của khách hàng có:\n");
                        if (sellerTaxCode != null && !sellerTaxCode.trim().isEmpty()) {
                            sb.append("- Mã số thuế đơn vị phát hành: ").append(sellerTaxCode).append("\n");
                        }
                        sb.append("- Mẫu số: ").append(templateCode).append("\n");
                        sb.append("- Ký hiệu: ").append(series).append("\n");
                        sb.append("- Số hóa đơn: ").append(invoiceNo).append("\n");
                        sb.append("- Tên khách hàng: ").append(customerName).append("\n");
                        sb.append("- số ID : ").append(customerId).append("\n\n");

                        sb.append("Chi tiết các sản phẩm:\n");
                        if (items != null && !items.isEmpty()) {
                            for (ChiTietDonHang item : items) {
                                double gia = (item.getGia() != null) ? item.getGia().doubleValue() : 0.0;
                                double thanhTien = (item.getThanhTien() != null) ? item.getThanhTien().doubleValue() : 0.0;
                                sb.append("  • ").append(item.getTenSanPham())
                                  .append(" | SL: ").append(item.getSoLuong())
                                  .append(" | Đơn giá: ").append(String.format("%,.0f đồng", gia))
                                  .append(" | Thành tiền: ").append(String.format("%,.0f đồng", thanhTien))
                                  .append("\n");
                            }
                        } else if (dh.getGhiChu() != null && !dh.getGhiChu().trim().isEmpty()) {
                            sb.append("  • ").append(dh.getGhiChu())
                              .append(" | SL: 1")
                              .append(" | Thành tiền: ").append(String.format("%,.0f đồng", (dh.getTongTien() != null ? dh.getTongTien().doubleValue() : 0.0)))
                              .append("\n");
                        }
                        sb.append("  ➔ Tổng thanh toán: ").append(String.format("%,.0f đồng", tongDh)).append("\n\n");

                        sb.append("2. Ðể xem chi tiết hóa đơn, Quý khách hàng vui lòng truy cập địa chỉ trang portal tra cứu hóa đơn: ")
                          .append(portalUrl).append("\n");
                        sb.append("- Mã tra cứu hóa đơn: ").append(lookupCode).append("\n");
                        sb.append("- Để tải hóa đơn PDF: [Click tại đây để tải PDF về máy] (").append(pdfUrl).append(")\n");
                        sb.append("- Xem đơn hàng: ").append(orderUrl).append("\n\n");
                        sb.append("Trân trọng cảm ơn Quý khách và chúc Quý khách nhiều thành công khi sử dụng dịch vụ!");

                        ThongBao tb = new ThongBao();
                        tb.setMaNguoiDung(dh.getMaNguoiDung());
                        tb.setLoaiThongBao("INVOICE");
                        tb.setTieuDe("Phát hành Hóa đơn điện tử #" + invoiceNo + " (" + customerName + ")");
                        tb.setNoiDung(sb.toString());
                        tb.setLienKet(portalUrl);
                        thongBaoDAO.insertNotification(tb);

                        try {
                            NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
                            new com.javaweb.dao.LogHeThongDAO().insertLog(currentUser.getMaNguoiDung(), "Duyệt thanh toán giao dịch #" + maThanhToan + " - Đơn hàng #" + dh.getMaDonHang(), "THANH_TOAN");
                        } catch (Exception ignored) {}
                    } else {
                        // Từ chối thanh toán: Đồng bộ trạng thái đơn hàng sang Chưa thanh toán
                        orderDAO.updatePaymentStatus(dh.getMaDonHang(), "Chưa thanh toán");

                        ThongBao tb = new ThongBao();
                        tb.setMaNguoiDung(dh.getMaNguoiDung());
                        tb.setLoaiThongBao("PAYMENT");
                        tb.setLienKet(request.getContextPath() + "/order/detail?id=" + dh.getMaDonHang());
                        tb.setTieuDe("Thanh toán bị từ chối #" + dh.getMaDonHang());
                        tb.setNoiDung("Giao dịch thanh toán cho đơn hàng #" + dh.getMaDonHang() + " đã bị từ chối. Vui lòng kiểm tra lại thông tin chuyển khoản.");
                        thongBaoDAO.insertNotification(tb);

                        try {
                            NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
                            new com.javaweb.dao.LogHeThongDAO().insertLog(currentUser.getMaNguoiDung(), "Từ chối thanh toán giao dịch #" + maThanhToan + " - Đơn hàng #" + dh.getMaDonHang(), "THANH_TOAN");
                        } catch (Exception ignored) {}
                    }
                }

                String msg = ok ? ("approve".equals(action) ? "approved" : "rejected") : "error";
                response.sendRedirect(request.getContextPath() + "/admin/payments?message=" + msg);
            } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/payments?message=invalid");
        }
    }
}
