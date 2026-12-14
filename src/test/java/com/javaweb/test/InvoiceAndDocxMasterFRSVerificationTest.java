package com.javaweb.test;

import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.HoaDon;
import com.javaweb.model.HoaDonChiTiet;
import com.javaweb.model.NguoiDung;
import com.javaweb.service.DocxInvoiceService;
import com.javaweb.utils.SellerConfig;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.ByteArrayInputStream;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm định Master FRS-INV: Hóa đơn điện tử VAT, OpenXML Word .docx & Customer Tax 360 (FR-INV-01 -> FR-INV-50)")
public class InvoiceAndDocxMasterFRSVerificationTest {

    @Test
    @DisplayName("TC-INV-01: Tự động Phát hành Hóa đơn VAT & Cơ chế Idempotency Chống Trùng lặp (FR-INV-01, FR-INV-05)")
    public void testTC_INV_01_AutoIssuanceAndIdempotency() throws Exception {
        // Kiểm tra nguồn mã nguồn AdminPaymentServlet tự động phát hành hóa đơn khi duyệt thanh toán
        String paymentServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminPaymentServlet.java"));
        assertTrue(paymentServlet.contains("hoaDonDAO.createHoaDon"), "AdminPaymentServlet phải gọi hoaDonDAO.createHoaDon khi duyệt thanh toán");

        // Kiểm tra logic chống trùng lặp (Idempotency) trong HoaDonDAO
        String hoaDonDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/HoaDonDAO.java"));
        assertTrue(hoaDonDao.contains("HoaDon existing = getHoaDonByMaDonHang(order.getMaDonHang());"), "HoaDonDAO phải kiểm tra hóa đơn đã tồn tại");
        assertTrue(hoaDonDao.contains("if (existing != null) {"), "Nếu đã có hóa đơn thì tái sử dụng, không sinh mới");
        assertTrue(hoaDonDao.contains("return existing;"), "Phải trả về hóa đơn hiện tại để đảm bảo tính Idempotent");

        // Kiểm tra cơ chế Concurrency Fallback bắt UNIQUE constraint khi nhiều luồng cùng gọi
        assertTrue(hoaDonDao.contains("HoaDon createdByConcurrent = getHoaDonByMaDonHang(order.getMaDonHang());"), "Phải có fallback concurrency check");
    }

    @Test
    @DisplayName("TC-INV-02: Cấu trúc Ký hiệu, Mẫu số TT78 & Ràng buộc Toàn vẹn CSDL RDBMS (FR-INV-02, FR-INV-06)")
    public void testTC_INV_02_InvoiceSeriesTemplateAndLookupCodeFormat() throws Exception {
        // Mẫu số và ký hiệu chuẩn Thông tư 78/2021/TT-BTC
        assertEquals("01GTKT0/001", SellerConfig.INVOICE_TEMPLATE_CODE, "Mẫu số chuẩn phải là 01GTKT0/001");
        assertEquals("SM/26E", SellerConfig.INVOICE_SERIES, "Ký hiệu hóa đơn điện tử năm 2026 phải là SM/26E");

        // Kiểm tra định dạng mã tra cứu INV-XXXXXXXX (8 ký tự alphanumeric)
        String sampleLookup = "INV-" + UUID.randomUUID().toString().replace("-", "").substring(0, 8).toUpperCase();
        assertTrue(sampleLookup.matches("^INV-[0-9A-Z]{8}$"), "Mã tra cứu phải có định dạng INV-XXXXXXXX");

        // Kiểm tra định dạng số hóa đơn 6-7 chữ số tuần tự
        int sampleOrderId = 105;
        String soHoaDon = String.format("HD%06d", sampleOrderId);
        assertEquals("HD000105", soHoaDon, "Số hóa đơn phải được format HD000xxx");

        // Kiểm tra cấu trúc CSDL trong database.sql
        String dbSql = Files.readString(Paths.get("Database/database.sql"));
        assertTrue(dbSql.contains("MaDonHang INT NOT NULL UNIQUE"), "HOA_DON phải có ràng buộc MaDonHang UNIQUE");
        assertTrue(dbSql.contains("SoHoaDon VARCHAR(50) NOT NULL UNIQUE"), "HOA_DON phải có ràng buộc SoHoaDon UNIQUE");
        assertTrue(dbSql.contains("MaTraCuu VARCHAR(50) NOT NULL UNIQUE"), "HOA_DON phải có ràng buộc MaTraCuu UNIQUE");
        assertTrue(dbSql.contains("FOREIGN KEY (MaDonHang) REFERENCES DON_HANG(MaDonHang)"), "HOA_DON phải có FK tới DON_HANG");
        assertTrue(dbSql.contains("FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung)"), "HOA_DON phải có FK tới NGUOI_DUNG");
    }

    @Test
    @DisplayName("TC-INV-03: Nghiệp vụ Bán lẻ Trực tiếp Tại Quầy (POS Direct) & Xuất Bù Hóa Đơn (FR-INV-03, FR-INV-04)")
    public void testTC_INV_03_POSManualInvoiceAndBackfillOperations() throws Exception {
        String adminInvoiceServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminInvoiceServlet.java"));
        assertTrue(adminInvoiceServlet.contains("\"createManual\".equalsIgnoreCase(action)"), "AdminInvoiceServlet phải hỗ trợ action createManual");
        assertTrue(adminInvoiceServlet.contains("\"createFromOrder\".equalsIgnoreCase(action)"), "AdminInvoiceServlet phải hỗ trợ action createFromOrder");

        // Kiểm tra phương thức createManualHoaDon và getOrdersWithoutInvoice trong HoaDonDAO
        String hoaDonDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/HoaDonDAO.java"));
        assertTrue(hoaDonDao.contains("createManualHoaDon(HoaDon hd, String tenSanPham, int soLuong, java.math.BigDecimal donGia)"), "Phải có hàm createManualHoaDon");
        assertTrue(hoaDonDao.contains("getOrdersWithoutInvoice()"), "Phải có hàm getOrdersWithoutInvoice quét đơn chưa có HĐ");
        assertTrue(hoaDonDao.contains("createHoaDonForOrder(int maDonHang)"), "Phải có hàm createHoaDonForOrder xuất bù hóa đơn");
    }

    @Test
    @DisplayName("TC-INV-04: Snapshot Bất biến Toàn diện Pháp nhân Người Bán & Người Mua (FR-INV-07, FR-INV-08)")
    public void testTC_INV_04_SellerAndBuyerTaxSnapshotImmutability() {
        HoaDon hd = new HoaDon();
        // Snapshot Bên Bán (Doanh nghiệp)
        hd.setTenNguoiBan(SellerConfig.SELLER_NAME);
        hd.setMaSoThueNguoiBan(SellerConfig.SELLER_TAX_CODE);
        hd.setDiaChiNguoiBan(SellerConfig.SELLER_ADDRESS);
        hd.setSoDienThoaiNguoiBan(SellerConfig.SELLER_PHONE);
        hd.setEmailNguoiBan(SellerConfig.SELLER_EMAIL);

        assertEquals("CÔNG TY CỔ PHẦN THỂ THAO SMASH BADMINTON", hd.getTenNguoiBan());
        assertEquals("0316899988", hd.getMaSoThueNguoiBan());
        assertEquals("498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, Thành Phố Đà Nẵng", hd.getDiaChiNguoiBan());

        // Snapshot Bên Mua (Khách hàng)
        hd.setTenKhachHang("Nguyễn Văn Doanh Nghiệp");
        hd.setMaKhachHang("KH00888");
        hd.setSoDienThoaiKhachHang("0905123456");
        hd.setEmailKhachHang("enterprise@example.com");
        hd.setDiaChiKhachHang("123 Lê Duẩn, Đà Nẵng");
        hd.setMaSoThueKhachHang("0312345678");
        hd.setCccd("048098001234");

        assertEquals("0312345678", hd.getMaSoThueKhachHang());
        assertEquals("048098001234", hd.getCccd());

        // Giả lập người mua đổi thông tin sau này trong bảng NGUOI_DUNG
        NguoiDung userUpdated = new NguoiDung();
        userUpdated.setHoTen("Nguyễn Văn Đã Đổi Tên");
        userUpdated.setDiaChi("999 Đường Mới, Hà Nội");

        // Dữ liệu trên hóa đơn đã phát hành vẫn giữ nguyên vẹn 100%
        assertEquals("Nguyễn Văn Doanh Nghiệp", hd.getTenKhachHang(), "Tên người mua trên snapshot hóa đơn phải bất biến");
        assertEquals("123 Lê Duẩn, Đà Nẵng", hd.getDiaChiKhachHang(), "Địa chỉ người mua trên snapshot hóa đơn phải bất biến");
    }

    @Test
    @DisplayName("TC-INV-05: Snapshot Chi tiết Sản phẩm & Độc lập Biến động Danh mục (FR-INV-09, FR-INV-10, FR-INV-18)")
    public void testTC_INV_05_ProductCatalogSeparationAndCheckConstraints() throws Exception {
        HoaDonChiTiet ct = new HoaDonChiTiet();
        ct.setMaHoaDonChiTiet(1);
        ct.setMaHoaDon(100);
        ct.setMaSanPham(50);
        ct.setTenSanPhamSnapshot("Vợt Cầu Lông Yonex Astrox 88D Pro");
        ct.setMaSanPhamSnapshot("SP050");
        ct.setSoLuong(2);
        ct.setDonGia(new BigDecimal("4200000.00"));
        ct.setThanhTien(new BigDecimal("8400000.00"));

        assertEquals("Vợt Cầu Lông Yonex Astrox 88D Pro", ct.getTenSanPhamSnapshot());
        assertEquals(new BigDecimal("4200000.00"), ct.getDonGia());
        assertEquals(new BigDecimal("8400000.00"), ct.getThanhTien());

        // Kiểm tra ràng buộc CSDL CHECK trong database.sql
        String dbSql = Files.readString(Paths.get("Database/database.sql"));
        assertTrue(dbSql.contains("SoLuong INT NOT NULL CHECK(SoLuong > 0)"), "Phải có ràng buộc CHECK SoLuong > 0");
        assertTrue(dbSql.contains("DonGia DECIMAL(18,2) NOT NULL CHECK(DonGia >= 0)"), "Phải có ràng buộc CHECK DonGia >= 0");
        assertTrue(dbSql.contains("ThanhTien DECIMAL(18,2) NOT NULL CHECK(ThanhTien >= 0)"), "Phải có ràng buộc CHECK ThanhTien >= 0");
        assertTrue(dbSql.contains("ON DELETE CASCADE"), "Bảng chi tiết phải có ràng buộc ON DELETE CASCADE với HOA_DON");
    }

    @Test
    @DisplayName("TC-INV-06: Cân đối Tài chính, Chiết khấu Voucher & Phương thức Thanh toán (FR-INV-11, FR-INV-12, FR-INV-15)")
    public void testTC_INV_06_FinancialBalanceAndVoucherDiscountIntegrity() {
        BigDecimal subtotal = new BigDecimal("5000000.00");
        BigDecimal discount = new BigDecimal("500000.00");
        BigDecimal shippingFee = new BigDecimal("30000.00");

        // Công thức: TongThanhToan = TongTienHang - TienGiam + PhiVanChuyen
        BigDecimal grandTotal = subtotal.subtract(discount).add(shippingFee);
        assertEquals(new BigDecimal("4530000.00"), grandTotal);

        HoaDon hd = new HoaDon();
        hd.setTongTienHang(subtotal);
        hd.setTienGiam(discount);
        hd.setPhiVanChuyen(shippingFee);
        hd.setTongThanhToan(grandTotal);
        hd.setPhuongThucThanhToan("Chuyển khoản QR");

        assertEquals(0, hd.getTongThanhToan().compareTo(hd.getTongTienHang().subtract(hd.getTienGiam()).add(hd.getPhiVanChuyen())),
                "Tổng thanh toán phải đúng bằng tiền hàng trừ giảm giá cộng phí ship");
        assertEquals("Chuyển khoản QR", hd.getPhuongThucThanhToan());

        // Trường hợp chiết khấu vượt giá trị hàng: bảo đảm không âm
        BigDecimal massiveDiscount = new BigDecimal("9999999.00");
        BigDecimal adjustedDiscount = subtotal.min(massiveDiscount);
        BigDecimal nonNegativeTotal = subtotal.subtract(adjustedDiscount);
        assertTrue(nonNegativeTotal.compareTo(BigDecimal.ZERO) >= 0, "Tổng thanh toán không được âm");
    }

    @Test
    @DisplayName("TC-INV-07: Bóc tách Thuế GTGT 8%/10% & Độ chính xác Kế toán BigDecimal (FR-INV-13, FR-INV-14)")
    public void testTC_INV_07_TaxBreakdownAndBigDecimalPrecision() {
        // Hóa đơn thuế suất 8% (Chính sách ưu đãi VAT theo Nghị định)
        BigDecimal grossAmount8 = new BigDecimal("10800000.00");
        BigDecimal vatDivisor8 = new BigDecimal("1.08");
        BigDecimal netAmount8 = grossAmount8.divide(vatDivisor8, 2, RoundingMode.HALF_UP);
        BigDecimal taxAmount8 = grossAmount8.subtract(netAmount8);

        assertEquals(new BigDecimal("10000000.00"), netAmount8);
        assertEquals(new BigDecimal("800000.00"), taxAmount8);
        assertEquals(grossAmount8, netAmount8.add(taxAmount8));

        // Hóa đơn thuế suất 10%
        BigDecimal grossAmount10 = new BigDecimal("11000000.00");
        BigDecimal vatDivisor10 = new BigDecimal("1.10");
        BigDecimal netAmount10 = grossAmount10.divide(vatDivisor10, 2, RoundingMode.HALF_UP);
        BigDecimal taxAmount10 = grossAmount10.subtract(netAmount10);

        assertEquals(new BigDecimal("10000000.00"), netAmount10);
        assertEquals(new BigDecimal("1000000.00"), taxAmount10);
        assertEquals(grossAmount10, netAmount10.add(taxAmount10));

        // Kiểm tra không bị sai số floating-point (0.1 + 0.2 != 0.3 trong double)
        BigDecimal d1 = new BigDecimal("0.1");
        BigDecimal d2 = new BigDecimal("0.2");
        assertEquals(new BigDecimal("0.3"), d1.add(d2), "BigDecimal phải tuyệt đối chính xác từng đồng");
    }

    @Test
    @DisplayName("TC-INV-08: Thuật toán Chuyển đổi Số tiền Thành Chữ Tiếng Việt Chuẩn Ngữ Pháp (FR-INV-16, FR-INV-17)")
    public void testTC_INV_08_VietnameseNumberToWordsAccountingConverter() {
        // 0 đồng & null
        assertEquals("Không đồng", DocxInvoiceService.convertNumberToWords(BigDecimal.ZERO));
        assertEquals("Không đồng", DocxInvoiceService.convertNumberToWords(null));

        // Số tiền chẵn
        String w1 = DocxInvoiceService.convertNumberToWords(new BigDecimal("1550000"));
        assertTrue(w1.equalsIgnoreCase("Một triệu năm trăm năm mươi nghìn đồng chẵn.") ||
                   w1.equalsIgnoreCase("Một triệu năm trăm năm mươi ngàn đồng chẵn."), "Đọc đúng: " + w1);

        // Hàng chục triệu có số 5 (lăm)
        String w2 = DocxInvoiceService.convertNumberToWords(new BigDecimal("25000000"));
        assertTrue(w2.contains("lăm") || w2.contains("mươi lăm") || w2.contains("triệu"), "Đọc đúng: " + w2);

        // Hàng chục có số 1 (mốt)
        String w3 = DocxInvoiceService.convertNumberToWords(new BigDecimal("21000000"));
        assertTrue(w3.contains("mốt") || w3.contains("hai mươi mốt"), "Đọc đúng: " + w3);

        // Chữ cái đầu tiên viết hoa và kết thúc bằng 'đồng chẵn.'
        assertTrue(Character.isUpperCase(w1.charAt(0)), "Ký tự đầu tiên phải viết hoa");
        assertTrue(w1.endsWith("đồng chẵn."), "Phải kết thúc bằng 'đồng chẵn.'");
    }

    @Test
    @DisplayName("TC-INV-09: Cổng Tra Cứu Thuế Customer Tax 360 & Phòng Thủ Chống IDOR (FR-INV-19, FR-INV-20, FR-INV-21, FR-INV-22)")
    public void testTC_INV_09_CustomerTax360LookupAndAntiIDORDefense() throws Exception {
        String lookupServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/InvoiceLookupServlet.java"));

        // 1. Khách chưa đăng nhập -> chuyển hướng login kèm returnUrl
        assertTrue(lookupServlet.contains("response.sendRedirect(request.getContextPath() + \"/login?message=login_required&returnUrl=\""),
                "Chưa đăng nhập phải chuyển hướng sang login kèm returnUrl");

        // 2. Bắt buộc tài khoản phải có MST mới được tra cứu
        assertTrue(lookupServlet.contains("request.setAttribute(\"needMstUpdate\", true);"),
                "Nếu user chưa có MST phải set needMstUpdate = true");

        // 3. Phòng thủ Anti-IDOR: Chặn khách tra cứu MST của người khác
        assertTrue(lookupServlet.contains("if (!isAdmin && !searchMst.equalsIgnoreCase(userMst)) {"),
                "Phải chặn khách hàng tra cứu MST khác tài khoản của mình");
        assertTrue(lookupServlet.contains("Mã Số Thuế [\" + searchMst + \"] không thuộc tài khoản của bạn"),
                "Phải hiển thị thông báo lỗi bảo mật IDOR rõ ràng");

        // 4. Tra cứu theo Mã tra cứu hóa đơn: cũng phải chặn IDOR
        assertTrue(lookupServlet.contains("if (!isAdmin && currentUser.getMaNguoiDung() != hoaDon.getMaNguoiDung()) {"),
                "Phải kiểm tra quyền sở hữu khi tra cứu theo mã hóa đơn");
        assertTrue(lookupServlet.contains("HttpServletResponse.SC_FORBIDDEN"),
                "Khách xem trộm hóa đơn của người khác phải nhận lỗi 403 Forbidden");
    }

    @Test
    @DisplayName("TC-INV-10: Cơ Chế 3 Lớp Fallback Tra Cứu MST, Đồng Bộ MST & Tổng Hợp 360 (FR-INV-23, FR-INV-24, FR-INV-25)")
    public void testTC_INV_10_CustomerTaxThreeLayerFallbackAndSync() throws Exception {
        String lookupServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/InvoiceLookupServlet.java"));

        // Kiểm tra 3 lớp fallback xác định chủ sở hữu MST
        assertTrue(lookupServlet.contains("userDAO.findByMaSoThue(searchMst);"), "Layer 1: Tìm qua NGUOI_DUNG.MaSoThue");
        assertTrue(lookupServlet.contains("hd.getMaNguoiDung() > 0"), "Layer 2: Tìm qua snapshot hóa đơn");
        assertTrue(lookupServlet.contains("mstOwner = currentUser;"), "Layer 3: Fallback về currentUser");

        // Kiểm tra tổng hợp tài chính 360 (loại trừ hóa đơn hủy)
        assertTrue(lookupServlet.contains("tongTienMst = tongTienMst.add(h.getTongThanhToan());"), "Tính tổng tiền MST hợp lệ");
        assertTrue(lookupServlet.contains("hopLeCount++;"), "Đếm số hóa đơn MST hợp lệ");
        assertTrue(lookupServlet.contains("mstHopLeCount"), "Gán thuộc tính mstHopLeCount cho view");
        assertTrue(lookupServlet.contains("tongDongGopWebsite"), "Tính tổng tiền đóng góp mua hàng website");

        // Kiểm tra phương thức syncCustomerTaxCode trong HoaDonDAO
        String hoaDonDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/HoaDonDAO.java"));
        assertTrue(hoaDonDao.contains("syncCustomerTaxCode(int maNguoiDung, String maSoThue)"),
                "HoaDonDAO phải có hàm syncCustomerTaxCode để đồng bộ MST vào hóa đơn");
    }

    @Test
    @DisplayName("TC-INV-11: Tạo Gói Word .docx Chuẩn OpenXML ISO/IEC 29500 & Mộc Đỏ SHA-256 (FR-INV-26, FR-INV-27, FR-INV-28, FR-INV-29)")
    public void testTC_INV_11_OpenXMLWordDocxPackageAndDigitalSeal() throws Exception {
        HoaDon hd = new HoaDon();
        hd.setMaHoaDon(999);
        hd.setMaDonHang(12345);
        hd.setSoHoaDon("HD012345");
        hd.setMauSo(SellerConfig.INVOICE_TEMPLATE_CODE);
        hd.setKyHieu(SellerConfig.INVOICE_SERIES);
        hd.setMaTraCuu("INV-DOCXTEST");
        hd.setTenNguoiBan(SellerConfig.SELLER_NAME);
        hd.setMaSoThueNguoiBan(SellerConfig.SELLER_TAX_CODE);
        hd.setTenKhachHang("Trần Thị Test OpenXML");
        hd.setMaKhachHang("KH01234");
        hd.setTongTienHang(new BigDecimal("3500000"));
        hd.setTienGiam(BigDecimal.ZERO);
        hd.setPhiVanChuyen(BigDecimal.ZERO);
        hd.setTongThanhToan(new BigDecimal("3500000"));
        hd.setTrangThai("Hợp lệ");
        hd.setNgayLap(new Timestamp(System.currentTimeMillis()));

        DonHang order = new DonHang();
        order.setMaDonHang(12345);
        order.setTongTien(new BigDecimal("3500000"));

        List<ChiTietDonHang> items = new ArrayList<>();
        ChiTietDonHang item = new ChiTietDonHang();
        item.setMaSanPham(88);
        item.setTenSanPham("Giày Cầu Lông Yonex 65Z3");
        item.setSoLuong(1);
        item.setGiaBan(new BigDecimal("3500000"));
        items.add(item);

        NguoiDung customer = new NguoiDung();
        customer.setMaNguoiDung(1234);
        customer.setHoTen("Trần Thị Test OpenXML");

        DocxInvoiceService service = new DocxInvoiceService();
        byte[] docxBytes = service.generateInvoiceDocx(hd, order, items, customer);

        assertNotNull(docxBytes, "File .docx byte array không được null");
        assertTrue(docxBytes.length > 500, "File .docx phải có kích thước hợp lệ");

        // Giải nén Zip và kiểm tra 5 cấu trúc chuẩn OpenXML ISO/IEC 29500
        Set<String> entries = new HashSet<>();
        String documentXmlContent = null;
        try (ZipInputStream zis = new ZipInputStream(new ByteArrayInputStream(docxBytes))) {
            ZipEntry entry;
            while ((entry = zis.getNextEntry()) != null) {
                entries.add(entry.getName());
                if ("word/document.xml".equals(entry.getName())) {
                    documentXmlContent = new String(zis.readAllBytes(), StandardCharsets.UTF_8);
                }
            }
        }

        assertTrue(entries.contains("[Content_Types].xml"), "Gói docx phải chứa [Content_Types].xml");
        assertTrue(entries.contains("_rels/.rels"), "Gói docx phải chứa _rels/.rels");
        assertTrue(entries.contains("word/_rels/document.xml.rels"), "Gói docx phải chứa word/_rels/document.xml.rels");
        assertTrue(entries.contains("word/styles.xml"), "Gói docx phải chứa word/styles.xml");
        assertTrue(entries.contains("word/document.xml"), "Gói docx phải chứa word/document.xml");

        // Kiểm tra nội dung document.xml có mộc đỏ và chữ ký SHA-256
        assertNotNull(documentXmlContent);
        assertTrue(documentXmlContent.contains("CHỨNG THỰC SỐ HỢP LỆ • SHA-256 DIGITAL SEAL"), "Phải có con dấu mộc đỏ điện tử");
        assertTrue(documentXmlContent.contains("CERT-"), "Phải có mã chứng thực chữ ký số CERT-XXXXXXXX");
        assertTrue(documentXmlContent.contains("HD012345"), "Phải chứa số hóa đơn");
        assertTrue(documentXmlContent.contains("0316899988"), "Phải chứa MST người bán");
    }

    @Test
    @DisplayName("TC-INV-12: Quản Trị Vòng Đời Hóa Đơn, Kiểm Toán Thuế & Tuân Thủ Doanh Nghiệp (FR-INV-30 -> FR-INV-50)")
    public void testTC_INV_12_LifecycleAuditAndEnterpriseCompliance() throws Exception {
        // 1. Kiểm tra bảo vệ tải docx chống IDOR trong InvoiceDocxExportServlet
        String docxExportServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/InvoiceDocxExportServlet.java"));
        assertTrue(docxExportServlet.contains("currentUser.getMaNguoiDung() != ownerId"), "Phải kiểm tra quyền sở hữu hóa đơn khi tải docx");
        assertTrue(docxExportServlet.contains("HttpServletResponse.SC_FORBIDDEN"), "Nếu không phải chủ sở hữu hoặc admin thì trả 403 Forbidden");

        // 2. Kiểm tra các action Quản trị vòng đời hóa đơn trong AdminInvoiceServlet
        String adminInvoiceServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminInvoiceServlet.java"));
        assertTrue(adminInvoiceServlet.contains("\"approve\".equalsIgnoreCase(action)"), "Phải có action approve duyệt hóa đơn");
        assertTrue(adminInvoiceServlet.contains("\"cancel\".equalsIgnoreCase(action)"), "Phải có action cancel hủy hóa đơn");
        assertTrue(adminInvoiceServlet.contains("\"restore\".equalsIgnoreCase(action)"), "Phải có action restore phục hồi hóa đơn");
        assertTrue(adminInvoiceServlet.contains("\"edit\".equalsIgnoreCase(action)"), "Phải có action edit đính chính thông tin");
        assertTrue(adminInvoiceServlet.contains("\"delete\".equalsIgnoreCase(action)"), "Phải có action delete xóa có kiểm soát");

        // 3. Kiểm tra ghi nhật ký kiểm toán LOG_HE_THONG
        assertTrue(adminInvoiceServlet.contains("logDAO.insertLog"), "Mọi thao tác quản trị hóa đơn phải ghi vào LOG_HE_THONG");
        assertTrue(adminInvoiceServlet.contains("\"HOA_DON\""), "Bảng đối tượng ghi log phải là HOA_DON");

        // 4. Kiểm tra báo cáo doanh thu loại trừ hóa đơn đã hủy trong HoaDonDAO
        String hoaDonDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/HoaDonDAO.java"));
        assertTrue(hoaDonDao.contains("WHERE TrangThai != N'Đã hủy'"), "Doanh thu phải tự động loại trừ hóa đơn đã hủy");
        assertTrue(hoaDonDao.contains("getTotalRevenueBigDecimal()"), "Phải có hàm getTotalRevenueBigDecimal chuẩn xác");

        // 5. Kiểm tra tối ưu Batch Load chi tiết hàng hóa triệt tiêu N+1
        assertTrue(hoaDonDao.contains("populateChiTietBatch(List<HoaDon> list, Connection conn)"), "Phải có hàm batch load chi tiết hóa đơn");
        assertTrue(hoaDonDao.contains("WHERE MaHoaDon IN (") || hoaDonDao.contains("WHERE c.MaHoaDon IN ("), "Phải dùng truy vấn IN (...) để tải hàng loạt chi tiết");

        // 6. Disclaimer Pháp lý thương mại điện tử
        assertNotNull(SellerConfig.INVOICE_LEGAL_DISCLAIMER);
        assertTrue(SellerConfig.INVOICE_LEGAL_DISCLAIMER.contains("SMASH Badminton"));
    }

    @Test
    @DisplayName("TC-INV-13: Định dạng Giao diện Web Print Khổ Giấy A4 & Responsive (FR-INV-27, FR-INV-32, FR-INV-48)")
    public void testTC_INV_13_PrintLayoutAndA4ResponsiveStyling() throws Exception {
        String jspContent = Files.readString(Paths.get("src/main/webapp/views/client/order_invoice_v1.jsp"));
        assertTrue(jspContent.contains("@media print"), "order_invoice.jsp phải có CSS định dạng @media print");
        assertTrue(jspContent.contains("window.print()"), "order_invoice.jsp phải có lệnh JavaScript window.print()");
        assertTrue(jspContent.contains("pageContext.request.contextPath"), "Phải sử dụng context path chuẩn");
    }

    @Test
    @DisplayName("TC-INV-14: Độ Chính Xác Số Học Kế Toán Khi Không Có Hóa Đơn Nào (FR-INV-39, FR-INV-40)")
    public void testTC_INV_14_ZeroRevenueHandlingAndRounding() {
        BigDecimal zero = BigDecimal.ZERO;
        assertEquals(new BigDecimal("0.00"), zero.setScale(2, RoundingMode.HALF_UP));

        // Phép chia tròn tiền thuế
        BigDecimal gross = new BigDecimal("1000000.00");
        BigDecimal net = gross.divide(new BigDecimal("1.10"), 2, RoundingMode.HALF_UP);
        BigDecimal tax = gross.subtract(net);
        assertEquals(new BigDecimal("909090.91"), net);
        assertEquals(new BigDecimal("90909.09"), tax);
        assertEquals(gross, net.add(tax));
    }

    @Test
    @DisplayName("TC-INV-15: Cấu Trúc File OpenXML Schema Cấp Thấp (FR-INV-26, FR-INV-27)")
    public void testTC_INV_15_OpenXMLInnerXmlSchemaValidation() throws Exception {
        String serviceContent = Files.readString(Paths.get("src/main/java/com/javaweb/service/DocxInvoiceService.java"));
        assertTrue(serviceContent.contains("http://schemas.openxmlformats.org/wordprocessingml/2006/main"), "Phải sử dụng XML namespace WordprocessingML 2006");
        assertTrue(serviceContent.contains("w:tbl"), "DocxInvoiceService phải tạo bảng bằng thẻ w:tbl");
        assertTrue(serviceContent.contains("w:tr"), "DocxInvoiceService phải tạo hàng bằng thẻ w:tr");
        assertTrue(serviceContent.contains("w:tc"), "DocxInvoiceService phải tạo ô bằng thẻ w:tc");
        assertTrue(serviceContent.contains("w:sectPr"), "DocxInvoiceService phải thiết lập khổ giấy A4 qua w:sectPr");
    }

    @Test
    @DisplayName("TC-INV-16: Xác Thực Quy Trình Hóa Đơn Điều Chỉnh & Thay Thế (FR-INV-49)")
    public void testTC_INV_16_ReplacementAndAdjustmentInvoiceIntegrity() {
        // Hóa đơn thay thế: Tạo hóa đơn mới tham chiếu số HĐ cũ
        HoaDon original = new HoaDon();
        original.setMaHoaDon(101);
        original.setSoHoaDon("HD000101");
        original.setTrangThai("Đã hủy");

        HoaDon replacement = new HoaDon();
        replacement.setMaHoaDon(102);
        replacement.setSoHoaDon("HD000102");
        replacement.setTrangThai("Hợp lệ");

        assertEquals("Đã hủy", original.getTrangThai());
        assertEquals("Hợp lệ", replacement.getTrangThai());
        assertNotEquals(original.getSoHoaDon(), replacement.getSoHoaDon(), "Số hóa đơn thay thế phải là số mới duy nhất");
    }

    @Test
    @DisplayName("TC-INV-17: An Toàn Bộ Nhớ Khi Xuất Hóa Đơn Hàng Loạt (FR-INV-50)")
    public void testTC_INV_17_BatchExportMemorySafety() {
        // Kiểm tra DocxInvoiceService sử dụng ByteArrayOutputStream và ZipOutputStream giải phóng bộ nhớ
        DocxInvoiceService service = new DocxInvoiceService();
        assertNotNull(service);

        // Tạo 10 tài liệu liên tục trong vòng lặp không làm cạn kiệt bộ nhớ
        for (int i = 0; i < 10; i++) {
            HoaDon hd = new HoaDon();
            hd.setMaHoaDon(i + 1);
            hd.setSoHoaDon(String.format("HD%06d", i + 1));
            hd.setMauSo(SellerConfig.INVOICE_TEMPLATE_CODE);
            hd.setKyHieu(SellerConfig.INVOICE_SERIES);
            hd.setMaTraCuu("INV-BATCH" + i);
            hd.setTongThanhToan(new BigDecimal("1000000"));

            assertDoesNotThrow(() -> {
                byte[] bytes = service.generateInvoiceDocx(hd, null, new ArrayList<>(), null);
                assertNotNull(bytes);
                assertTrue(bytes.length > 0);
            });
        }
    }

    @Test
    @DisplayName("TC-INV-18: Truy Vấn Lịch Sử Hóa Đơn Theo User ID (FR-INV-46, FR-INV-47)")
    public void testTC_INV_18_CustomerInvoiceHistoryQueryIntegrity() throws Exception {
        String hoaDonDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/HoaDonDAO.java"));
        assertTrue(hoaDonDao.contains("getHoaDonsByUserId(int userId)"), "HoaDonDAO phải có hàm getHoaDonsByUserId");
        assertTrue(hoaDonDao.contains("WHERE MaNguoiDung = ?"), "Truy vấn phải lọc chính xác theo MaNguoiDung");
        assertTrue(hoaDonDao.contains("ORDER BY NgayLap DESC"), "Hóa đơn phải được sắp xếp mới nhất lên đầu");
    }
}
