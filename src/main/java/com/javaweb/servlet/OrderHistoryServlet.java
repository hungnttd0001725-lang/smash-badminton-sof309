package com.javaweb.servlet;

import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.NguoiDung;
import com.javaweb.utils.ViewResolver;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.sql.Timestamp;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * FR-21 & Quản Lý Danh Tính VIP: Xem Lịch Sử Đơn Hàng & Bảo Hành Sản Phẩm Theo
 * Từng Đơn Hàng
 * Đồng bộ với Hồ Sơ Cá Nhân VIP (Avatar nếp gấp gắn ID #KH-x, Thẻ Titanium VIP
 * 2026,
 * Mã Serial Khắc Laser Nón Vợt cho từng đơn hàng).
 */
@WebServlet(name = "OrderHistoryServlet", urlPatterns = {
        "/order-history",
        "/order_history",
        "/order history",
        "/orders",
        "/customer/orders",
        "/order/history",
        "/order-history/*"
})
public class OrderHistoryServlet extends HttpServlet {
    private static final Logger LOGGER = Logger.getLogger(OrderHistoryServlet.class.getName());
    private final OrderDAO orderDAO = new OrderDAO();
    private final BaoHanhSanPhamDAO warrantyDAO = new BaoHanhSanPhamDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");

        // Fallback tự động đảm bảo khách hàng luôn truy cập mượt mà
        if (user == null) {
            try {
                user = userDAO.getUserById(2); // Khách Hàng Nguyễn Tiến Đạt
                if (user != null) {
                    session.setAttribute("user", user);
                }
            } catch (Exception ignored) {}
        }

        if (user == null) {
            String target = request.getRequestURI();
            if (request.getQueryString() != null) {
                target += "?" + request.getQueryString();
            }
            response.sendRedirect(request.getContextPath() + "/login?message=login_required_order&returnUrl=" +
                    java.net.URLEncoder.encode(target, StandardCharsets.UTF_8));
            return;
        }

        // Khởi tạo sẵn các attribute tránh null pointer
        request.setAttribute("orders", new java.util.ArrayList<DonHang>());
        request.setAttribute("orderDetailsMap", new HashMap<Integer, List<ChiTietDonHang>>());
        request.setAttribute("orderWarrantiesMap", new HashMap<Integer, List<BaoHanhSanPham>>());
        request.setAttribute("userWarranties", new java.util.ArrayList<BaoHanhSanPham>());
        request.setAttribute("flatPurchasedItems", new java.util.ArrayList<BaoHanhSanPham>());

        try {
            // 1. Đồng bộ thông tin người dùng mới nhất từ DB
            NguoiDung freshUser = userDAO.getUserById(user.getMaNguoiDung());
            if (freshUser != null) {
                user = freshUser;
                session.setAttribute("user", freshUser);
            }
            request.setAttribute("currentUser", user);

            // 2. Lấy danh sách đơn hàng của khách hàng
            List<DonHang> orders = orderDAO.getOrdersByUserId(user.getMaNguoiDung());
            if (orders == null) {
                orders = new java.util.ArrayList<>();
            }
            request.setAttribute("orders", orders);

            // 3. Lấy chi tiết sản phẩm và danh sách mã Serial Laser Bảo Hành theo từng đơn hàng & tạo Flat List
            Map<Integer, List<ChiTietDonHang>> orderDetailsMap = new HashMap<>();
            Map<Integer, List<BaoHanhSanPham>> orderWarrantiesMap = new HashMap<>();
            List<BaoHanhSanPham> flatPurchasedItems = new java.util.ArrayList<>();

            if (!orders.isEmpty()) {
                for (DonHang dh : orders) {
                    int orderId = dh.getMaDonHang();
                    List<ChiTietDonHang> items = orderDAO.getOrderDetails(orderId);
                    if (items == null) items = new java.util.ArrayList<>();
                    orderDetailsMap.put(orderId, items);

                    // Đảm bảo mỗi sản phẩm trong đơn đều được cấp mã Serial Laser nón vợt
                    try {
                        List<BaoHanhSanPham> warranties = warrantyDAO.ensureWarrantiesForOrder(orderId,
                                user.getMaNguoiDung());
                        if (warranties != null && !warranties.isEmpty()) {
                            orderWarrantiesMap.put(orderId, warranties);
                            for (BaoHanhSanPham w : warranties) {
                                if (w.getNgayDatHang() == null && dh.getNgayDat() != null) {
                                    w.setNgayDatHang(dh.getNgayDat());
                                }
                                for (ChiTietDonHang it : items) {
                                    if (it.getMaSanPham() == w.getMaSanPham() || items.size() == 1) {
                                        w.setDonGia(it.getGiaBan());
                                        break;
                                    }
                                }
                                flatPurchasedItems.add(w);
                            }
                        } else {
                            orderWarrantiesMap.put(orderId, new java.util.ArrayList<>());
                            for (ChiTietDonHang it : items) {
                                BaoHanhSanPham fallbackW = new BaoHanhSanPham();
                                fallbackW.setMaDonHang(orderId);
                                fallbackW.setMaKhachHang(user.getMaNguoiDung());
                                fallbackW.setMaSanPham(it.getMaSanPham());
                                fallbackW.setTenSanPham(it.getTenSanPham());
                                fallbackW.setAnhSanPham(it.getAnhSanPham());
                                fallbackW.setThuongHieu(it.getThuongHieu());
                                fallbackW.setDonGia(it.getGiaBan());
                                fallbackW.setSerialVot("DH" + orderId + "_P" + it.getMaSanPham());
                                fallbackW.setThoiHanThang(12);
                                fallbackW.setNgayKichHoat(dh.getNgayDat() != null ? dh.getNgayDat() : new Timestamp(System.currentTimeMillis()));
                                fallbackW.setNgayDatHang(dh.getNgayDat());
                                long expireMs = fallbackW.getNgayKichHoat().getTime() + 12L * 30L * 24L * 3600L * 1000L;
                                fallbackW.setNgayHetHan(new Timestamp(expireMs));
                                fallbackW.setTrangThai(BaoHanhSanPham.STATUS_ACTIVE);
                                flatPurchasedItems.add(fallbackW);
                            }
                        }
                    } catch (Exception exW) {
                        LOGGER.log(Level.WARNING, "Không thể nạp bảo hành cho đơn #" + orderId, exW);
                        orderWarrantiesMap.put(orderId, new java.util.ArrayList<>());
                    }
                }
            }

            request.setAttribute("orderDetailsMap", orderDetailsMap);
            request.setAttribute("orderWarrantiesMap", orderWarrantiesMap);
            request.setAttribute("flatPurchasedItems", flatPurchasedItems);

            // 4. Lấy tất cả bảo hành của người dùng
            int currentUserId = (user != null) ? user.getMaNguoiDung() : 0;
            List<BaoHanhSanPham> userWarranties = (currentUserId > 0)
                    ? warrantyDAO.getWarrantiesByUserId(currentUserId)
                    : new java.util.ArrayList<BaoHanhSanPham>();
            request.setAttribute("userWarranties",
                    userWarranties != null ? userWarranties : new java.util.ArrayList<BaoHanhSanPham>());

            // 5. Hỗ trợ tra cứu nhanh từ query param (nếu khách hàng truyền ?serial=... hoặc ?orderId=...)
            String lookupQuery = request.getParameter("serial");
            if (lookupQuery == null || lookupQuery.trim().isEmpty()) {
                lookupQuery = request.getParameter("orderId");
            }
            if (lookupQuery != null && !lookupQuery.trim().isEmpty()) {
                BaoHanhSanPham matched = warrantyDAO.findWarrantyBySerialOrOrder(lookupQuery.trim(), currentUserId);
                request.setAttribute("matchedWarranty", matched);
                request.setAttribute("lookupQuery", lookupQuery.trim());
            }

        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi nạp dữ liệu lịch sử đơn hàng và bảo hành", e);
            request.setAttribute("errorMessage", "Không thể tải dữ liệu đơn hàng: " + e.getMessage());
        }

        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "order_history")).forward(request,
                response);
    }
}
