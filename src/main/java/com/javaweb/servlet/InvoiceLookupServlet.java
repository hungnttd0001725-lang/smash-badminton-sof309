package com.javaweb.servlet;

import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.HoaDonDAO;
import com.javaweb.dao.OrderDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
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
import java.math.RoundingMode;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/**
 * Portal tra cứu Hóa Đơn Bán Hàng Điện Tử & Tra Cứu Mã Số Thuế (Customer Tax 360).
 * - Tra cứu theo Mã tra cứu hóa đơn (Code)
 * - Tra cứu theo Mã Số Thuế (MST): Khách hàng phải cung cấp MST cho tài khoản mới xem được thông tin thuế và hóa đơn.
 * - BẢO MẬT & CHỐNG IDOR: Enforce quyền truy cập theo tài khoản.
 */
@WebServlet(name = "InvoiceLookupServlet", urlPatterns = {"/invoice/lookup", "/invoice/lookup/", "/invoices/lookup", "/tracuuhoadon"})
public class InvoiceLookupServlet extends HttpServlet {
    private final HoaDonDAO hoaDonDAO = new HoaDonDAO();
    private final OrderDAO orderDAO = new OrderDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String code = request.getParameter("code");
        String type = request.getParameter("type");
        String mstParam = request.getParameter("mst");

        HttpSession session = request.getSession(false);
        NguoiDung currentUser = (session != null) ? (NguoiDung) session.getAttribute("user") : null;

        // 1. Luồng tra cứu theo Mã Số Thuế (MST)
        if ("mst".equalsIgnoreCase(type) || (mstParam != null && !mstParam.trim().isEmpty())) {
            request.setAttribute("activeTab", "mst");

            if (currentUser == null) {
                // Khách hàng chưa đăng nhập -> yêu cầu đăng nhập
                String returnUrl = request.getContextPath() + "/invoice/lookup?type=mst"
                        + (mstParam != null ? "&mst=" + URLEncoder.encode(mstParam.trim(), StandardCharsets.UTF_8) : "");
                response.sendRedirect(request.getContextPath() + "/login?message=login_required&returnUrl=" + URLEncoder.encode(returnUrl, StandardCharsets.UTF_8));
                return;
            }

            // Luôn đồng bộ dữ liệu hồ sơ mới nhất từ CSDL
            NguoiDung freshUser = userDAO.findById(currentUser.getMaNguoiDung());
            if (freshUser != null) {
                currentUser = freshUser;
                session.setAttribute("user", freshUser);
            }

            boolean isAdmin = currentUser.isAdmin() || "Admin".equalsIgnoreCase(currentUser.getVaiTro());

            // Quy định nghiệp vụ: Tài khoản PHẢI cung cấp MST cho trang web mới có thể xem được MST (Admin được miễn trừ)
            String userMst = currentUser.getMaSoThue();
            String userCccd = currentUser.getCccd() != null ? currentUser.getCccd().trim() : "";
            if (userMst == null || userMst.trim().isEmpty()) {
                if (!userCccd.isEmpty()) {
                    userMst = userCccd;
                    currentUser.setMaSoThue(userMst);
                }
            }

            if (!isAdmin && (userMst == null || userMst.trim().isEmpty())) {
                request.setAttribute("needMstUpdate", true);
                request.setAttribute("errorMessageMst", "Tài khoản của bạn chưa cung cấp Mã Số Thuế cho hệ thống. Vui lòng cập nhật Mã Số Thuế trong phần Quản lý hồ sơ để có thể xem thông tin thuế và hóa đơn điện tử.");
            } else {
                userMst = (userMst != null) ? userMst.trim() : "";

                // Tự động gắn MST tài khoản vào URL khi khách hàng truy cập cổng /invoice/lookup?type=mst
                if (!isAdmin && (mstParam == null || mstParam.trim().isEmpty()) && !userMst.isEmpty()) {
                    response.sendRedirect(request.getContextPath() + "/invoice/lookup?type=mst&mst=" + URLEncoder.encode(userMst, StandardCharsets.UTF_8));
                    return;
                }

                String searchMst = (mstParam != null && !mstParam.trim().isEmpty()) ? mstParam.trim() : (userMst.isEmpty() ? "0318999888" : userMst);

                // Nếu khách hàng tra cứu theo CCCD (cũng là MST cá nhân hợp pháp) thì chấp nhận hợp lệ
                if (!isAdmin && !userCccd.isEmpty() && searchMst.equalsIgnoreCase(userCccd)) {
                    userMst = searchMst;
                }

                // Chống IDOR: Khách hàng chỉ được phép tra cứu MST của chính mình, không được soi MST của người khác
                if (!isAdmin && !searchMst.equalsIgnoreCase(userMst)) {
                    request.setAttribute("errorMessageMst", "Mã Số Thuế [" + searchMst + "] không thuộc tài khoản của bạn. Vì lý do bảo mật, bạn chỉ được phép tra cứu Mã Số Thuế đã đăng ký trên hồ sơ của mình.");
                    request.setAttribute("customerMst", searchMst);
                    request.setAttribute("userOwnMst", userMst);
                } else {
                    List<HoaDon> mstInvoices = hoaDonDAO.getHoaDonsByMaSoThue(searchMst);
                    request.setAttribute("mstInvoices", mstInvoices);
                    request.setAttribute("customerMst", searchMst);
                    request.setAttribute("isMstLookup", true);

                    // Tra cứu chủ sở hữu MST để hiển thị đúng hồ sơ khách hàng.
                    // 3 lớp fallback để đảm bảo luôn hiển thị đúng thông tin khách hàng:
                    NguoiDung mstOwner = null;

                    // Layer 1: Tìm trực tiếp theo cột MaSoThue trong bảng NGUOI_DUNG
                    // (chỉ áp dụng khi admin tra cứu MST khác hoặc khách tra MST khác mình)
                    if (isAdmin || !searchMst.equalsIgnoreCase(userMst)) {
                        mstOwner = userDAO.findByMaSoThue(searchMst);
                    }

                    // Layer 2: MST chỉ tồn tại trong snapshot hóa đơn (chưa cập nhật NGUOI_DUNG.MaSoThue)
                    // -> Lấy MaNguoiDung từ hóa đơn đầu tiên tìm được, rồi lookup user theo ID
                    if (mstOwner == null && !mstInvoices.isEmpty()) {
                        for (HoaDon hd : mstInvoices) {
                            if (hd.getMaNguoiDung() > 0) {
                                NguoiDung candidate = userDAO.findById(hd.getMaNguoiDung());
                                if (candidate != null) {
                                    mstOwner = candidate;
                                    break;
                                }
                            }
                        }
                    }

                    // Layer 3 (Final fallback): không tìm được -> dùng currentUser
                    if (mstOwner == null) {
                        mstOwner = currentUser;
                    }
                    request.setAttribute("mstOwner", mstOwner);

                    // Tổng hợp tài chính theo hóa đơn MST
                    BigDecimal tongTienMst = BigDecimal.ZERO;
                    int hopLeCount = 0;
                    List<HoaDonChiTiet> mstInvoiceItems = new ArrayList<>();
                    if (mstInvoices != null) {
                        for (HoaDon h : mstInvoices) {
                            boolean isHuy = h.getTrangThai() != null && (h.getTrangThai().toLowerCase().contains("hủy") || h.getTrangThai().toLowerCase().contains("huy"));
                            if (!isHuy && h.getTongThanhToan() != null) {
                                tongTienMst = tongTienMst.add(h.getTongThanhToan());
                                hopLeCount++;
                            }
                            List<HoaDonChiTiet> details = hoaDonDAO.getChiTietHoaDon(h.getMaHoaDon());
                            if (details != null && !details.isEmpty()) {
                                int discountPct = 0;
                                if (h.getTienGiam() != null && h.getTongTienHang() != null && h.getTongTienHang().compareTo(BigDecimal.ZERO) > 0 && h.getTienGiam().compareTo(BigDecimal.ZERO) > 0) {
                                    discountPct = h.getTienGiam().multiply(BigDecimal.valueOf(100)).divide(h.getTongTienHang(), 0, RoundingMode.HALF_UP).intValue();
                                }
                                for (HoaDonChiTiet dt : details) {
                                    dt.setPhanTramGiam(discountPct);
                                }
                                h.setChiTietList(details);
                                mstInvoiceItems.addAll(details);
                            }
                        }
                        if (!mstInvoices.isEmpty()) {
                            request.setAttribute("hoaDon", mstInvoices.get(0));
                        }
                    }
                    request.setAttribute("tongTienMst", tongTienMst);
                    request.setAttribute("mstHopLeCount", hopLeCount);

                    // Tổng hợp toàn bộ đóng góp mua hàng: dùng mstOwner thay vì currentUser
                    // để đảm bảo data đơn hàng gắn đúng khách hàng sở hữu MST
                    List<DonHang> customerOrders = orderDAO.getOrdersByUserId(mstOwner.getMaNguoiDung());
                    BigDecimal tongDongGopWebsite = BigDecimal.ZERO;
                    int donThanhCong = 0;
                    List<ChiTietDonHang> customerOrderItems = new ArrayList<>();
                    if (customerOrders != null) {
                        for (DonHang d : customerOrders) {
                            boolean isHuy = d.getTrangThaiDonHang() != null &&
                                    (d.getTrangThaiDonHang().contains("hủy") || d.getTrangThaiDonHang().contains("Cancelled"));
                            if (!isHuy && d.getTongTien() != null) {
                                tongDongGopWebsite = tongDongGopWebsite.add(d.getTongTien());
                                donThanhCong++;
                            }
                            List<ChiTietDonHang> details = orderDAO.getOrderDetails(d.getMaDonHang());
                            if (details != null && !details.isEmpty()) {
                                BigDecimal orderItemSum = BigDecimal.ZERO;
                                for (ChiTietDonHang ctdh : details) {
                                    if (ctdh.getGiaBan() != null) {
                                        orderItemSum = orderItemSum.add(ctdh.getGiaBan().multiply(BigDecimal.valueOf(ctdh.getSoLuong())));
                                    }
                                }
                                int discountPct = 0;
                                if (d.getTongTien() != null && orderItemSum.compareTo(BigDecimal.ZERO) > 0 && d.getTongTien().compareTo(orderItemSum) < 0) {
                                    BigDecimal diff = orderItemSum.subtract(d.getTongTien());
                                    discountPct = diff.multiply(BigDecimal.valueOf(100)).divide(orderItemSum, 0, RoundingMode.HALF_UP).intValue();
                                }
                                for (ChiTietDonHang ctdh : details) {
                                    ctdh.setPhanTramGiam(discountPct);
                                }
                                customerOrderItems.addAll(details);
                            }
                        }
                    }
                    request.setAttribute("customerOrders", customerOrders);
                    request.setAttribute("customerOrderItems", customerOrderItems);
                    request.setAttribute("tongDongGopWebsite", tongDongGopWebsite);
                    request.setAttribute("donThanhCong", donThanhCong);
                    request.setAttribute("tongDonHang", customerOrders != null ? customerOrders.size() : 0);

                    // Fallback thông minh: Đảm bảo bảng 1 và bảng 2 luôn có sản phẩm hiển thị minh bạch
                    if (mstInvoiceItems.isEmpty() && !customerOrderItems.isEmpty()) {
                        for (ChiTietDonHang ctdh : customerOrderItems) {
                            HoaDonChiTiet item = new HoaDonChiTiet();
                            item.setMaSanPham(ctdh.getMaSanPham());
                            item.setTenSanPhamSnapshot(ctdh.getTenSanPhamSnapshot());
                            item.setMaSanPhamSnapshot(ctdh.getMaSanPhamSnapshot());
                            item.setSoLuong(ctdh.getSoLuong());
                            item.setDonGia(ctdh.getDonGia());
                            item.setThanhTien(ctdh.getThanhTien());
                            item.setHinhAnh(ctdh.getHinhAnh());
                            item.setPhanTramGiam(ctdh.getPhanTramGiam());
                            mstInvoiceItems.add(item);
                        }
                        if (mstInvoices != null && !mstInvoices.isEmpty() && mstInvoices.get(0).getChiTietList().isEmpty()) {
                            mstInvoices.get(0).setChiTietList(mstInvoiceItems);
                        }
                    }
                    request.setAttribute("mstInvoiceItems", mstInvoiceItems);
                }
            }
        }
        // 2. Luồng tra cứu theo Mã Tra Cứu Hóa Đơn (Code)
        else if (code != null && !code.trim().isEmpty()) {
            request.setAttribute("activeTab", "code");
            code = code.trim();
            HoaDon hoaDon = hoaDonDAO.getHoaDonByMaTraCuu(code);

            if (hoaDon == null) {
                request.setAttribute("searchedCode", code);
                request.setAttribute("errorMessage", "Không tìm thấy hóa đơn nào khớp với mã tra cứu: " + code);
            } else {
                // Kiểm tra xác thực và phân quyền (IDOR Prevention)
                if (currentUser == null) {
                    String returnUrl = request.getContextPath() + "/invoice/lookup?code=" + URLEncoder.encode(code, StandardCharsets.UTF_8);
                    response.sendRedirect(request.getContextPath() + "/login?message=login_required&returnUrl=" + URLEncoder.encode(returnUrl, StandardCharsets.UTF_8));
                    return;
                }

                boolean isAdmin = currentUser.isAdmin() || "Admin".equalsIgnoreCase(currentUser.getVaiTro());
                if (!isAdmin && currentUser.getMaNguoiDung() != hoaDon.getMaNguoiDung()) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền xem hóa đơn này. Hóa đơn thuộc về tài khoản khách hàng khác.");
                    return;
                }

                NguoiDung invoiceCustomer = null;
                if (hoaDon.getMaNguoiDung() > 0) {
                    invoiceCustomer = userDAO.findById(hoaDon.getMaNguoiDung());
                }
                if (invoiceCustomer == null && currentUser != null && currentUser.getMaNguoiDung() == hoaDon.getMaNguoiDung()) {
                    invoiceCustomer = currentUser;
                }
                if (hoaDon.getChiTietList() != null && !hoaDon.getChiTietList().isEmpty()) {
                    int discountPct = 0;
                    if (hoaDon.getTienGiam() != null && hoaDon.getTongTienHang() != null && hoaDon.getTongTienHang().compareTo(BigDecimal.ZERO) > 0 && hoaDon.getTienGiam().compareTo(BigDecimal.ZERO) > 0) {
                        discountPct = hoaDon.getTienGiam().multiply(BigDecimal.valueOf(100)).divide(hoaDon.getTongTienHang(), 0, RoundingMode.HALF_UP).intValue();
                    }
                    for (HoaDonChiTiet dt : hoaDon.getChiTietList()) {
                        dt.setPhanTramGiam(discountPct);
                    }
                }
                request.setAttribute("invoiceCustomer", invoiceCustomer);
                request.setAttribute("hoaDon", hoaDon);
                request.setAttribute("searchedCode", code);
            }
        } else {
            request.setAttribute("activeTab", "code");
        }

        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "invoice_lookup")).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("lookupMst".equalsIgnoreCase(action)) {
            String mst = request.getParameter("lookupMst");
            if (mst != null && !mst.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/invoice/lookup?type=mst&mst=" + URLEncoder.encode(mst.trim(), StandardCharsets.UTF_8));
            } else {
                response.sendRedirect(request.getContextPath() + "/invoice/lookup?type=mst");
            }
        } else {
            String code = request.getParameter("lookupCode");
            if (code != null && !code.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/invoice/lookup?code=" + URLEncoder.encode(code.trim(), StandardCharsets.UTF_8));
            } else {
                response.sendRedirect(request.getContextPath() + "/invoice/lookup");
            }
        }
    }
}
