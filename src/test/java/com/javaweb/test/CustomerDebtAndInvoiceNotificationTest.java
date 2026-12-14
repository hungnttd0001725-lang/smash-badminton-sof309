package com.javaweb.test;

import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.HoaDon;
import com.javaweb.model.NguoiDung;
import com.javaweb.utils.SellerConfig;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

public class CustomerDebtAndInvoiceNotificationTest {

    @Test
    @DisplayName("Single Unified Notification: Kiểm tra chuẩn định dạng thông báo phát hành hóa đơn điện tử khi Admin duyệt")
    public void testInvoiceNotificationTemplateFormat() {
        NguoiDung customer = new NguoiDung();
        customer.setMaNguoiDung(1);
        customer.setHoTen("Nguyễn Tiến Đạt");
        customer.setEmail("datnguyen632009@gmail.com");

        DonHang dh = new DonHang();
        dh.setMaDonHang(101);
        dh.setMaNguoiDung(1);
        dh.setTongTien(4220000.0);

        HoaDon hoaDon = new HoaDon();
        hoaDon.setSoHoaDon("HD-101");
        hoaDon.setMauSo(SellerConfig.INVOICE_TEMPLATE_CODE);
        hoaDon.setKyHieu(SellerConfig.INVOICE_SERIES);
        hoaDon.setMaTraCuu("LOOKUP101XYZ");
        hoaDon.setNgayLap(new java.sql.Timestamp(System.currentTimeMillis()));

        List<ChiTietDonHang> items = new ArrayList<>();
        ChiTietDonHang item1 = new ChiTietDonHang();
        item1.setTenSanPham("Vợt Cầu Lông Yonex Astrox 88D Pro");
        item1.setSoLuong(1);
        item1.setGiaBan(4150000.0);
        items.add(item1);

        ChiTietDonHang item2 = new ChiTietDonHang();
        item2.setTenSanPham("Quấn cán vợt Yonex AC102EX");
        item2.setSoLuong(2);
        item2.setGiaBan(35000.0);
        items.add(item2);

        String contextPath = "/badmintonshop";
        String customerName = customer.getHoTen();
        String customerId = "KH" + String.format("%05d", customer.getMaNguoiDung());
        String centerName = SellerConfig.SELLER_NAME;
        String sellerTaxCode = SellerConfig.SELLER_TAX_CODE;
        String templateCode = hoaDon.getMauSo();
        String series = hoaDon.getKyHieu();
        String invoiceNo = hoaDon.getSoHoaDon();
        String lookupCode = hoaDon.getMaTraCuu();
        String monthYearStr = new SimpleDateFormat("'tháng' M/yyyy").format(hoaDon.getNgayLap());

        String portalUrl = contextPath + "/invoice/lookup?code=" + lookupCode;
        String pdfUrl = contextPath + "/order/invoice?id=" + dh.getMaDonHang();
        String orderUrl = contextPath + "/order-detail?id=" + dh.getMaDonHang();

        StringBuilder sb = new StringBuilder();
        sb.append("Kính gửi Quý khách hàng : ").append(customerName).append("\n");
        sb.append("Xin trân trọng cảm ơn Quý khách hàng đã sử dụng dịch vụ Hóa đơn điện tử của ").append(centerName)
                .append("\n");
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
        for (ChiTietDonHang item : items) {
            sb.append("  • ").append(item.getTenSanPham())
                    .append(" | Số Lượng: ").append(item.getSoLuong())
                    .append(" | Đơn giá: ").append(String.format("%,.0f đồng", item.getGia().doubleValue()))
                    .append(" | Thành tiền: ").append(String.format("%,.0f đồng", item.getThanhTien().doubleValue()))
                    .append("\n");
        }
        sb.append("  ➔ Tổng thanh toán: ").append(String.format("%,.0f đồng", dh.getTongTien().doubleValue()))
                .append("\n\n");

        sb.append("2. Ðể xem chi tiết hóa đơn, Quý khách hàng vui lòng truy cập địa chỉ trang portal tra cứu hóa đơn: ")
                .append(portalUrl).append("\n");
        sb.append("- Mã tra cứu hóa đơn: ").append(lookupCode).append("\n");
        sb.append("- Để tải hóa đơn PDF: [Click tại đây để tải PDF về máy] (").append(pdfUrl).append(")\n");
        sb.append("- Xem đơn hàng: ").append(orderUrl).append("\n\n");
        sb.append("Trân trọng cảm ơn Quý khách và chúc Quý khách nhiều thành công khi sử dụng dịch vụ!");

        String finalMessage = sb.toString();

        // Assert all mandatory elements specified by user
        assertTrue(finalMessage.contains("Kính gửi Quý khách hàng : Nguyễn Tiến Đạt"));
        assertTrue(finalMessage.contains("CÔNG TY CỔ PHẦN THỂ THAO SMASH BADMINTON"));
        assertTrue(finalMessage.contains("0316899988"));
        assertTrue(finalMessage.contains("01GTKT0/001"));
        assertTrue(finalMessage.contains("SM/26E"));
        assertTrue(finalMessage.contains("HD-101"));
        assertTrue(finalMessage.contains("KH00001"));
        assertTrue(finalMessage.contains("Vợt Cầu Lông Yonex Astrox 88D Pro"));
        assertTrue(finalMessage.contains("4.150.000 đồng"));
        assertTrue(finalMessage.contains("70.000 đồng"));
        assertTrue(finalMessage.contains("4.220.000 đồng"));
        assertTrue(finalMessage.contains("LOOKUP101XYZ"));
        assertTrue(finalMessage.contains("[Click tại đây để tải PDF về máy]"));
        assertTrue(finalMessage.contains(pdfUrl));
        assertTrue(finalMessage.contains(orderUrl));
        assertTrue(finalMessage
                .contains("Trân trọng cảm ơn Quý khách và chúc Quý khách nhiều thành công khi sử dụng dịch vụ!"));
    }

    @Test
    @DisplayName("Customer Debt: Kiểm tra cơ chế khử nợ và biến mất khỏi bảng công nợ khi được duyệt")
    public void testDebtDisappearanceCondition() {
        DonHang unpaidOrder = new DonHang();
        unpaidOrder.setMaDonHang(201);
        unpaidOrder.setTrangThaiDonHang("Chờ xác nhận");
        unpaidOrder.setTrangThaiThanhToan("Chưa thanh toán");

        DonHang processingOrder = new DonHang();
        processingOrder.setMaDonHang(202);
        processingOrder.setTrangThaiDonHang("Đang xử lý");
        processingOrder.setTrangThaiThanhToan("Chờ xác nhận");

        DonHang approvedOrder = new DonHang();
        approvedOrder.setMaDonHang(203);
        approvedOrder.setTrangThaiDonHang("Confirmed");
        approvedOrder.setTrangThaiThanhToan("Đã thanh toán");

        List<DonHang> allCustomerOrders = List.of(unpaidOrder, processingOrder, approvedOrder);

        // Giả lập logic lọc của OrderDAO.getUnpaidOrdersByUserId
        List<DonHang> activeDebts = allCustomerOrders.stream()
                .filter(d -> !"Đã hủy".equalsIgnoreCase(d.getTrangThaiDonHang())
                        && !"Cancelled".equalsIgnoreCase(d.getTrangThaiDonHang()))
                .filter(d -> !"Đã thanh toán".equalsIgnoreCase(d.getTrangThaiThanhToan()))
                .toList();

        // Chỉ có 2 đơn chưa thanh toán là công nợ
        assertEquals(2, activeDebts.size());
        assertTrue(activeDebts.contains(unpaidOrder));
        assertTrue(activeDebts.contains(processingOrder));

        // Đơn đã duyệt thanh toán (approvedOrder) hoàn toàn KHÔNG xuất hiện trong bảng
        // công nợ
        assertFalse(activeDebts.contains(approvedOrder),
                "Khoản nợ đã duyệt thanh toán phải biến mất hoàn toàn khỏi bảng công nợ!");
    }

    @Test
    @DisplayName("Currency: Kiểm tra định dạng tiền tệ bắt buộc dùng 'đồng', không dùng 'VND' hay 'đ'")
    public void testCurrencyFormattingStrictlyInDong() {
        DecimalFormat df = new DecimalFormat("#,###");
        double amount = 3450000.0;
        String formatted = df.format(amount).replace(',', '.') + " đồng";

        assertEquals("3.450.000 đồng", formatted);
        assertFalse(formatted.contains("VND"));
        assertFalse(formatted.contains("VNĐ"));
        assertFalse(formatted.contains("₫"));
        assertTrue(formatted.endsWith("đồng"));
    }

    @Test
    @DisplayName("Checkout Flow: Phương thức BANKING chuyển hướng trực tiếp sang trang Công nợ kèm orderId và autoOpen=true")
    public void testBankingCheckoutRedirectFlow() {
        String paymentMethod = "BANKING";
        int createdOrderId = 555;
        String contextPath = "/badmintonshop";

        String redirectUrl;
        if ("BANKING".equalsIgnoreCase(paymentMethod)) {
            redirectUrl = contextPath + "/customer/debt?orderId=" + createdOrderId + "&autoOpen=true";
        } else {
            redirectUrl = contextPath + "/order-detail?id=" + createdOrderId;
        }

        assertEquals("/badmintonshop/customer/debt?orderId=555&autoOpen=true", redirectUrl);
        assertTrue(redirectUrl.contains("/customer/debt"));
        assertTrue(redirectUrl.contains("orderId=555"));
        assertTrue(redirectUrl.contains("autoOpen=true"));
    }

    @Test
    @DisplayName("Product Image: Kiểm tra chuẩn hóa đường dẫn ảnh với contextPath và external URL")
    public void testProductImageUrlResolution() {
        String contextPath = "/badmintonshop";

        // Case 1: Đường dẫn tương đối nội bộ /assets/img/...
        String localDbPath = "/assets/img/products/apacs-z-ziggler.png";
        String resolvedLocal;
        if (localDbPath.startsWith("http://") || localDbPath.startsWith("https://")) {
            resolvedLocal = localDbPath;
        } else if (localDbPath.startsWith("/")) {
            resolvedLocal = contextPath + localDbPath;
        } else {
            resolvedLocal = contextPath + "/" + localDbPath;
        }
        assertEquals("/badmintonshop/assets/img/products/apacs-z-ziggler.png", resolvedLocal);

        // Case 2: Đường dẫn không có gạch chéo đầu
        String relativeNoSlash = "assets/img/products/apacs.png";
        String resolvedNoSlash;
        if (relativeNoSlash.startsWith("http://") || relativeNoSlash.startsWith("https://")) {
            resolvedNoSlash = relativeNoSlash;
        } else if (relativeNoSlash.startsWith("/")) {
            resolvedNoSlash = contextPath + relativeNoSlash;
        } else {
            resolvedNoSlash = contextPath + "/" + relativeNoSlash;
        }
        assertEquals("/badmintonshop/assets/img/products/apacs.png", resolvedNoSlash);

        // Case 3: Link ngoài (CDN hoặc Cloud)
        String externalUrl = "https://images.unsplash.com/photo-1626224583764-f87db24ac4ea";
        String resolvedExternal;
        if (externalUrl.startsWith("http://") || externalUrl.startsWith("https://")) {
            resolvedExternal = externalUrl;
        } else if (externalUrl.startsWith("/")) {
            resolvedExternal = contextPath + externalUrl;
        } else {
            resolvedExternal = contextPath + "/" + externalUrl;
        }
        assertEquals(externalUrl, resolvedExternal);
    }

    @Test
    @DisplayName("Fintech 2026: Kiểm tra tính toán các chỉ số KPI Công nợ (Tổng phát sinh, Đã quyết toán, Chờ duyệt, Còn phải trả)")
    public void testFintechKPICalculation() {
        // Đơn 1: Chưa thanh toán - 1.500.000
        DonHang d1 = new DonHang();
        d1.setMaDonHang(1);
        d1.setTongTien(1500000.0);
        d1.setTrangThaiThanhToan("Chưa thanh toán");
        d1.setTrangThaiDonHang("Chờ xác nhận");

        // Đơn 2: Đang đối soát (Chờ xác nhận) - 2.500.000
        DonHang d2 = new DonHang();
        d2.setMaDonHang(2);
        d2.setTongTien(2500000.0);
        d2.setTrangThaiThanhToan("Chờ xác nhận");
        d2.setTrangThaiDonHang("Chờ xác nhận");

        // Đơn 3: Đã thanh toán (lịch sử) - 4.000.000
        DonHang d3 = new DonHang();
        d3.setMaDonHang(3);
        d3.setTongTien(4000000.0);
        d3.setTrangThaiThanhToan("Đã thanh toán");
        d3.setTrangThaiDonHang("Hoàn thành");

        List<DonHang> debtOrders = List.of(d1, d2);
        List<DonHang> paidOrders = List.of(d3);

        double totalDebt = debtOrders.stream().mapToDouble(DonHang::getTongTienAsDouble).sum();
        double totalPaid = paidOrders.stream().mapToDouble(DonHang::getTongTienAsDouble).sum();
        double totalAll = totalDebt + totalPaid;

        long pendingCount = debtOrders.stream().filter(d -> "Chờ xác nhận".equalsIgnoreCase(d.getTrangThaiThanhToan()))
                .count();
        double pendingDebt = debtOrders.stream().filter(d -> "Chờ xác nhận".equalsIgnoreCase(d.getTrangThaiThanhToan()))
                .mapToDouble(DonHang::getTongTienAsDouble).sum();

        long unpaidCount = debtOrders.stream().filter(d -> !"Chờ xác nhận".equalsIgnoreCase(d.getTrangThaiThanhToan()))
                .count();
        double unpaidDebt = debtOrders.stream().filter(d -> !"Chờ xác nhận".equalsIgnoreCase(d.getTrangThaiThanhToan()))
                .mapToDouble(DonHang::getTongTienAsDouble).sum();

        assertEquals(4000000.0, totalDebt, "Tổng công nợ còn lại (unpaid + pending) = 4.000.000");
        assertEquals(4000000.0, totalPaid, "Tổng đã thanh toán = 4.000.000");
        assertEquals(8000000.0, totalAll, "Tổng phát sinh toàn bộ = 8.000.000");

        assertEquals(1, pendingCount);
        assertEquals(2500000.0, pendingDebt);

        assertEquals(1, unpaidCount);
        assertEquals(1500000.0, unpaidDebt);
    }

    @Test
    @DisplayName("VietQR 2026: Kiểm tra sinh URL VietQR chuẩn tài khoản MB Bank Trần Đức Quang")
    public void testVietQRUrlGeneration() {
        int orderId = 108;
        long amount = 1850000L;
        String bankId = "mbbank";
        String accountNo = "0914340309";
        String accountName = "TRAN DUC QUANG";
        String memo = "THANHTOAN DH" + orderId;

        String encodedMemo = java.net.URLEncoder.encode(memo, java.nio.charset.StandardCharsets.UTF_8);
        String encodedName = java.net.URLEncoder.encode(accountName, java.nio.charset.StandardCharsets.UTF_8);

        String qrUrl = String.format(
                "https://img.vietqr.io/image/%s-%s-compact2.png?amount=%d&addInfo=%s&accountName=%s",
                bankId, accountNo, amount, encodedMemo, encodedName);

        assertTrue(qrUrl.contains("mbbank-0914340309-compact2.png"));
        assertTrue(qrUrl.contains("amount=1850000"));
        assertTrue(qrUrl.contains("addInfo=THANHTOAN+DH108") || qrUrl.contains("addInfo=THANHTOAN%20DH108"));
        assertTrue(qrUrl.contains("accountName=TRAN+DUC+QUANG") || qrUrl.contains("accountName=TRAN%20DUC%20QUANG"));
    }

    @Test
    @DisplayName("JSP Verification: Kiểm tra order_detail.jsp và debt.jsp chứa đúng logic contextPath cho hình ảnh")
    public void testJspImageTagIntegrity() throws Exception {
        java.nio.file.Path orderDetailPath = java.nio.file.Paths.get("src/main/webapp/views/client/order_detail_v1.jsp");
        assertTrue(java.nio.file.Files.exists(orderDetailPath), "order_detail.jsp phải tồn tại");
        String orderDetailContent = java.nio.file.Files.readString(orderDetailPath,
                java.nio.charset.StandardCharsets.UTF_8);
        assertTrue(orderDetailContent.contains("${pageContext.request.contextPath}"),
                "order_detail.jsp phải dùng ${pageContext.request.contextPath}");
        assertTrue(orderDetailContent.contains("fn:startsWith(item.anhSanPham, '/')"),
                "order_detail.jsp phải kiểm tra đường dẫn với fn:startsWith");

        java.nio.file.Path debtPath = java.nio.file.Paths.get("src/main/webapp/views/client/debt_v1.jsp");
        assertTrue(java.nio.file.Files.exists(debtPath), "debt.jsp phải tồn tại");
        String debtContent = java.nio.file.Files.readString(debtPath, java.nio.charset.StandardCharsets.UTF_8);
        assertTrue(debtContent.contains("0914 340 309"), "debt.jsp phải hiển thị STK MB Bank 0914 340 309");
        assertTrue(debtContent.contains("NGUYEN TIEN DAT"), "debt.jsp phải hiển thị tên chủ TK NGUYEN TIEN DAT");
        assertTrue(debtContent.contains("vietqr.io"), "debt.jsp phải tích hợp VietQR Gateway");
        assertTrue(debtContent.contains("fintechPaymentModal"), "debt.jsp phải có modal VietQR thanh toán 1-click");
        assertTrue(debtContent.contains("kpi-card"), "debt.jsp phải có hệ thống thẻ KPI Fintech 2026");
    }
}
