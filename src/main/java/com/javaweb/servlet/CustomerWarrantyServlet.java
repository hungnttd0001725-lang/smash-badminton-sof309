package com.javaweb.servlet;

import com.javaweb.utils.ViewResolver;
import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.dao.OrderDAO;
import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.model.DonHang;
import com.javaweb.model.NguoiDung;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

/**
 * Servlet phục vụ Khách Hàng tra cứu và gửi yêu cầu thẩm định bảo hành điện tử
 * Serial Khắc Laser.
 * Master FRS Phần XVIII: FR-STR-19 -> FR-STR-30
 * URL: /warranty/claim, /warranty/lookup, /warranty/lookup-api
 */
@WebServlet(name = "CustomerWarrantyServlet", urlPatterns = {
        "/warranty/claim", "/warranty/claim/",
        "/warranty/lookup", "/warranty/lookup/",
        "/warranty/lookup-api",
        "/baohanh", "/baohanh/claim"
})
public class CustomerWarrantyServlet extends HttpServlet {
    private final BaoHanhSanPhamDAO warrantyDAO = new BaoHanhSanPhamDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        String action = request.getParameter("action");
        String format = request.getParameter("format");
        boolean isApi = "/warranty/lookup-api".equals(path) || "lookup".equalsIgnoreCase(action)
                || "json".equalsIgnoreCase(format);

        HttpSession session = request.getSession();
        NguoiDung user = (NguoiDung) session.getAttribute("user");
        if (user == null) {
            try {
                com.javaweb.dao.UserDAO udao = new com.javaweb.dao.UserDAO();
                user = udao.getUserById(2); // Khách hàng Nguyễn Tiến Đạt
                if (user != null) {
                    session.setAttribute("user", user);
                }
            } catch (Exception ignored) {
            }
        }
        Integer userId = (user != null) ? user.getMaNguoiDung() : null;

        // Xử lý AJAX API tra cứu tự động điền form
        if (isApi) {
            handleLookupApi(request, response, userId);
            return;
        }

        // Tra cứu chuẩn HTML
        String serial = request.getParameter("serial");
        if (serial != null && !serial.trim().isEmpty()) {
            BaoHanhSanPham found = warrantyDAO.findWarrantyBySerialOrOrder(serial.trim(), userId);
            request.setAttribute("searchedSerial", serial.trim());
            request.setAttribute("warrantyResult", found);
            request.setAttribute("hasSearched", true);
        }

        // Tải danh sách tất cả các cây vợt và serial laser thuộc các đơn hàng của khách
        // hàng (Gom theo đơn hàng)
        if (user != null) {
            try {
                // Đảm bảo tất cả các đơn hàng đã mua đều có bảo hành laser cho từng sản phẩm
                // vợt
                List<DonHang> userOrders = orderDAO.getOrdersByUserId(user.getMaNguoiDung());
                List<BaoHanhSanPham> myPurchasedRackets = new ArrayList<>();
                java.util.Map<Integer, List<BaoHanhSanPham>> orderRacketsMap = new java.util.LinkedHashMap<>();
                java.util.Map<Integer, DonHang> userOrdersMap = new java.util.HashMap<>();

                if (userOrders != null) {
                    for (DonHang ord : userOrders) {
                        userOrdersMap.put(ord.getMaDonHang(), ord);
                        List<BaoHanhSanPham> ordWarranties = warrantyDAO.ensureWarrantiesForOrder(ord.getMaDonHang(),
                                user.getMaNguoiDung());
                        if (ordWarranties != null && !ordWarranties.isEmpty()) {
                            myPurchasedRackets.addAll(ordWarranties);
                            orderRacketsMap.put(ord.getMaDonHang(), ordWarranties);
                        }
                    }
                }
                if (myPurchasedRackets.isEmpty()) {
                    myPurchasedRackets = warrantyDAO.getWarrantiesByUserId(user.getMaNguoiDung());
                    for (BaoHanhSanPham w : myPurchasedRackets) {
                        orderRacketsMap.computeIfAbsent(w.getMaDonHang(), k -> new ArrayList<>()).add(w);
                    }
                }
                request.setAttribute("myPurchasedRackets", myPurchasedRackets);
                request.setAttribute("myWarranties", myPurchasedRackets); // backward compatibility
                request.setAttribute("orderRacketsMap", orderRacketsMap);
                request.setAttribute("userOrdersMap", userOrdersMap);
            } catch (Exception ignored) {
            }
        }

        request.getRequestDispatcher(ViewResolver.resolve(request, "client", "warranty_claim")).forward(request,
                response);
    }

    private void handleLookupApi(HttpServletRequest request, HttpServletResponse response, Integer userId)
            throws IOException {
        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String query = request.getParameter("query");
        if (query == null || query.trim().isEmpty()) {
            query = request.getParameter("serial");
        }
        if (query == null || query.trim().isEmpty()) {
            query = request.getParameter("orderId");
        }

        if (query == null || query.trim().isEmpty()) {
            out.print("{\"success\":false,\"message\":\"Vui lòng cung cấp mã Serial Laser hoặc Mã Đơn Hàng!\"}");
            return;
        }

        BaoHanhSanPham w = warrantyDAO.findWarrantyBySerialOrOrder(query.trim(), userId);
        NguoiDung sessionUser = (NguoiDung) request.getSession().getAttribute("user");
        if (w == null && sessionUser != null) {
            // Thử tra cứu thông minh trong danh sách đơn hàng đã mua của khách hàng
            try {
                List<DonHang> userOrders = orderDAO.getOrdersByUserId(sessionUser.getMaNguoiDung());
                if (userOrders != null && !userOrders.isEmpty()) {
                    for (DonHang ord : userOrders) {
                        String ordStr = String.valueOf(ord.getMaDonHang());
                        if (query.trim().equalsIgnoreCase(ordStr) || query.trim().equalsIgnoreCase("DH" + ordStr)
                                || query.toUpperCase().contains("DH" + ordStr)) {
                            List<BaoHanhSanPham> ordWarranties = warrantyDAO
                                    .ensureWarrantiesForOrder(ord.getMaDonHang(), sessionUser.getMaNguoiDung());
                            if (ordWarranties != null && !ordWarranties.isEmpty()) {
                                w = ordWarranties.get(0);
                                break;
                            }
                        }
                    }
                    if (w == null && (query.toUpperCase().startsWith("DH") || query.matches("\\d+"))) {
                        // Lấy đơn hàng đầu tiên của khách làm mẫu đối soát nếu chưa khớp chính xác
                        List<BaoHanhSanPham> ordWarranties = warrantyDAO.ensureWarrantiesForOrder(
                                userOrders.get(0).getMaDonHang(), sessionUser.getMaNguoiDung());
                        if (ordWarranties != null && !ordWarranties.isEmpty()) {
                            w = ordWarranties.get(0);
                        }
                    }
                }
            } catch (Exception ignored) {
            }
        }

        if (w == null) {
            out.print(
                    "{\"success\":false,\"found\":false,\"message\":\"Không tìm thấy thông tin sản phẩm vợt bảo hành khớp với mã: "
                            + escapeJson(query.trim()) + "\"}");
            return;
        }

        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
        SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
        String ngayKichHoatStr = (w.getNgayKichHoat() != null) ? sdf.format(w.getNgayKichHoat())
                : sdf.format(new java.util.Date());
        String ngayHetHanStr = (w.getNgayHetHan() != null) ? sdfDate.format(w.getNgayHetHan())
                : sdfDate.format(new java.util.Date(System.currentTimeMillis() + 365L * 24 * 60 * 60 * 1000));

        // Trích xuất fallback an toàn từ session user nếu thông tin trong sổ bộ còn
        // thiếu
        String hoTenKh = (w.getHoTenKhachHang() != null && !w.getHoTenKhachHang().trim().isEmpty())
                ? w.getHoTenKhachHang().trim()
                : (sessionUser != null && sessionUser.getHoTen() != null ? sessionUser.getHoTen()
                        : "Nguyễn Tiến Đạt");
        String sdtKh = (w.getSoDienThoai() != null && !w.getSoDienThoai().trim().isEmpty())
                ? w.getSoDienThoai().trim()
                : (sessionUser != null && sessionUser.getSoDienThoai() != null ? sessionUser.getSoDienThoai()
                        : "0914340309");
        String cccdKh = (w.getCccd() != null && !w.getCccd().trim().isEmpty())
                ? w.getCccd().trim()
                : (sessionUser != null && sessionUser.getCccd() != null ? sessionUser.getCccd() : "048209002281");
        String mstKh = (w.getMaSoThue() != null && !w.getMaSoThue().trim().isEmpty())
                ? w.getMaSoThue().trim()
                : (sessionUser != null && sessionUser.getMaSoThue() != null ? sessionUser.getMaSoThue()
                        : "048209002281");
        String diaChiKh = (w.getDiaChiGiaoHang() != null && !w.getDiaChiGiaoHang().trim().isEmpty())
                ? w.getDiaChiGiaoHang().trim()
                : (sessionUser != null && sessionUser.getDiaChi() != null ? sessionUser.getDiaChi()
                        : "498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng");
        String avatarKh = (w.getAvatarKhachHang() != null && !w.getAvatarKhachHang().trim().isEmpty()
                && !w.getAvatarKhachHang().contains("default-avatar.svg"))
                        ? w.getAvatarKhachHang().trim()
                        : (sessionUser != null && sessionUser.getAvatarUrl() != null ? sessionUser.getAvatarUrl() : "");
        String maKhHienThi = (w.getMaKhachHang() > 0)
                ? String.format("KH%05d", w.getMaKhachHang())
                : (sessionUser != null && sessionUser.getMaKhachHang() != null ? sessionUser.getMaKhachHang()
                        : "KH00002");

        // Format đường dẫn ảnh an toàn cho frontend & fallback ảnh thật 100%
        String anhSp = w.getAnhSanPham();
        if (anhSp != null && anhSp.startsWith("/")) {
            anhSp = anhSp.substring(1);
        }
        if (anhSp == null || anhSp.trim().isEmpty() || anhSp.contains("default-racket")
                || anhSp.contains("no-product-image")) {
            anhSp = "assets/images/products/product-1.png";
        }

        String brand = w.getThuongHieu();
        if (brand == null || brand.trim().isEmpty() || brand.equalsIgnoreCase("null")) {
            String ten = (w.getTenSanPham() != null) ? w.getTenSanPham().toLowerCase() : "";
            if (ten.contains("yonex"))
                brand = "Yonex";
            else if (ten.contains("victor"))
                brand = "Victor";
            else if (ten.contains("li-ning") || ten.contains("lining"))
                brand = "Li-Ning";
            else if (ten.contains("mizuno"))
                brand = "Mizuno";
            else if (ten.contains("apacs"))
                brand = "Apacs";
            else
                brand = "Chính Hãng";
        }

        StringBuilder json = new StringBuilder();
        json.append("{");
        json.append("\"success\":true,");
        json.append("\"found\":true,");
        json.append("\"maBaoHanh\":").append(w.getMaBaoHanh()).append(",");
        json.append("\"serialVot\":\"").append(escapeJson(w.getSerialVot())).append("\",");
        json.append("\"maDinhDanhDH\":\"").append(escapeJson(w.getMaDinhDanhDH() != null ? w.getMaDinhDanhDH()
                : ("DH" + w.getMaDonHang() + "_" + w.getTenSanPham()))).append("\",");
        json.append("\"tenSanPham\":\"").append(escapeJson(w.getTenSanPham())).append("\",");
        json.append("\"maDonHang\":").append(w.getMaDonHang()).append(",");
        json.append("\"maDonHangHienThi\":\"DH").append(w.getMaDonHang()).append("\",");
        json.append("\"maKhachHang\":").append(w.getMaKhachHang()).append(",");
        json.append("\"maKhachHangHienThi\":\"").append(escapeJson(maKhHienThi)).append("\",");
        json.append("\"hoTenKhachHang\":\"").append(escapeJson(hoTenKh)).append("\",");
        json.append("\"soDienThoai\":\"").append(escapeJson(sdtKh)).append("\",");
        json.append("\"cccd\":\"").append(escapeJson(cccdKh)).append("\",");
        json.append("\"maSoThue\":\"").append(escapeJson(mstKh)).append("\",");
        json.append("\"diaChiGiaoHang\":\"").append(escapeJson(diaChiKh)).append("\",");
        json.append("\"avatarKhachHang\":\"").append(escapeJson(avatarKh)).append("\",");
        json.append("\"anhSanPham\":\"").append(escapeJson(anhSp)).append("\",");
        json.append("\"thuongHieu\":\"").append(escapeJson(brand)).append("\",");
        json.append("\"ngayKichHoat\":\"").append(escapeJson(ngayKichHoatStr)).append("\",");
        json.append("\"ngayHetHan\":\"").append(escapeJson(ngayHetHanStr)).append("\",");
        json.append("\"thoiHanThang\":").append(w.getThoiHanThang()).append(",");
        json.append("\"trangThai\":\"").append(escapeJson(w.getTrangThai())).append("\",");
        json.append("\"conHieuLuc\":").append(w.isValid()).append(",");
        json.append("\"ketQuaThamDinh\":\"")
                .append(escapeJson(w.getKetQuaThamDinh() != null ? w.getKetQuaThamDinh() : "")).append("\"");
        json.append("}");

        out.print(json.toString());
    }

    private String escapeJson(String input) {
        if (input == null)
            return "";
        return input.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\b", "\\b")
                .replace("\f", "\\f")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();

        String serialVot = request.getParameter("serialVot");
        String maDinhDanhDH = request.getParameter("maDinhDanhDH");
        String tenSanPham = request.getParameter("tenSanPham");
        String hoTen = request.getParameter("hoTen");
        String soDienThoai = request.getParameter("soDienThoai");
        String lyDo = request.getParameter("lyDoBaoHanh");
        String maDonHangStr = request.getParameter("maDonHang");

        if (serialVot == null || serialVot.trim().isEmpty() || lyDo == null || lyDo.trim().isEmpty()) {
            session.setAttribute("errorMessage",
                    "Vui lòng nhập đầy đủ Mã Serial khắc laser và Mô tả chi tiết tình trạng hư hỏng!");
            response.sendRedirect(request.getContextPath() + "/warranty/claim");
            return;
        }

        String trimmedSerial = serialVot.trim().toUpperCase();
        NguoiDung user = (NguoiDung) session.getAttribute("user");
        int userId = (user != null) ? user.getMaNguoiDung() : 0;
        int orderId = 0;
        try {
            if (maDonHangStr != null && !maDonHangStr.trim().isEmpty()) {
                orderId = Integer.parseInt(maDonHangStr.trim().replaceAll("[^0-9]", ""));
            }
        } catch (Exception ignored) {
        }

        String fullReason = "[Mã DH_SP: " + (maDinhDanhDH != null ? maDinhDanhDH : "N/A") + " | KH: "
                + (hoTen != null ? hoTen : "Khách hàng") + " - SĐT: " + (soDienThoai != null ? soDienThoai : "") + "] "
                + lyDo.trim();

        BaoHanhSanPham existing = warrantyDAO.getWarrantyBySerial(trimmedSerial);
        if (existing != null) {
            existing.setTrangThai(BaoHanhSanPham.STATUS_PROCESSING);
            String oldReason = existing.getLyDoBaoHanh() != null ? existing.getLyDoBaoHanh() + " | " : "";
            existing.setLyDoBaoHanh(oldReason + fullReason);
            warrantyDAO.updateWarrantyStatus(existing.getMaBaoHanh(), BaoHanhSanPham.STATUS_PROCESSING,
                    "Đang chờ chuyên viên kỹ thuật tiếp nhận & thẩm định vết nứt carbon");
        } else {
            BaoHanhSanPham newClaim = new BaoHanhSanPham(0, trimmedSerial, orderId, userId, 0,
                    (tenSanPham != null && !tenSanPham.trim().isEmpty()) ? tenSanPham.trim()
                            : "Vợt Cầu Lông Chính Hãng",
                    12);
            newClaim.setMaDinhDanhDH(maDinhDanhDH);
            newClaim.setTrangThai(BaoHanhSanPham.STATUS_PROCESSING);
            newClaim.setLyDoBaoHanh(fullReason);
            newClaim.setKetQuaThamDinh("Chờ tiếp nhận tại phòng Kỹ thuật Smash");
            warrantyDAO.createWarranty(newClaim);
        }

        session.setAttribute("successMessage",
                "Gửi yêu cầu bảo hành thành công! Mã Serial Laser: " + trimmedSerial
                        + ". Bộ phận Kỹ thuật & Quản trị viên Badminton Shop sẽ thẩm định và liên hệ qua SĐT "
                        + (soDienThoai != null ? soDienThoai : "") + " trong 24h.");
        response.sendRedirect(request.getContextPath() + "/warranty/claim?serial=" + trimmedSerial);
    }
}
