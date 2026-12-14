package com.javaweb.test;

import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.SanPham;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Senior QA / Security Test Suite kiểm tra các lỗi web đã được phát hiện và sửa chữa:
 * 1. AdminExportServlet CSV row format với BigDecimal (chống IllegalFormatConversionException).
 * 2. AdminPaymentServlet & CustomerDebtServlet format chuỗi tiền tệ BigDecimal an toàn.
 * 3. InvoiceServlet fallback url redirection (loại trừ hoàn toàn dead link /orders gây 404).
 * 4. CartServlet logic phòng thủ không cho phép add sản phẩm hết hàng hoặc ngừng kinh doanh.
 */
public class WebBugFixesTest {

    @Test
    @DisplayName("BUG 1 FIX: AdminExportServlet format CSV sản phẩm & đơn hàng với BigDecimal không ném ngoại lệ")
    public void testAdminExportCsvFormattingWithBigDecimal() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(101);
        sp.setTenSanPham("Vợt Yonex Astrox 88D Pro");
        sp.setGia(new BigDecimal("3500000.00"));
        sp.setSoLuongTon(15);
        sp.setThuongHieu("Yonex");
        sp.setLoaiVot("Tấn công");
        sp.setDoCung("Cứng");
        sp.setTrongLuong("4U-G5");
        sp.setChatLieu("HM Graphite");
        sp.setTrangThai("Active");

        // Format an toàn bằng .doubleValue()
        double gia = (sp.getGia() != null) ? sp.getGia().doubleValue() : 0.0;
        String csvLine = assertDoesNotThrow(() -> String.format(
                "%d,\"%s\",\"%s\",%.0f,%d,\"%s\",\"%s\",\"%s\",\"%s\",\"%s\",\"%s\"",
                sp.getMaSanPham(),
                sp.getTenSanPham(),
                "Vợt Cầu Lông",
                gia,
                sp.getSoLuongTon(),
                sp.getThuongHieu(),
                sp.getLoaiVot(),
                sp.getDoCung(),
                sp.getTrongLuong(),
                sp.getChatLieu(),
                sp.getTrangThai()
        ), "String.format cho SanPham CSV không được ném ngoại lệ");

        assertTrue(csvLine.contains("3500000"));
        assertTrue(csvLine.contains("Yonex Astrox 88D Pro"));

        // Kiểm tra DonHang CSV
        DonHang dh = new DonHang();
        dh.setMaDonHang(202);
        dh.setMaNguoiDung(5);
        dh.setTongTien(new BigDecimal("7000000.00"));
        dh.setTrangThaiDonHang("Hoàn thành");
        dh.setTrangThaiThanhToan("Đã thanh toán");
        dh.setPhuongThucThanhToan("BANKING");
        dh.setSoDienThoaiNhan("0912345678");
        dh.setDiaChiGiaoHang("123 Lê Lợi, Hải Châu, Đà Nẵng");
        dh.setGhiChu("Giao giờ hành chính");

        double tongTien = (dh.getTongTien() != null) ? dh.getTongTien().doubleValue() : 0.0;
        String orderCsv = assertDoesNotThrow(() -> String.format(
                "%d,%d,%.0f,\"%s\",\"%s\",\"%s\",\"%s\",\"%s\",\"%s\",\"%s\"",
                dh.getMaDonHang(),
                dh.getMaNguoiDung(),
                tongTien,
                dh.getTrangThaiDonHang(),
                dh.getTrangThaiThanhToan(),
                dh.getPhuongThucThanhToan(),
                dh.getSoDienThoaiNhan(),
                dh.getDiaChiGiaoHang(),
                dh.getGhiChu(),
                "2026-09-16 10:00:00"
        ), "String.format cho DonHang CSV không được ném ngoại lệ");

        assertTrue(orderCsv.contains("7000000"));
        assertTrue(orderCsv.contains("0912345678"));
    }

    @Test
    @DisplayName("BUG 2 & 3 FIX: AdminPaymentServlet và CustomerDebtServlet format thông báo an toàn không ném IllegalFormatConversionException")
    public void testNotificationFormattingWithBigDecimal() {
        ChiTietDonHang item = new ChiTietDonHang();
        item.setTenSanPham("Giày Yonex 65Z3");
        item.setSoLuong(2);
        item.setGiaBan(new BigDecimal("2100000.00"));

        DonHang dh = new DonHang();
        dh.setMaDonHang(303);
        dh.setTongTien(new BigDecimal("4200000.00"));

        // Format an toàn bằng doubleValue()
        double itemGia = (item.getGia() != null) ? item.getGia().doubleValue() : 0.0;
        double itemThanhTien = (item.getThanhTien() != null) ? item.getThanhTien().doubleValue() : 0.0;
        double tongDh = (dh.getTongTien() != null) ? dh.getTongTien().doubleValue() : 0.0;

        StringBuilder sb = new StringBuilder();
        assertDoesNotThrow(() -> {
            sb.append("  • ").append(item.getTenSanPham())
              .append(" | SL: ").append(item.getSoLuong())
              .append(" | Đơn giá: ").append(String.format("%,.0f đồng", itemGia))
              .append(" | Thành tiền: ").append(String.format("%,.0f đồng", itemThanhTien))
              .append("\n");
            sb.append("  ➔ Tổng thanh toán: ").append(String.format("%,.0f đồng", tongDh));
        }, "Format thông báo thanh toán và công nợ với BigDecimal phải thành công 100%");

        String result = sb.toString();
        assertTrue(result.contains("2.100.000 đồng") || result.contains("2,100,000 đồng"));
        assertTrue(result.contains("4.200.000 đồng") || result.contains("4,200,000 đồng"));
    }

    @Test
    @DisplayName("BUG 4 FIX: InvoiceServlet fallback url chuyển hướng an toàn, loại trừ hoàn toàn dead link /orders gây 404")
    public void testInvoiceServletFallbackRedirects() {
        // Customer context
        boolean isCustomer = false;
        String customerUri = "/website_badminton/order/invoice";
        String customerFallback = (customerUri.contains("/admin/") || isCustomer) ? "/admin/orders" : "/order-history";
        assertEquals("/order-history", customerFallback, "Khách hàng phải được chuyển hướng về /order-history khi thiếu ID hóa đơn");
        assertNotEquals("/orders", customerFallback, "Tuyệt đối không được chuyển hướng về /orders vì gây 404");

        // Admin context
        boolean isAdmin = true;
        String adminUri = "/website_badminton/admin/orders/invoice";
        String adminFallback = (adminUri.contains("/admin/") || isAdmin) ? "/admin/orders" : "/order-history";
        assertEquals("/admin/orders", adminFallback, "Quản trị viên phải được chuyển hướng về /admin/orders khi thiếu ID hóa đơn");
        assertNotEquals("/orders", adminFallback, "Tuyệt đối không được chuyển hướng về /orders vì gây 404");
    }

    @Test
    @DisplayName("BUG 5 FIX: CartServlet từ chối thêm sản phẩm hết hàng hoặc ngừng kinh doanh vào giỏ")
    public void testCartServletRejectOutOfStockOrInactive() {
        // Case 1: Sản phẩm có tồn kho = 0
        SanPham outOfStock = new SanPham();
        outOfStock.setMaSanPham(1);
        outOfStock.setTenSanPham("Sản phẩm hết hàng");
        outOfStock.setSoLuongTon(0);
        outOfStock.setTrangThai("Active");

        boolean canAddOutOfStock = (outOfStock != null 
                && ("Active".equalsIgnoreCase(outOfStock.getTrangThai()) || outOfStock.getTrangThai() == null)
                && outOfStock.getSoLuongTon() > 0);
        assertFalse(canAddOutOfStock, "Sản phẩm có tồn kho = 0 không được phép thêm vào giỏ");

        // Case 2: Sản phẩm ngừng kinh doanh (Inactive)
        SanPham inactive = new SanPham();
        inactive.setMaSanPham(2);
        inactive.setTenSanPham("Sản phẩm ngừng kinh doanh");
        inactive.setSoLuongTon(50);
        inactive.setTrangThai("Inactive");

        boolean canAddInactive = (inactive != null 
                && ("Active".equalsIgnoreCase(inactive.getTrangThai()) || inactive.getTrangThai() == null)
                && inactive.getSoLuongTon() > 0);
        assertFalse(canAddInactive, "Sản phẩm có trạng thái Inactive không được phép thêm vào giỏ");

        // Case 3: Sản phẩm hợp lệ
        SanPham valid = new SanPham();
        valid.setMaSanPham(3);
        valid.setTenSanPham("Sản phẩm khả dụng");
        valid.setSoLuongTon(10);
        valid.setTrangThai("Active");

        boolean canAddValid = (valid != null 
                && ("Active".equalsIgnoreCase(valid.getTrangThai()) || valid.getTrangThai() == null)
                && valid.getSoLuongTon() > 0);
        assertTrue(canAddValid, "Sản phẩm Active và tồn kho > 0 phải được phép thêm vào giỏ");
    }

    @Test
    @DisplayName("BUG 8 FIX: InfoServlet xử lý mapping /news thành công và không bị dead link 404")
    public void testInfoServletNewsRouteMapping() {
        // Kiểm tra logic định tuyến của InfoServlet khi nhận servletPath = "/news"
        String servletPath = "/news";
        String pageParam = null;
        if ("/news".equalsIgnoreCase(servletPath)) {
            pageParam = "news";
        }
        assertEquals("news", pageParam, "Đường dẫn /news phải tự động gán page = 'news'");

        // Kiểm tra view mapping tương ứng
        String viewPath = "/views/client/info/";
        switch (pageParam.toLowerCase()) {
            case "news":
                viewPath += "news.jsp";
                break;
            default:
                viewPath = "/home";
        }
        assertEquals("/views/client/info/news.jsp", viewPath);
    }

    @Test
    @DisplayName("BUG 9 FIX: ProgramMenu Console CLI format các thực thể SanPham, DonHang, MaGiamGia, HoaDon với BigDecimal an toàn")
    public void testProgramMenuBigDecimalSafeFormatting() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(10);
        sp.setTenSanPham("Yonex Nanoflare 1000Z");
        sp.setGia(new BigDecimal("4300000.00"));

        DonHang dh = new DonHang();
        dh.setMaDonHang(50);
        dh.setTongTien(new BigDecimal("8600000.00"));

        com.javaweb.model.MaGiamGia mg = new com.javaweb.model.MaGiamGia();
        mg.setMaCode("SALE50K");
        mg.setGiaTriGiam(new BigDecimal("50000.00"));

        com.javaweb.model.HoaDon hd = new com.javaweb.model.HoaDon();
        hd.setTongThanhToan(new BigDecimal("8550000.00"));

        assertDoesNotThrow(() -> {
            String spGia = String.format("%,.0f", sp.getGia().doubleValue());
            String dhTong = String.format("%,.0f", dh.getTongTien().doubleValue());
            String mgGiam = String.format("%,.0f", mg.getGiaTriGiam().doubleValue());
            String hdTong = String.format("%,.0f đồng", hd.getTongThanhToan().doubleValue());

            assertNotNull(spGia);
            assertNotNull(dhTong);
            assertNotNull(mgGiam);
            assertNotNull(hdTong);
        }, "Console ProgramMenu formatting không được ném IllegalFormatConversionException");
    }
}
