package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.DichVuDanCuocDAO;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

import com.javaweb.dao.ThongBaoDAO;
import com.javaweb.model.ThongBao;

@WebServlet(name = "AdminStringingServlet", urlPatterns = {"/admin/stringing", "/admin/stringing/", "/admin/stringings", "/admin/dancuoc"})
public class AdminStringingServlet extends HttpServlet {
    private final DichVuDanCuocDAO stringingDAO = new DichVuDanCuocDAO();
    private final ThongBaoDAO thongBaoDAO = new ThongBaoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
        if (currentUser == null || !currentUser.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String statusFilter = request.getParameter("status");
        List<DichVuDanCuoc> tickets;
        if (statusFilter != null && !statusFilter.trim().isEmpty() && !"ALL".equalsIgnoreCase(statusFilter)) {
            if ("TIEP_NHAN".equalsIgnoreCase(statusFilter)) {
                tickets = stringingDAO.getAllTickets().stream()
                        .filter(t -> "TIEP_NHAN".equalsIgnoreCase(t.getTrangThai()) ||
                                     "CHO_BAO_GIA".equalsIgnoreCase(t.getTrangThai()) ||
                                     "CHO_THANH_TOAN".equalsIgnoreCase(t.getTrangThai()) ||
                                     "DA_THANH_TOAN".equalsIgnoreCase(t.getTrangThai()))
                        .toList();
            } else {
                tickets = stringingDAO.getAllTickets().stream()
                        .filter(t -> statusFilter.equalsIgnoreCase(t.getTrangThai()))
                        .toList();
            }
        } else {
            tickets = stringingDAO.getAllTickets();
        }

        request.setAttribute("tickets", tickets);
        int awaitingQuoteCount = stringingDAO.countTicketsByStatus(DichVuDanCuoc.STATUS_AWAITING_QUOTE);
        int awaitingPaymentCount = stringingDAO.countTicketsByStatus(DichVuDanCuoc.STATUS_AWAITING_PAYMENT);
        int paidCount = stringingDAO.countTicketsByStatus(DichVuDanCuoc.STATUS_PAID);
        int receivedCount = stringingDAO.countTicketsByStatus(DichVuDanCuoc.STATUS_RECEIVED);

        request.setAttribute("totalAwaitingQuote", awaitingQuoteCount);
        request.setAttribute("totalAwaitingPayment", awaitingPaymentCount);
        request.setAttribute("totalReceived", awaitingQuoteCount + awaitingPaymentCount + paidCount + receivedCount);
        request.setAttribute("totalStringing", stringingDAO.countTicketsByStatus(DichVuDanCuoc.STATUS_STRINGING));
        request.setAttribute("totalCompleted", stringingDAO.countTicketsByStatus(DichVuDanCuoc.STATUS_COMPLETED));
        request.setAttribute("totalReturned", stringingDAO.countTicketsByStatus(DichVuDanCuoc.STATUS_RETURNED));
        
        // Cung cấp danh sách kỹ thuật viên thực tế để Admin phân công
        com.javaweb.dao.UserDAO userDAO = new com.javaweb.dao.UserDAO();
        request.setAttribute("technicians", userDAO.getTechnicians());
        request.setAttribute("csrfToken", com.javaweb.utils.CSRFUtils.getToken(session));
        request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_stringing")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
        if (currentUser == null || !currentUser.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        if ("create".equalsIgnoreCase(action)) {
            try {
                String customerName = request.getParameter("tenKhachHang");
                String phone = request.getParameter("soDienThoai");
                String racket = request.getParameter("tenVot");
                String stringType = request.getParameter("loaiCuoc");
                BigDecimal tensionKg = new BigDecimal(request.getParameter("soKyCangKg"));
                String pattern = request.getParameter("kieuDan");
                String technician = request.getParameter("kyThuatVien");
                BigDecimal stringCost = new BigDecimal(request.getParameter("giaCuoc"));
                BigDecimal laborFee = new BigDecimal(request.getParameter("tienCong"));

                DichVuDanCuoc ticket = new DichVuDanCuoc(0, 0, customerName, phone, racket, stringType, tensionKg, pattern, technician, stringCost, laborFee);
                ticket.setGhiChu(request.getParameter("ghiChu"));
                stringingDAO.createTicket(ticket);
                session.setAttribute("successMessage", "Tạo phiếu đan vợt thành công cho khách hàng: " + customerName);
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Lỗi tạo phiếu đan vợt: " + e.getMessage());
            }
        } else if ("submitQuote".equalsIgnoreCase(action) || "baoGia".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                BigDecimal giaCuoc = new BigDecimal(request.getParameter("giaCuoc"));
                BigDecimal tienCong = new BigDecimal(request.getParameter("tienCong"));
                String ghiChu = request.getParameter("ghiChu");

                stringingDAO.submitQuote(id, giaCuoc, tienCong, ghiChu);
                DichVuDanCuoc t = stringingDAO.getTicketById(id);
                if (t != null && t.getMaKhachHang() > 0) {
                    ThongBao tb = new ThongBao();
                    tb.setMaNguoiDung(t.getMaKhachHang());
                    tb.setLoaiThongBao("STRINGING_QUOTE");
                    tb.setTieuDe("🏸 Báo giá đan vợt phiếu #DV-" + id + ": " + String.format("%,.0f đồng", t.getTongChiPhi().doubleValue()));
                    tb.setNoiDung("Admin đã xem xét tình trạng vợt (" + t.getTenVot() + ") và báo giá: " + String.format("%,.0f đồng", t.getTongChiPhi().doubleValue()) + ". Vui lòng vào Tiến Độ Đan Vợt để thanh toán trực tiếp.");
                    tb.setLienKet(request.getContextPath() + "/customer/command-center");
                    thongBaoDAO.insertNotification(tb);
                }
                session.setAttribute("successMessage", "Đã gửi báo giá thành công cho khách hàng (Phiếu #DV-" + id + ")");
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Lỗi gửi báo giá: " + e.getMessage());
            }
        } else if ("confirmPayment".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                stringingDAO.payTicket(id, "Admin xác nhận thu tiền mặt / chuyển khoản");
                DichVuDanCuoc t = stringingDAO.getTicketById(id);
                if (t != null && t.getMaKhachHang() > 0) {
                    ThongBao tb = new ThongBao();
                    tb.setMaNguoiDung(t.getMaKhachHang());
                    tb.setLoaiThongBao("PAYMENT_SUCCESS");
                    tb.setTieuDe("✅ Thanh toán đan vợt #DV-" + id + " thành công!");
                    tb.setNoiDung("Shop đã nhận được thanh toán cho phiếu đan vợt #DV-" + id + ". Kỹ thuật viên sẽ tiến hành đan cước ngay.");
                    tb.setLienKet(request.getContextPath() + "/customer/command-center");
                    thongBaoDAO.insertNotification(tb);
                }
                session.setAttribute("successMessage", "Đã xác nhận thanh toán thành công cho phiếu #DV-" + id);
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Lỗi xác nhận thanh toán: " + e.getMessage());
            }
        } else if ("updateStatus".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String newStatus = request.getParameter("trangThai");
                stringingDAO.updateTicketStatus(id, newStatus);
                DichVuDanCuoc t = stringingDAO.getTicketById(id);
                if (t != null && t.getMaKhachHang() > 0) {
                    ThongBao tb = new ThongBao();
                    tb.setMaNguoiDung(t.getMaKhachHang());
                    tb.setLoaiThongBao("STRINGING_UPDATE");
                    String statusText = "DANG_DAN".equals(newStatus) ? "Đang được kỹ thuật viên căng trên máy" :
                                        ("HOAN_THANH".equals(newStatus) ? "Đã đan xong hoàn tất, sẵn sàng trả khách" :
                                        ("DA_TRA_KHACH".equals(newStatus) ? "Đã bàn giao vợt cho khách" : newStatus));
                    tb.setTieuDe("🏸 Cập nhật tiến độ đan vợt #DV-" + id + ": " + statusText);
                    tb.setNoiDung("Vợt " + t.getTenVot() + " của bạn hiện đang ở trạng thái: " + statusText + ".");
                    tb.setLienKet(request.getContextPath() + "/customer/command-center");
                    thongBaoDAO.insertNotification(tb);
                }
                session.setAttribute("successMessage", "Cập nhật trạng thái phiếu đan #" + id + " thành: " + newStatus);
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Lỗi cập nhật trạng thái phiếu: " + e.getMessage());
            }
        } else if ("assignTechnician".equalsIgnoreCase(action) || "assignTech".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String technician = request.getParameter("kyThuatVien");
                stringingDAO.assignTechnician(id, technician);
                session.setAttribute("successMessage", "Admin đã phân công Kỹ thuật viên [" + technician + "] cho phiếu đan #" + id + " thành công!");
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Lỗi phân công kỹ thuật viên: " + e.getMessage());
            }
        } else if ("delete".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                stringingDAO.deleteTicket(id);
                session.setAttribute("successMessage", "Đã xóa phiếu đan #" + id + " thành công!");
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Lỗi xóa phiếu đan: " + e.getMessage());
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/stringing");
    }
}
