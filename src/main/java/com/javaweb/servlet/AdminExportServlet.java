package com.javaweb.servlet;

import com.javaweb.dao.CategoryDAO;
import com.javaweb.dao.DashboardDAO;
import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.ProductDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.DanhMuc;
import com.javaweb.model.DonHang;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.SanPham;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(name = "AdminExportServlet", urlPatterns = {"/admin/export"})
public class AdminExportServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
    private final OrderDAO orderDAO = new OrderDAO();
    private final UserDAO userDAO = new UserDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final DashboardDAO dashboardDAO = new DashboardDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung currentUser = (NguoiDung) session.getAttribute("user");
        if (currentUser == null || !"Admin".equalsIgnoreCase(currentUser.getVaiTro())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String type = request.getParameter("type");
        if (type == null || type.trim().isEmpty()) {
            type = "products";
        }

        String timestamp = new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date());

        try {
            new com.javaweb.dao.LogHeThongDAO().insertLog(currentUser.getMaNguoiDung(), "Xuất báo cáo/dữ liệu CSV loại: " + type, "XUAT_DU_LIEU");
        } catch (Exception ignored) {}

        switch (type.toLowerCase()) {
            case "orders" -> exportOrders(response, timestamp);
            case "users" -> exportUsers(response, timestamp);
            case "revenue" -> exportRevenue(response, timestamp);
            default -> exportProducts(response, timestamp);
        }
    }

    private void writeUtf8Bom(HttpServletResponse response, String filename) throws IOException {
        response.setContentType("text/csv; charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + filename + "\"");
        response.getOutputStream().write(0xEF);
        response.getOutputStream().write(0xBB);
        response.getOutputStream().write(0xBF);
    }

    private void exportProducts(HttpServletResponse response, String timestamp) throws IOException {
        writeUtf8Bom(response, "DanhSachSanPham_" + timestamp + ".csv");
        List<SanPham> list = productDAO.getAllProducts();
        List<DanhMuc> categories = categoryDAO.getAllCategories();
        Map<Integer, String> catMap = new HashMap<>();
        for (DanhMuc dm : categories) {
            catMap.put(dm.getMaDanhMuc(), dm.getTenDanhMuc());
        }

        try (PrintWriter w = new PrintWriter(response.getOutputStream(), true, StandardCharsets.UTF_8)) {
            w.println("Mã SP,Tên Sản Phẩm,Danh Mục,Giá Bán (VND),Số Lượng Tồn,Thương Hiệu,Loại Vợt,Độ Cứng,Trọng Lượng,Chất Liệu,Trạng Thái");
            for (SanPham sp : list) {
                String cat = catMap.getOrDefault(sp.getMaDanhMuc(), "Chưa phân loại");
                double gia = (sp.getGia() != null) ? sp.getGia().doubleValue() : 0.0;
                w.println(String.format("%d,\"%s\",\"%s\",%.0f,%d,\"%s\",\"%s\",\"%s\",\"%s\",\"%s\",\"%s\"",
                        sp.getMaSanPham(),
                        escapeCsv(sp.getTenSanPham()),
                        escapeCsv(cat),
                        gia,
                        sp.getSoLuongTon(),
                        escapeCsv(sp.getThuongHieu()),
                        escapeCsv(sp.getLoaiVot()),
                        escapeCsv(sp.getDoCung()),
                        escapeCsv(sp.getTrongLuong()),
                        escapeCsv(sp.getChatLieu()),
                        escapeCsv(sp.getTrangThai())
                ));
            }
        }
    }

    private void exportOrders(HttpServletResponse response, String timestamp) throws IOException {
        writeUtf8Bom(response, "DanhSachDonHang_" + timestamp + ".csv");
        List<DonHang> list = orderDAO.getAllOrders();

        try (PrintWriter w = new PrintWriter(response.getOutputStream(), true, StandardCharsets.UTF_8)) {
            w.println("Mã Đơn,Mã Khách Hàng,Tổng Tiền (VND),Trạng Thái Đơn,Trạng Thái TT,Phương Thức TT,SĐT Nhận,Địa Chỉ Giao,Ghi Chú,Ngày Đặt");
            for (DonHang dh : list) {
                String dateStr = dh.getNgayDat() != null ? dh.getNgayDat().toString() : "";
                double tongTien = (dh.getTongTien() != null) ? dh.getTongTien().doubleValue() : 0.0;
                w.println(String.format("%d,%d,%.0f,\"%s\",\"%s\",\"%s\",\"%s\",\"%s\",\"%s\",\"%s\"",
                        dh.getMaDonHang(),
                        dh.getMaNguoiDung(),
                        tongTien,
                        escapeCsv(dh.getTrangThaiDonHang()),
                        escapeCsv(dh.getTrangThaiThanhToan()),
                        escapeCsv(dh.getPhuongThucThanhToan()),
                        escapeCsv(dh.getSoDienThoaiNhan()),
                        escapeCsv(dh.getDiaChiGiaoHang()),
                        escapeCsv(dh.getGhiChu()),
                        dateStr
                ));
            }
        }
    }

    private void exportUsers(HttpServletResponse response, String timestamp) throws IOException {
        writeUtf8Bom(response, "DanhSachNguoiDung_" + timestamp + ".csv");
        List<NguoiDung> list = userDAO.getAllUsers();

        try (PrintWriter w = new PrintWriter(response.getOutputStream(), true, StandardCharsets.UTF_8)) {
            w.println("Mã User,Họ Tên,Email,Số Điện Thoại,Địa Chỉ,Vai Trò,Trạng Thái,Điểm Thưởng,Ngày Tạo");
            for (NguoiDung nd : list) {
                String dateStr = nd.getNgayTao() != null ? nd.getNgayTao().toString() : "";
                w.println(String.format("%d,\"%s\",\"%s\",\"%s\",\"%s\",\"%s\",\"%s\",%d,\"%s\"",
                        nd.getMaNguoiDung(),
                        escapeCsv(nd.getHoTen()),
                        escapeCsv(nd.getEmail()),
                        escapeCsv(nd.getSoDienThoai()),
                        escapeCsv(nd.getDiaChi()),
                        escapeCsv(nd.getVaiTro()),
                        escapeCsv(nd.getTrangThai()),
                        nd.getDiemThuong(),
                        dateStr
                ));
            }
        }
    }

    private void exportRevenue(HttpServletResponse response, String timestamp) throws IOException {
        writeUtf8Bom(response, "BaoCaoDoanhThu_" + timestamp + ".csv");
        Map<String, Object> stats = dashboardDAO.getGeneralStats();
        List<Map<String, Object>> monthly = dashboardDAO.getMonthlyRevenue();
        List<Map<String, Object>> topSelling = dashboardDAO.getTopSellingProducts();

        try (PrintWriter w = new PrintWriter(response.getOutputStream(), true, StandardCharsets.UTF_8)) {
            w.println("=== BÁO CÁO DOANH THU & CHỈ SỐ KINH DOANH ===");
            w.println("Ngày Xuất Báo Cáo," + new SimpleDateFormat("dd/MM/yyyy HH:mm:ss").format(new Date()));
            w.println();

            w.println("--- TỔNG QUAN ---");
            w.println("Chỉ Số,Giá Trị");
            w.println("Tổng Doanh Thu (VND)," + (stats.get("TongDoanhThu") != null ? stats.get("TongDoanhThu") : 0));
            w.println("Tổng Đơn Hàng," + (stats.get("TongDonHang") != null ? stats.get("TongDonHang") : 0));
            w.println("Đơn Hoàn Thành," + (stats.get("DonHoanThanh") != null ? stats.get("DonHoanThanh") : 0));
            w.println("Đơn Đã Hủy," + (stats.get("DonDaHuy") != null ? stats.get("DonDaHuy") : 0));
            w.println("Tổng Khách Hàng," + (stats.get("TongKhachHang") != null ? stats.get("TongKhachHang") : 0));
            w.println();

            w.println("--- DOANH THU THEO THÁNG ---");
            w.println("Tháng,Doanh Thu (VND)");
            for (Map<String, Object> m : monthly) {
                w.println(String.format("Tháng %s,%s", m.get("Thang"), m.get("DoanhThu")));
            }
            w.println();

            w.println("--- TOP SẢN PHẨM BÁN CHẠY ---");
            w.println("Mã SP,Tên Sản Phẩm,Giá Bán (VND),Số Lượng Đã Bán");
            for (Map<String, Object> sp : topSelling) {
                w.println(String.format("%s,\"%s\",%s,%s",
                        sp.get("MaSanPham"),
                        escapeCsv(sp.get("TenSanPham")),
                        sp.get("Gia"),
                        sp.get("TongBan")
                ));
            }
        }
    }

    private String escapeCsv(Object value) {
        if (value == null) return "";
        String str = value.toString();
        if (!str.isEmpty()) {
            char first = str.charAt(0);
            // Phòng thủ CSV Formula Injection (=, +, -, @, tab, cr)
            if (first == '=' || first == '+' || first == '-' || first == '@' || first == '\t' || first == '\r') {
                str = "'" + str;
            }
        }
        return str.replace("\"", "\"\"");
    }
}
