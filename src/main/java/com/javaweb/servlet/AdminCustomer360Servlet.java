package com.javaweb.servlet;


import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.HoaDonDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.CustomerProductSummary;
import com.javaweb.model.HoaDon;
import com.javaweb.model.HoaDonChiTiet;
import com.javaweb.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Customer 360° - Admin Control Center
 * - Tra cứu chính xác hồ sơ khách hàng theo Mã Số Thuế (MST), Mã KH (ID), hoặc từ khóa.
 * - RBAC: Chỉ Admin mới có quyền truy cập. Chống IDOR, loại trừ tài khoản Admin khỏi kết quả tìm kiếm.
 * - Thống kê tài chính & đóng góp khách hàng chuẩn xác 100% bằng BigDecimal.
 * - Tổng hợp sản phẩm đã mua dựa trên snapshot bất biến trên hóa đơn, sử dụng CustomerProductSummary DTO.
 */
@WebServlet(name = "AdminCustomer360Servlet", urlPatterns = {"/admin/customer360"})
public class AdminCustomer360Servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final transient UserDAO userDAO = new UserDAO();
    private final transient HoaDonDAO hoaDonDAO = new HoaDonDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // RBAC: Chỉ Admin
        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;
        if (currentUser == null || (!currentUser.isAdmin() && !"Admin".equalsIgnoreCase(currentUser.getVaiTro()))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String keyword  = request.getParameter("keyword");
        String searchBy = request.getParameter("searchBy");
        NguoiDung customer = null;

        if (keyword != null && !keyword.trim().isEmpty()) {
            keyword = keyword.trim();

            if ("mst".equalsIgnoreCase(searchBy)) {
                // Tra cứu chính xác (Exact Match) theo Mã Số Thuế
                customer = userDAO.findByMaSoThue(keyword);
                if (customer == null) {
                    request.setAttribute("errorMsg", "Không tìm thấy khách hàng với Mã Số Thuế: " + keyword);
                } else if (!"Customer".equalsIgnoreCase(customer.getVaiTro())) {
                    customer = null;
                    request.setAttribute("errorMsg", "Không thể tra cứu thông tin tài khoản Quản trị viên.");
                }
            } else if ("id".equalsIgnoreCase(searchBy)) {
                try {
                    int id = Integer.parseInt(keyword);
                    NguoiDung u = userDAO.findById(id);
                    if (u != null && "Customer".equalsIgnoreCase(u.getVaiTro())) {
                        customer = u;
                    } else if (u == null) {
                        request.setAttribute("errorMsg", "Không tìm thấy khách hàng với mã: " + keyword);
                    } else {
                        request.setAttribute("errorMsg", "Không thể tra cứu thông tin tài khoản Quản trị viên.");
                    }
                } catch (NumberFormatException ex) {
                    request.setAttribute("errorMsg", "Mã khách hàng phải là số nguyên hợp lệ.");
                }
            } else {
                // Tìm kiếm theo tên, email, SĐT, CCCD
                List<NguoiDung> results = userDAO.getAllCustomers(keyword);
                if (results.size() == 1) {
                    customer = results.get(0);
                } else if (!results.isEmpty()) {
                    request.setAttribute("searchResults", results);
                    request.setAttribute("keyword", keyword);
                    request.setAttribute("searchBy", searchBy);
                    request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "customer_360")).forward(request, response);
                    return;
                } else {
                    request.setAttribute("errorMsg", "Không tìm thấy khách hàng với từ khóa: " + keyword);
                }
            }
        } else if (keyword != null) {
            request.setAttribute("errorMsg", "Vui lòng nhập Mã Số Thuế hoặc từ khóa tra cứu.");
        } else {
            // Khi Admin truy cập từ sidebar (keyword == null): Tự động nạp khách hàng đầu tiên để hiển thị đầy đủ 100% hồ sơ
            List<NguoiDung> defaultCustomers = userDAO.getAllCustomers(null);
            if (defaultCustomers != null && !defaultCustomers.isEmpty()) {
                customer = defaultCustomers.get(0);
            }
        }

        if (customer != null) {
            // Lấy toàn bộ hóa đơn của khách hàng này
            List<HoaDon> hoaDons = hoaDonDAO.getHoaDonsByUserId(customer.getMaNguoiDung());

            // Nếu khách hàng có MST, kiểm tra thêm xem có hóa đơn snapshot theo MST chưa liên kết ID không
            if (customer.getMaSoThue() != null && !customer.getMaSoThue().trim().isEmpty()) {
                List<HoaDon> mstInvoices = hoaDonDAO.getHoaDonsByMaSoThue(customer.getMaSoThue().trim());
                Set<Integer> existingIds = new HashSet<>();
                for (HoaDon h : hoaDons) existingIds.add(h.getMaHoaDon());
                for (HoaDon h : mstInvoices) {
                    if (!existingIds.contains(h.getMaHoaDon())) {
                        hoaDons.add(h);
                        existingIds.add(h.getMaHoaDon());
                    }
                }
            }

            // Tính toán tài chính chuẩn xác 100% bằng BigDecimal
            BigDecimal tongTienHang = BigDecimal.ZERO;
            BigDecimal tongTienGiam = BigDecimal.ZERO;
            BigDecimal tongPhiVanChuyen = BigDecimal.ZERO;
            BigDecimal tongThanhToan = BigDecimal.ZERO;

            int tongDonHopLe = 0;
            int tongDonDaHuy = 0;
            long tongSoLuongSP = 0;
            Set<Integer> orderIds = new HashSet<>();
            Timestamp ngayMuaDauTien = null;
            Timestamp ngayMuaGanNhat = null;

            // Map gộp sản phẩm trùng: Key = MaSanPhamSnapshot (hoặc TenSanPhamSnapshot)
            // Value: CustomerProductSummary DTO (đảm bảo type-safe và tương thích ngược EL entry.value[x])
            Map<String, CustomerProductSummary> sanPhamMap = new LinkedHashMap<>();

            for (HoaDon hd : hoaDons) {
                if (hd.getNgayLap() != null) {
                    if (ngayMuaDauTien == null || hd.getNgayLap().before(ngayMuaDauTien)) {
                        ngayMuaDauTien = hd.getNgayLap();
                    }
                    if (ngayMuaGanNhat == null || hd.getNgayLap().after(ngayMuaGanNhat)) {
                        ngayMuaGanNhat = hd.getNgayLap();
                    }
                }

                if (hd.getMaDonHang() > 0) {
                    orderIds.add(hd.getMaDonHang());
                }

                boolean isDaHuy = hd.getTrangThai() != null
                        && (hd.getTrangThai().toLowerCase().contains("hủy") || hd.getTrangThai().toLowerCase().contains("huy"));

                if (!isDaHuy) {
                    tongDonHopLe++;
                    tongTienHang = tongTienHang.add(hd.getTongTienHang());
                    tongTienGiam = tongTienGiam.add(hd.getTienGiam());
                    tongPhiVanChuyen = tongPhiVanChuyen.add(hd.getPhiVanChuyen());
                    tongThanhToan = tongThanhToan.add(hd.getTongThanhToan());

                    List<HoaDonChiTiet> chiTiets = hd.getChiTietList();
                    if (chiTiets != null) {
                        for (HoaDonChiTiet ct : chiTiets) {
                            tongSoLuongSP += ct.getSoLuong();

                            String key = (ct.getMaSanPhamSnapshot() != null && !ct.getMaSanPhamSnapshot().trim().isEmpty())
                                    ? ct.getMaSanPhamSnapshot().trim()
                                    : (ct.getMaSanPham() > 0 ? "SP" + ct.getMaSanPham() : (ct.getTenSanPhamSnapshot() != null ? ct.getTenSanPhamSnapshot().trim() : "N/A"));

                            String tenSp = ct.getTenSanPhamSnapshot() != null ? ct.getTenSanPhamSnapshot() : "N/A";
                            String maSp = (ct.getMaSanPhamSnapshot() != null && !ct.getMaSanPhamSnapshot().trim().isEmpty())
                                    ? ct.getMaSanPhamSnapshot()
                                    : (ct.getMaSanPham() > 0 ? "SP" + ct.getMaSanPham() : "—");
                            String dvt = "—"; // Không tự suy đoán đơn vị tính nếu DB không có

                            CustomerProductSummary existing = sanPhamMap.get(key);
                            if (existing == null) {
                                sanPhamMap.put(key, new CustomerProductSummary(
                                    maSp,
                                    tenSp,
                                    dvt,
                                    ct.getSoLuong(),
                                    ct.getDonGia(),
                                    ct.getThanhTien()
                                ));
                            } else {
                                existing.addSoLuong(ct.getSoLuong());
                                existing.addTongThanhTien(ct.getThanhTien());
                            }
                        }
                    }
                } else {
                    tongDonDaHuy++;
                }
            }

            // Sắp xếp danh sách sản phẩm tổng hợp theo số lượng đã mua giảm dần
            List<Map.Entry<String, CustomerProductSummary>> sanPhamList = new ArrayList<>(sanPhamMap.entrySet());
            sanPhamList.sort((a, b) -> Long.compare(b.getValue().getSoLuong(), a.getValue().getSoLuong()));

            request.setAttribute("customer", customer);
            request.setAttribute("hoaDons", hoaDons);
            request.setAttribute("tongTienHang", tongTienHang);
            request.setAttribute("tongTienGiam", tongTienGiam);
            request.setAttribute("tongPhiVanChuyen", tongPhiVanChuyen);
            request.setAttribute("tongThanhToan", tongThanhToan);
            request.setAttribute("tongDonHopLe", tongDonHopLe);
            request.setAttribute("tongDonDaHuy", tongDonDaHuy);
            request.setAttribute("tongSanPhamMua", tongSoLuongSP);
            request.setAttribute("tongSanPhamDistinct", sanPhamMap.size());
            request.setAttribute("tongDonHang", orderIds.size());
            request.setAttribute("tongHoaDon", hoaDons.size());
            request.setAttribute("ngayMuaDauTien", ngayMuaDauTien);
            request.setAttribute("ngayMuaGanNhat", ngayMuaGanNhat);
            request.setAttribute("sanPhamList", sanPhamList);
        }

        request.setAttribute("keyword", keyword);
        request.setAttribute("searchBy", searchBy);
        request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "customer_360")).forward(request, response);
    }
}
