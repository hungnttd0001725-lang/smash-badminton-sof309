package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.DichVuDanCuocDAO;
import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.ThongBaoDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.model.DonHang;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.ThongBao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Cổng Khách Hàng Đặt Lịch Căng Cước Đan Vợt Chuyên Nghiệp (Customer Stringing Booking).
 * - Khách hàng gửi yêu cầu căng cước trực tuyến đến Admin.
 * - Hệ thống tự động tạo phiếu đan vợt (DICH_VU_DAN_CUOC) và khởi tạo khoản nợ (DON_HANG & THANH_TOAN).
 * - Chuyển tiếp ngay sang "Quản Lý Công Nợ" (/customer/debt) để khách hàng thanh toán chuyển khoản QR,
 *   sau đó Admin vào duyệt thanh toán (/admin/payments) để hoàn tất.
 * Master FRS: FR-STR-01 -> FR-STR-15
 */
@WebServlet(name = "CustomerStringingServlet", urlPatterns = {"/stringing/booking", "/stringing/booking/", "/stringing", "/dancuoc"})
public class CustomerStringingServlet extends HttpServlet {
    private static final Logger LOGGER = Logger.getLogger(CustomerStringingServlet.class.getName());

    private final DichVuDanCuocDAO stringingDAO = new DichVuDanCuocDAO();
    private final OrderDAO orderDAO = new OrderDAO();
    private final ThongBaoDAO thongBaoDAO = new ThongBaoDAO();
    private final com.javaweb.dao.ProductDAO productDAO = new com.javaweb.dao.ProductDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");
        request.setAttribute("currentUser", user);
        request.setAttribute("csrfToken", com.javaweb.utils.CSRFUtils.getToken(session));
        
        // Cung cấp danh sách các sản phẩm vợt trong hệ thống để khách hàng chọn trực tiếp
        try {
            List<com.javaweb.model.SanPham> shopRackets = productDAO.getAllProducts().stream()
                    .filter(p -> p.getMaDanhMuc() == 1 || (p.getTenSanPham() != null && p.getTenSanPham().toLowerCase().contains("vợt")))
                    .toList();
            request.setAttribute("shopRackets", shopRackets);
        } catch (Exception ex) {
            LOGGER.log(Level.FINE, "Error fetching shop rackets: " + ex.getMessage());
        }

        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "stringing_booking")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");

        // Bắt buộc đăng nhập để liên kết công nợ vào tài khoản khách hàng
        if (user == null) {
            session.setAttribute("errorMessage", "Quý khách vui lòng đăng nhập tài khoản để đặt lịch căng cước và quản lý thanh toán!");
            response.sendRedirect(request.getContextPath() + "/login?redirect=" + request.getContextPath() + "/stringing/booking");
            return;
        }

        // Xử lý thanh toán trực tiếp từ trang Tiến Độ Đan Vợt (Customer Command Center)
        String action = request.getParameter("action");
        if ("payDirect".equalsIgnoreCase(action)) {
            try {
                int ticketId = Integer.parseInt(request.getParameter("id"));
                String paymentMethod = request.getParameter("phuongThucThanhToan");
                if (paymentMethod == null || paymentMethod.trim().isEmpty()) {
                    paymentMethod = "Chuyển khoản QR trực tuyến";
                }
                stringingDAO.payTicket(ticketId, paymentMethod);
                DichVuDanCuoc t = stringingDAO.getTicketById(ticketId);
                String ticketCode = (t != null && t.getMaPhieuHienThi() != null) ? t.getMaPhieuHienThi() : ("#DV-" + ticketId);

                // Gửi thông báo đến toàn bộ Admin
                List<NguoiDung> adminList = userDAO.getAdminUsers();
                for (NguoiDung admin : adminList) {
                    ThongBao adminTb = new ThongBao();
                    adminTb.setMaNguoiDung(admin.getMaNguoiDung());
                    adminTb.setLoaiThongBao("STRINGING_PAID");
                    adminTb.setTieuDe("🏸 Khách hàng đã thanh toán phiếu đan " + ticketCode);
                    adminTb.setNoiDung("Khách hàng " + user.getHoTen() + " đã thanh toán phiếu đan " + ticketCode + " (" + paymentMethod + "). Kỹ thuật viên có thể tiến hành đan vợt ngay.");
                    adminTb.setLienKet(request.getContextPath() + "/admin/stringing");
                    thongBaoDAO.insertNotification(adminTb);
                }

                session.setAttribute("toastMessage", "Thanh toán trực tiếp thành công cho phiếu " + ticketCode + "! Xưởng sẽ tiến hành căng cước ngay.");
                response.sendRedirect(request.getContextPath() + "/customer/command-center");
                return;
            } catch (Exception exPay) {
                session.setAttribute("errorMessage", "Lỗi thanh toán trực tiếp: " + exPay.getMessage());
                response.sendRedirect(request.getContextPath() + "/customer/command-center");
                return;
            }
        }

        try {
            String customerName = request.getParameter("tenKhachHang");
            String phone = request.getParameter("soDienThoai");
            String racket = request.getParameter("tenVot");
            String maSanPhamStr = request.getParameter("maSanPham");
            int maSanPham = 0;
            if (maSanPhamStr != null && !maSanPhamStr.trim().isEmpty()) {
                try {
                    maSanPham = Integer.parseInt(maSanPhamStr.trim());
                    if (racket == null || racket.trim().isEmpty()) {
                        com.javaweb.model.SanPham sp = productDAO.getProductById(maSanPham);
                        if (sp != null) racket = sp.getTenSanPham();
                    }
                } catch (Exception ignored) {}
            }
            String stringType = request.getParameter("loaiCuoc");
            String tensionStr = request.getParameter("soKyCangKg");
            String pattern = request.getParameter("kieuDan");
            String notes = request.getParameter("ghiChu");

            if (customerName == null || customerName.trim().isEmpty() ||
                phone == null || phone.trim().isEmpty() ||
                racket == null || racket.trim().isEmpty()) {
                session.setAttribute("errorMessage", "Vui lòng nhập đầy đủ họ tên, số điện thoại và tên cây vợt!");
                response.sendRedirect(request.getContextPath() + "/stringing/booking");
                return;
            }

            BigDecimal tensionKg = com.javaweb.utils.ValidationUtils.parseBigDecimalSafe(tensionStr, new BigDecimal("10.5"));
            if (tensionKg.compareTo(new BigDecimal("8.0")) < 0 || tensionKg.compareTo(new BigDecimal("14.0")) > 0) {
                tensionKg = new BigDecimal("10.5");
                session.setAttribute("warningMessage", "Mức căng yêu cầu nằm ngoài phạm vi an toàn kỹ thuật (8.0kg - 14.0kg). Hệ thống đã tự động cân chỉnh về mức tiêu chuẩn 10.5kg.");
            }

            // Tính giá cước chính xác theo từng loại cước
            BigDecimal stringCost = new BigDecimal("120000"); // Giá mặc định Yonex BG65
            if (stringType != null) {
                if (stringType.contains("Aerosonic")) stringCost = new BigDecimal("200000");
                else if (stringType.contains("Exbolt")) stringCost = new BigDecimal("190000");
                else if (stringType.contains("BG80 Power")) stringCost = new BigDecimal("180000");
                else if (stringType.contains("BG80") || stringType.contains("BG66")) stringCost = new BigDecimal("170000");
                else if (stringType.contains("Nanogy 95")) stringCost = new BigDecimal("160000");
                else if (stringType.contains("Lining No.1")) stringCost = new BigDecimal("150000");
                else if (stringType.contains("VBS 66") || stringType.contains("Victor")) stringCost = new BigDecimal("140000");
                else if (stringType.contains("BG65Ti")) stringCost = new BigDecimal("130000");
                else if (stringType.contains("BG65")) stringCost = new BigDecimal("120000");
            }
            BigDecimal laborFee = new BigDecimal("30000"); // Tiền công căng cước máy điện tử Yonex Precision
            BigDecimal totalFee = stringCost.add(laborFee);

            int customerId = user.getMaNguoiDung();
            DichVuDanCuoc ticket = new DichVuDanCuoc(0, customerId, customerName.trim(), phone.trim(), racket.trim(), stringType, tensionKg, pattern, "Chờ KTV nhận đan", stringCost, laborFee);
            ticket.setMaSanPham(maSanPham);
            ticket.setGhiChu(notes != null ? notes.trim() : "");
            // Khởi tạo trạng thái Chờ Admin Xem Xét Sản Phẩm & Báo Giá
            ticket.setTrangThai(DichVuDanCuoc.STATUS_AWAITING_QUOTE);

            // 1. Lưu phiếu dịch vụ căng cước
            stringingDAO.createTicket(ticket);
            int ticketId = ticket.getMaPhieuDan();

            // 2. Khởi tạo đơn hàng công nợ (DON_HANG & THANH_TOAN) để dự phòng đối soát
            DonHang serviceOrder = new DonHang();
            serviceOrder.setMaNguoiDung(customerId);
            serviceOrder.setTongTien(totalFee);
            serviceOrder.setDiaChiGiaoHang("Nhận vợt tại Xưởng Căng Cước SMASH (BadmintonShop)");
            serviceOrder.setSoDienThoaiNhan(phone.trim());
            serviceOrder.setGhiChu("Phiếu căng cước #DV-" + ticketId + " (" + racket.trim() + " - " + stringType + " - " + tensionKg + "kg - " + pattern + ")");
            serviceOrder.setPhuongThucThanhToan("Chuyển khoản QR");
            serviceOrder.setTrangThaiThanhToan("Chưa thanh toán");
            serviceOrder.setTrangThaiDonHang("Chờ xử lý");

            orderDAO.createStringingOrder(serviceOrder);

            // 3. Gửi thông báo đến toàn bộ Admin để kiểm tra sản phẩm và báo giá tiền về cho khách
            try {
                List<NguoiDung> adminList = userDAO.getAdminUsers();
                for (NguoiDung admin : adminList) {
                    ThongBao adminTb = new ThongBao();
                    adminTb.setMaNguoiDung(admin.getMaNguoiDung());
                    adminTb.setLoaiThongBao("STRINGING_NEW");
                    adminTb.setTieuDe("🏸 Yêu cầu đan vợt mới #DV-" + ticketId + " từ " + customerName.trim());
                    adminTb.setNoiDung("Khách hàng " + customerName.trim() + " (SĐT: " + phone.trim() + ") vừa gửi yêu cầu đan vợt " + racket.trim() +
                            " (Cước: " + stringType + ", Mức căng: " + tensionKg + "kg). Vui lòng xem xét tình hình sản phẩm và báo giá tiền về hệ thống cho khách.");
                    adminTb.setLienKet(request.getContextPath() + "/admin/stringing");
                    thongBaoDAO.insertNotification(adminTb);
                }
            } catch (Exception exAdmin) {
                LOGGER.log(Level.WARNING, "Lỗi gửi thông báo Admin đặt lịch đan cước: " + exAdmin.getMessage());
            }

            // 4. Gửi thông báo đến tài khoản Khách hàng
            try {
                ThongBao custTb = new ThongBao();
                custTb.setMaNguoiDung(customerId);
                custTb.setLoaiThongBao("STRINGING_WAIT_QUOTE");
                custTb.setTieuDe("🏸 Đã gửi yêu cầu đan vợt #DV-" + ticketId + " đến Admin!");
                custTb.setNoiDung("Yêu cầu đan vợt " + racket.trim() + " đã được chuyển đến Trung Tâm Vận Hành. " +
                        "Admin đang kiểm tra tình trạng sản phẩm để báo giá tiền về hệ thống. " +
                        "Sau khi nhận được báo giá, Quý khách sẽ thực hiện thanh toán trực tiếp để tiến hành đan vợt ngay.");
                custTb.setLienKet(request.getContextPath() + "/customer/command-center");
                thongBaoDAO.insertNotification(custTb);
            } catch (Exception exCust) {
                LOGGER.log(Level.WARNING, "Lỗi gửi thông báo Khách hàng: " + exCust.getMessage());
            }

            session.setAttribute("successMessage", "Gửi yêu cầu đan vợt thành công! Admin đang xem xét tình hình sản phẩm để báo giá tiền cho bạn.");
            response.sendRedirect(request.getContextPath() + "/customer/command-center");
            return;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi gửi yêu cầu căng cước: " + e.getMessage(), e);
            session.setAttribute("errorMessage", "Lỗi gửi yêu cầu căng cước: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/stringing/booking");
        }
    }
}
