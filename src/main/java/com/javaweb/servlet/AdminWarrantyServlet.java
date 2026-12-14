package com.javaweb.servlet;

import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.dao.LogHeThongDAO;
import com.javaweb.dao.ThongBaoDAO;
import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.ThongBao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Timestamp;
import java.util.List;

@WebServlet(name = "AdminWarrantyServlet", urlPatterns = {"/admin/warranty", "/admin/warranty/", "/admin/warranties", "/admin/baohanh"})
public class AdminWarrantyServlet extends HttpServlet {
    private final BaoHanhSanPhamDAO warrantyDAO = new BaoHanhSanPhamDAO();
    private final ThongBaoDAO thongBaoDAO = new ThongBaoDAO();
    private final LogHeThongDAO logDAO = new LogHeThongDAO();
    private final com.javaweb.dao.OrderDAO orderDAO = new com.javaweb.dao.OrderDAO();
    private final com.javaweb.dao.UserDAO userDAO = new com.javaweb.dao.UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
        if (currentUser == null || !currentUser.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String searchSerial = request.getParameter("serial");
        String searchKeyword = request.getParameter("keyword");
        String query = (searchKeyword != null && !searchKeyword.trim().isEmpty())
                ? searchKeyword.trim()
                : (searchSerial != null ? searchSerial.trim() : null);

        List<BaoHanhSanPham> warranties;
        if (query != null && !query.isEmpty()) {
            warranties = warrantyDAO.searchWarranties(query);
            request.setAttribute("searchedSerial", query);
            request.setAttribute("searchKeyword", query);
        } else {
            warranties = warrantyDAO.getAllWarranties();
        }

        // Gom nhóm hồ sơ bảo hành theo từng Đơn Hàng (Order-centric grouping)
        java.util.Map<Integer, java.util.List<BaoHanhSanPham>> orderWarrantiesMap = new java.util.LinkedHashMap<>();
        if (warranties != null) {
            for (BaoHanhSanPham w : warranties) {
                int ordId = w.getMaDonHang();
                orderWarrantiesMap.computeIfAbsent(ordId, k -> new java.util.ArrayList<>()).add(w);
            }
        }

        java.util.List<com.javaweb.model.DonHang> allOrders = orderDAO.getAllOrders();
        java.util.Map<Integer, com.javaweb.model.DonHang> orderMap = new java.util.HashMap<>();
        if (allOrders != null) {
            for (com.javaweb.model.DonHang o : allOrders) {
                orderMap.put(o.getMaDonHang(), o);
            }
        }

        java.util.List<NguoiDung> allUsers = userDAO.getAllUsers();
        java.util.Map<Integer, NguoiDung> userMap = new java.util.HashMap<>();
        if (allUsers != null) {
            for (NguoiDung u : allUsers) {
                userMap.put(u.getMaNguoiDung(), u);
            }
        }

        request.setAttribute("warranties", warranties);
        request.setAttribute("orderWarrantiesMap", orderWarrantiesMap);
        request.setAttribute("orderMap", orderMap);
        request.setAttribute("userMap", userMap);
        request.setAttribute("uniqueOrdersCount", orderWarrantiesMap.size());
        request.setAttribute("activeCount", warrantyDAO.countWarrantiesByStatus(BaoHanhSanPham.STATUS_ACTIVE));
        request.setAttribute("processingCount", warrantyDAO.countWarrantiesByStatus(BaoHanhSanPham.STATUS_PROCESSING));
        request.setAttribute("rejectedCount", warrantyDAO.countWarrantiesByStatus(BaoHanhSanPham.STATUS_REJECTED));
        request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "manage_warranty")).forward(request, response);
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
                String serial = request.getParameter("serialVot");
                int orderId = Integer.parseInt(request.getParameter("maDonHang"));
                int customerId = Integer.parseInt(request.getParameter("maKhachHang"));
                int productId = Integer.parseInt(request.getParameter("maSanPham"));
                String productName = request.getParameter("tenSanPham");
                int months = Integer.parseInt(request.getParameter("thoiHanThang"));

                BaoHanhSanPham w = new BaoHanhSanPham(0, serial, orderId, customerId, productId, productName, months);
                warrantyDAO.createWarranty(w);
                session.setAttribute("successMessage", "Kích hoạt bảo hành điện tử thành công: " + serial);
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Lỗi tạo bảo hành: " + e.getMessage());
            }
        } else if ("assess".equalsIgnoreCase(action) || "technicianUpdate".equalsIgnoreCase(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String newStatus = request.getParameter("trangThai");
                String assessment = request.getParameter("ketQuaThamDinh");
                String ngayHenTraStr = request.getParameter("ngayHenTra");

                Timestamp ngayHenTraTs = null;
                if (ngayHenTraStr != null && !ngayHenTraStr.trim().isEmpty()) {
                    try {
                        String cleanDate = ngayHenTraStr.trim();
                        if (cleanDate.length() == 10) {
                            ngayHenTraTs = Timestamp.valueOf(cleanDate + " 17:00:00");
                        } else if (cleanDate.contains("T")) {
                            ngayHenTraTs = Timestamp.valueOf(cleanDate.replace("T", " ") + (cleanDate.length() == 16 ? ":00" : ""));
                        } else {
                            ngayHenTraTs = Timestamp.valueOf(cleanDate);
                        }
                    } catch (Exception ignored) {
                    }
                }

                warrantyDAO.updateWarrantyStatus(id, newStatus, assessment, ngayHenTraTs);
                BaoHanhSanPham w = warrantyDAO.getWarrantyById(id);

                if (w != null) {
                    String henTraText = (w.getNgayHenTra() != null)
                            ? " | Ngày hẹn trả vợt: " + w.getNgayHenTraFormatted()
                            : "";

                    // 1. Gửi thông báo tự động cho Khách hàng
                    if (w.getMaKhachHang() > 0) {
                        ThongBao tbCustomer = new ThongBao();
                        tbCustomer.setMaNguoiDung(w.getMaKhachHang());
                        tbCustomer.setLoaiThongBao("WARRANTY");
                        tbCustomer.setLienKet(request.getContextPath() + "/order-history");

                        if (BaoHanhSanPham.STATUS_PROCESSING.equalsIgnoreCase(newStatus)) {
                            tbCustomer.setTieuDe("🛡️ Đang giám định bảo hành [" + w.getMaPhieuBaoHanh() + " - " + w.getSerialVot() + "]");
                            tbCustomer.setNoiDung("Kỹ thuật viên đang gửi hãng giám định vết nứt cho cây vợt " + w.getTenSanPham() +
                                    ". Biên bản thẩm định: " + assessment + henTraText + ". Quý khách vui lòng theo dõi thông báo tiếp theo.");
                        } else if (BaoHanhSanPham.STATUS_ACTIVE.equalsIgnoreCase(newStatus) || "DUOC_BAO_HANH".equalsIgnoreCase(newStatus)) {
                            tbCustomer.setTieuDe("🎉 Chấp nhận bảo hành đổi vợt mới [" + w.getMaPhieuBaoHanh() + "]");
                            tbCustomer.setNoiDung("Hồ sơ bảo hành của quý khách đã được chấp thuận đổi vợt mới chính hãng! " +
                                    "Kết luận giám định: " + assessment + henTraText + ". Kính mời quý khách ghé shop nhận lại vợt.");
                        } else if (BaoHanhSanPham.STATUS_REJECTED.equalsIgnoreCase(newStatus) || "TU_CHOI_BAO_HANH".equalsIgnoreCase(newStatus)) {
                            tbCustomer.setTieuDe("⚠️ Kết quả thẩm định: Từ chối bảo hành [" + w.getMaPhieuBaoHanh() + "]");
                            tbCustomer.setNoiDung("Cây vợt " + w.getTenSanPham() + " (Serial: " + w.getSerialVot() + ") bị từ chối bảo hành do va chạm cạch vợt/ngoại lực. " +
                                    "Biên bản kỹ thuật: " + assessment + henTraText + ". Quý khách có thể ghé shop nhận lại sản phẩm.");
                        } else {
                            tbCustomer.setTieuDe("🛡️ Cập nhật hồ sơ bảo hành [" + w.getMaPhieuBaoHanh() + "]");
                            tbCustomer.setNoiDung("Trạng thái mới: " + w.getTrangThaiDienGiai() + ". Kết luận: " + assessment + henTraText);
                        }
                        thongBaoDAO.insertNotification(tbCustomer);
                    }

                    // 2. Gửi thông báo cho Admin
                    ThongBao tbAdmin = new ThongBao();
                    tbAdmin.setMaNguoiDung(1);
                    tbAdmin.setLoaiThongBao("ADMIN_ALERT");
                    tbAdmin.setTieuDe("🛡️ Thẩm định bảo hành [" + w.getMaPhieuBaoHanh() + "] ➔ " + newStatus);
                    tbAdmin.setNoiDung("KTV/Admin đã cập nhật hồ sơ " + w.getMaPhieuBaoHanh() + " (" + w.getSerialVot() + " - " + w.getTenSanPham() + "). " +
                            "Kết luận: " + assessment + henTraText);
                    tbAdmin.setLienKet(request.getContextPath() + "/admin/warranty?serial=" + w.getSerialVot());
                    thongBaoDAO.insertNotification(tbAdmin);

                    // 3. Ghi log hệ thống
                    logDAO.insertLog(currentUser.getMaNguoiDung(),
                            "Thẩm định bảo hành " + w.getMaPhieuBaoHanh() + " (" + w.getSerialVot() + ") -> " + newStatus,
                            "BAO_HANH_SAN_PHAM");

                    session.setAttribute("successMessage", "Đã cập nhật tiến độ thẩm định hồ sơ " + w.getMaPhieuBaoHanh() + 
                            " (" + w.getSerialVot() + "), lưu lịch hẹn trả và tự động gửi thông báo đến Khách hàng & Admin!");
                } else {
                    session.setAttribute("successMessage", "Đã cập nhật kết quả thẩm định hồ sơ bảo hành #" + id);
                }
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Lỗi thẩm định bảo hành: " + e.getMessage());
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/warranty");
    }
}
