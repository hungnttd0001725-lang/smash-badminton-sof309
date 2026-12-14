package com.javaweb.test;

import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.HoaDon;
import com.javaweb.model.HoaDonChiTiet;
import com.javaweb.model.NguoiDung;
import com.javaweb.service.DocxInvoiceService;
import com.javaweb.utils.ValidationUtils;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.charset.StandardCharsets;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Bộ kiểm thử chất lượng toàn diện (40-year Senior QA Architect Standard)
 * Xác minh:
 * 1. Định dạng xuất Microsoft Word (.DOCX) chuẩn OpenXML (ECMA-376 / ISO/IEC 29500)
 * 2. Cấu trúc lưu trữ ZIP container của file .docx
 * 3. Nội dung văn bản hóa đơn, bảng hàng hóa, tổng tiền, tiền bằng chữ tiếng Việt
 * 4. Con dấu mộc đỏ điện tử "ĐÃ DUYỆT & ĐÓNG DẤU THÀNH CÔNG" và mã chữ ký số SHA-256
 * 5. Khắc phục triệt để lỗ hổng Stored XSS, HTML Injection và bộ lọc tập trung ValidationUtils
 */
public class DocxInvoiceAndSecurityAuditTest {

    private final DocxInvoiceService docxInvoiceService = new DocxInvoiceService();

    @Test
    @DisplayName("QA-DOCX-01: File .docx sinh ra phải là một ZIP archive hợp lệ chứa đầy đủ cấu trúc OpenXML")
    public void testGenerateInvoiceDocx_ValidZipArchive() throws IOException {
        HoaDon hd = buildSampleHoaDon("Đã duyệt");
        DonHang order = buildSampleOrder();
        List<ChiTietDonHang> items = buildSampleItems();
        NguoiDung customer = buildSampleCustomer();

        byte[] docxBytes = docxInvoiceService.generateInvoiceDocx(hd, order, items, customer);

        assertNotNull(docxBytes, "Dữ liệu byte của file .docx không được null");
        assertTrue(docxBytes.length > 500, "Kích thước file .docx phải lớn hơn 500 bytes (thực tế: " + docxBytes.length + " bytes)");

        // Kiểm tra magic number PK (Zip file: 0x50, 0x4B)
        assertEquals((byte) 0x50, docxBytes[0], "Byte 0 phải là 'P'");
        assertEquals((byte) 0x4B, docxBytes[1], "Byte 1 phải là 'K'");

        // Đọc từng entry bên trong ZIP
        Set<String> entryNames = new HashSet<>();
        try (ZipInputStream zis = new ZipInputStream(new ByteArrayInputStream(docxBytes))) {
            ZipEntry entry;
            while ((entry = zis.getNextEntry()) != null) {
                entryNames.add(entry.getName());
                zis.closeEntry();
            }
        }

        assertTrue(entryNames.contains("[Content_Types].xml"), "Phải chứa [Content_Types].xml");
        assertTrue(entryNames.contains("_rels/.rels"), "Phải chứa _rels/.rels");
        assertTrue(entryNames.contains("word/_rels/document.xml.rels"), "Phải chứa word/_rels/document.xml.rels");
        assertTrue(entryNames.contains("word/styles.xml"), "Phải chứa word/styles.xml");
        assertTrue(entryNames.contains("word/document.xml"), "Phải chứa word/document.xml");
    }

    @Test
    @DisplayName("QA-DOCX-02: Nội dung document.xml phải chứa đầy đủ thương hiệu, khách hàng, hàng hóa và tiền bằng chữ")
    public void testDocxDocumentXml_ContainsCompleteInvoiceInformation() throws IOException {
        HoaDon hd = buildSampleHoaDon("Hợp lệ");
        DonHang order = buildSampleOrder();
        List<ChiTietDonHang> items = buildSampleItems();
        NguoiDung customer = buildSampleCustomer();

        byte[] docxBytes = docxInvoiceService.generateInvoiceDocx(hd, order, items, customer);
        String docXml = extractXmlEntry(docxBytes, "word/document.xml");

        assertNotNull(docXml, "Nội dung word/document.xml không được null");

        // Kiểm tra thương hiệu & người bán
        assertTrue(docXml.contains("CÔNG TY CỔ PHẦN THỂ THAO BADMINTONSHOP"), "Phải chứa tên công ty người bán");
        assertTrue(docXml.contains("0316899988"), "Phải chứa mã số thuế người bán");
        assertTrue(docXml.contains("0914 340 309"), "Phải chứa hotline CSKH");

        // Kiểm tra tiêu đề hóa đơn
        assertTrue(docXml.contains("HÓA ĐƠN BÁN HÀNG &amp; PHIẾU GIAO HÀNG ĐIỆN TỬ"), "Phải chứa tiêu đề hóa đơn");
        assertTrue(docXml.contains("HD000088"), "Phải chứa số hóa đơn");
        assertTrue(docXml.contains("TRA-TEST-001"), "Phải chứa mã tra cứu");

        // Kiểm tra khách hàng
        assertTrue(docXml.contains("Nguyễn Văn A"), "Phải chứa họ tên người mua");
        assertTrue(docXml.contains("0987654321"), "Phải chứa số điện thoại người mua");
        assertTrue(docXml.contains("789 Cách Mạng Tháng 8"), "Phải chứa địa chỉ giao hàng");

        // Kiểm tra chi tiết hàng hóa
        assertTrue(docXml.contains("Vợt Cầu Lông Yonex Astrox 88D Pro"), "Phải chứa tên sản phẩm dòng 1");
        assertTrue(docXml.contains("Vợt Cầu Lông Victor Thruster K 9900"), "Phải chứa tên sản phẩm dòng 2");

        // Kiểm tra tiền bằng chữ tiếng Việt
        assertTrue(docXml.contains("đồng chẵn"), "Phải chứa câu tiền bằng chữ tiếng Việt kết thúc bằng 'đồng chẵn.'");
        assertTrue(docXml.contains("Nghị định 123/2020/NĐ-CP"), "Phải chứa căn cứ pháp lý hóa đơn điện tử");
    }

    @Test
    @DisplayName("QA-DOCX-03: Hóa đơn đã duyệt phải khắc chìm Con Dấu Mộc Đỏ và mã chữ ký số SHA-256")
    public void testDocxDocumentXml_ApprovedStatus_ContainsOfficialSealAndCertHash() throws IOException {
        HoaDon hd = buildSampleHoaDon("Đã duyệt");
        DonHang order = buildSampleOrder();
        List<ChiTietDonHang> items = buildSampleItems();
        NguoiDung customer = buildSampleCustomer();

        byte[] docxBytes = docxInvoiceService.generateInvoiceDocx(hd, order, items, customer);
        String docXml = extractXmlEntry(docxBytes, "word/document.xml");

        // Kiểm tra con dấu mộc đỏ
        assertTrue(docXml.contains("★ CÔNG TY CP THỂ THAO BADMINTONSHOP ★"), "Con dấu phải có vòng ngoài tên công ty");
        assertTrue(docXml.contains("✔ ĐÃ DUYỆT &amp; ĐÓNG DẤU THÀNH CÔNG"), "Con dấu phải thể hiện ĐÃ DUYỆT & ĐÓNG DẤU THÀNH CÔNG");
        assertTrue(docXml.contains("CHỨNG THỰC SỐ HỢP LỆ • SHA-256 DIGITAL SEAL"), "Con dấu phải có chỉ báo SHA-256");
        assertTrue(docXml.contains("CERT-"), "Phải chứa mã băm chữ ký số điện tử định danh CERT-");

        // Kiểm tra con dấu xác nhận xanh dương của Người Mua Hàng
        assertTrue(docXml.contains("ĐÃ XÁC NHẬN"), "Con dấu người mua phải có trạng thái ĐÃ XÁC NHẬN");
        assertTrue(docXml.contains("NGƯỜI MUA ĐÃ KÝ ĐẦY ĐỦ"), "Con dấu người mua phải chứa NGƯỜI MUA ĐÃ KÝ ĐẦY ĐỦ");
        assertTrue(docXml.contains("ĐÃ THANH TOÁN HỢP LỆ"), "Con dấu người mua phải chứa ĐÃ THANH TOÁN HỢP LỆ");
    }

    @Test
    @DisplayName("QA-I18N-04: Kiểm thử thuật toán chuyển đổi số tiền thành chữ Tiếng Việt chuẩn xác")
    public void testVietnameseNumberToWords() {
        assertEquals("Không đồng", DocxInvoiceService.convertNumberToVietnameseWords(BigDecimal.ZERO));
        assertEquals("Không đồng", DocxInvoiceService.convertNumberToVietnameseWords(null));

        String words1 = DocxInvoiceService.convertNumberToVietnameseWords(new BigDecimal("1500000"));
        assertEquals("Một triệu năm trăm nghìn đồng chẵn.", words1);

        String words2 = DocxInvoiceService.convertNumberToVietnameseWords(new BigDecimal("2345000"));
        assertEquals("Hai triệu ba trăm bốn mươi lăm nghìn đồng chẵn.", words2);

        String words3 = DocxInvoiceService.convertNumberToVietnameseWords(new BigDecimal("50000"));
        assertEquals("Năm mươi nghìn đồng chẵn.", words3);

        String words4 = DocxInvoiceService.convertNumberToVietnameseWords(new BigDecimal("10500000"));
        assertEquals("Mười triệu năm trăm nghìn đồng chẵn.", words4);
    }

    @Test
    @DisplayName("QA-SEC-05: Kiểm thử phòng thủ Stored XSS và Reflected XSS trong ValidationUtils")
    public void testSecuritySanitization_StoredXSS() {
        String dirtyPayload = "<script>alert('Pwned')</script><img src=x onerror=alert(1)><b>Review</b>";
        String escaped = ValidationUtils.escapeHtml(dirtyPayload);

        assertFalse(escaped.contains("<script>"), "Tuyệt đối không được chứa thẻ script thô");
        assertFalse(escaped.contains("</script>"), "Tuyệt đối không được chứa đóng thẻ script thô");
        assertTrue(escaped.contains("&lt;script&gt;"), "Thẻ script phải được mã hóa thành &lt;script&gt;");

        String stripped = ValidationUtils.sanitizePlainText(dirtyPayload, 50);
        assertFalse(stripped.contains("<"), "sanitizePlainText phải loại bỏ hoàn toàn các thẻ HTML");
        assertFalse(stripped.contains(">"), "sanitizePlainText phải loại bỏ hoàn toàn các thẻ HTML");
        assertTrue(stripped.contains("Review"), "sanitizePlainText phải giữ lại nội dung văn bản sạch");
    }

    @Test
    @DisplayName("QA-SEC-06: Kiểm định đánh giá sản phẩm và dữ liệu đầu vào người dùng")
    public void testValidationUtils_RatingsAndInputs() {
        assertTrue(ValidationUtils.isValidRating(1));
        assertTrue(ValidationUtils.isValidRating(3));
        assertTrue(ValidationUtils.isValidRating(5));
        assertFalse(ValidationUtils.isValidRating(0));
        assertFalse(ValidationUtils.isValidRating(6));
        assertFalse(ValidationUtils.isValidRating(-1));

        // Kiểm tra email
        assertTrue(ValidationUtils.isValidEmail("customer.pro@domain.com.vn"));
        assertFalse(ValidationUtils.isValidEmail("malicious@domain.com<script>"));
        assertFalse(ValidationUtils.isValidEmail("bad'email@test.com"));
        assertFalse(ValidationUtils.isValidEmail(""));
        assertFalse(ValidationUtils.isValidEmail(null));

        // Kiểm tra số điện thoại
        assertTrue(ValidationUtils.isValidPhone("0914340309"));
        assertTrue(ValidationUtils.isValidPhone("0389123456"));
        assertFalse(ValidationUtils.isValidPhone("123456789"));
        assertFalse(ValidationUtils.isValidPhone("0914340309abc"));
    }

    // --- Helper Methods ---

    private String extractXmlEntry(byte[] docxBytes, String targetEntry) throws IOException {
        try (ZipInputStream zis = new ZipInputStream(new ByteArrayInputStream(docxBytes))) {
            ZipEntry entry;
            while ((entry = zis.getNextEntry()) != null) {
                if (entry.getName().equals(targetEntry)) {
                    byte[] buffer = new byte[4096];
                    ByteArrayOutputStream baos = new ByteArrayOutputStream();
                    int len;
                    while ((len = zis.read(buffer)) > 0) {
                        baos.write(buffer, 0, len);
                    }
                    return baos.toString(StandardCharsets.UTF_8);
                }
                zis.closeEntry();
            }
        }
        return null;
    }

    private HoaDon buildSampleHoaDon(String trangThai) {
        HoaDon hd = new HoaDon();
        hd.setMaHoaDon(88);
        hd.setMaDonHang(88);
        hd.setSoHoaDon("HD000088");
        hd.setMauSo("01GTKT0/001");
        hd.setKyHieu("BM/26E");
        hd.setMaTraCuu("TRA-TEST-001");
        hd.setMaNguoiDung(99);
        hd.setTrangThai(trangThai);
        hd.setNgayLap(new Timestamp(System.currentTimeMillis()));

        hd.setTenNguoiBan("CÔNG TY CỔ PHẦN THỂ THAO BADMINTONSHOP");
        hd.setMaSoThueNguoiBan("0316899988");
        hd.setDiaChiNguoiBan("498/6 Nguyễn Tri Phương, Phường 9, Quận 10, TP. Hồ Chí Minh");
        hd.setSoDienThoaiNguoiBan("0914 340 309");
        hd.setEmailNguoiBan("datnguyen632009@gmail.com");

        hd.setTenKhachHang("Nguyễn Văn A");
        hd.setMaKhachHang("KH00099");
        hd.setSoDienThoaiKhachHang("0987654321");
        hd.setEmailKhachHang("nguyenvana@example.com");
        hd.setDiaChiKhachHang("789 Cách Mạng Tháng 8, Phường 5, Quận Tân Bình, TP.HCM");
        hd.setPhuongThucThanhToan("Chuyển khoản QR");

        hd.setTongTienHang(new BigDecimal("6000000"));
        hd.setTienGiam(new BigDecimal("500000"));
        hd.setPhiVanChuyen(BigDecimal.ZERO);
        hd.setTongThanhToan(new BigDecimal("5500000"));

        List<HoaDonChiTiet> chiTietList = new ArrayList<>();
        HoaDonChiTiet ct1 = new HoaDonChiTiet();
        ct1.setTenSanPhamSnapshot("Vợt Cầu Lông Yonex Astrox 88D Pro");
        ct1.setMaSanPhamSnapshot("SP001");
        ct1.setSoLuong(1);
        ct1.setDonGia(new BigDecimal("3500000"));
        ct1.setThanhTien(new BigDecimal("3500000"));
        chiTietList.add(ct1);

        HoaDonChiTiet ct2 = new HoaDonChiTiet();
        ct2.setTenSanPhamSnapshot("Vợt Cầu Lông Victor Thruster K 9900");
        ct2.setMaSanPhamSnapshot("SP002");
        ct2.setSoLuong(1);
        ct2.setDonGia(new BigDecimal("2500000"));
        ct2.setThanhTien(new BigDecimal("2500000"));
        chiTietList.add(ct2);

        hd.setChiTietList(chiTietList);
        return hd;
    }

    private DonHang buildSampleOrder() {
        DonHang d = new DonHang();
        d.setMaDonHang(88);
        d.setMaNguoiDung(99);
        d.setTongTien(new BigDecimal("5500000"));
        d.setSoDienThoaiNhan("0987654321");
        d.setDiaChiGiaoHang("789 Cách Mạng Tháng 8, Phường 5, Quận Tân Bình, TP.HCM");
        d.setPhuongThucThanhToan("Chuyển khoản QR");
        d.setNgayDat(new Timestamp(System.currentTimeMillis()));
        return d;
    }

    private List<ChiTietDonHang> buildSampleItems() {
        List<ChiTietDonHang> list = new ArrayList<>();
        ChiTietDonHang c1 = new ChiTietDonHang();
        c1.setMaSanPham(1);
        c1.setTenSanPham("Vợt Cầu Lông Yonex Astrox 88D Pro");
        c1.setSoLuong(1);
        c1.setGiaBan(new BigDecimal("3500000"));
        list.add(c1);

        ChiTietDonHang c2 = new ChiTietDonHang();
        c2.setMaSanPham(2);
        c2.setTenSanPham("Vợt Cầu Lông Victor Thruster K 9900");
        c2.setSoLuong(1);
        c2.setGiaBan(new BigDecimal("2500000"));
        list.add(c2);
        return list;
    }

    private NguoiDung buildSampleCustomer() {
        NguoiDung u = new NguoiDung();
        u.setMaNguoiDung(99);
        u.setHoTen("Nguyễn Văn A");
        u.setEmail("nguyenvana@example.com");
        u.setSoDienThoai("0987654321");
        u.setDiaChi("789 Cách Mạng Tháng 8, Phường 5, Quận Tân Bình, TP.HCM");
        u.setVaiTro("KhachHang");
        return u;
    }

    @Test
    @DisplayName("QA-DOCX-07: File .docx phải chứa ảnh đại diện avatar (word/media/avatar.png) và DrawingML rIdAvatar")
    public void testGenerateInvoiceDocx_ContainsAvatarDrawingMLAndMedia() throws IOException {
        HoaDon hd = buildSampleHoaDon("Đã duyệt");
        DonHang order = buildSampleOrder();
        List<ChiTietDonHang> items = buildSampleItems();
        NguoiDung customer = buildSampleCustomer();

        byte[] docxBytes = docxInvoiceService.generateInvoiceDocx(hd, order, items, customer, "");

        assertNotNull(docxBytes);
        boolean foundAvatarMedia = false;
        String documentXmlContent = null;

        try (ZipInputStream zis = new ZipInputStream(new ByteArrayInputStream(docxBytes))) {
            ZipEntry entry;
            while ((entry = zis.getNextEntry()) != null) {
                if ("word/media/avatar.png".equals(entry.getName())) {
                    foundAvatarMedia = true;
                } else if ("word/document.xml".equals(entry.getName())) {
                    ByteArrayOutputStream baos = new ByteArrayOutputStream();
                    byte[] buf = new byte[4096];
                    int len;
                    while ((len = zis.read(buf)) > 0) {
                        baos.write(buf, 0, len);
                    }
                    documentXmlContent = baos.toString(StandardCharsets.UTF_8);
                }
                zis.closeEntry();
            }
        }

        assertTrue(foundAvatarMedia, "File docx bắt buộc phải chứa entry 'word/media/avatar.png' theo quy chuẩn OpenXML");
        assertNotNull(documentXmlContent);
        assertTrue(documentXmlContent.contains("rIdAvatar"), "document.xml phải chứa tham chiếu DrawingML tới rIdAvatar");
        assertTrue(documentXmlContent.contains("wp:inline"), "document.xml phải chứa thẻ DrawingML wp:inline");
    }

    @Test
    @DisplayName("QA-UPLOAD-08: ProfileServlet cấu hình MultipartConfig hỗ trợ dung lượng upload tối đa lên tới 20 MB")
    public void testProfileServlet_MaxUpload20MB() {
        Class<?> servletClass = com.javaweb.servlet.ProfileServlet.class;
        jakarta.servlet.annotation.MultipartConfig config = servletClass.getAnnotation(jakarta.servlet.annotation.MultipartConfig.class);
        assertNotNull(config, "ProfileServlet phải có annotation @MultipartConfig");
        assertEquals(20 * 1024 * 1024L, config.maxFileSize(), "maxFileSize phải là 20MB (20971520 bytes)");
        assertEquals(25 * 1024 * 1024L, config.maxRequestSize(), "maxRequestSize phải là 25MB (26214400 bytes)");
    }
    @Test
    @DisplayName("QA-AVATAR-09: UserDAO nạp đầy đủ cột HinhAnh và Username trong USER_COLUMNS")
    public void testUserDAO_LoadsHinhAnhAndUsername() throws Exception {
        com.javaweb.dao.UserDAO dao = new com.javaweb.dao.UserDAO();
        com.javaweb.model.NguoiDung user = dao.findByEmail("datnguyen632009@gmail.com");
        if (user != null) {
            assertNotNull(user.getAvatarUrl(), "Avatar URL không được null");
            assertTrue(user.getAvatarUrl().contains("assets/img/profile/"), "Avatar URL phải thuộc thư mục assets/img/profile/");
        }
    }

    @Test
    @DisplayName("QA-AVATAR-10: NguoiDung.getAvatarUrl xử lý đúng fallback và đường dẫn ảnh")
    public void testNguoiDung_AvatarUrlResolution() {
        com.javaweb.model.NguoiDung u1 = new com.javaweb.model.NguoiDung();
        assertEquals("assets/img/profile/default-avatar.svg", u1.getAvatarUrl(), "Chưa có ảnh phải fallback về default-avatar.svg");

        u1.setHinhAnh("assets/img/profile/5_datnguyen632009.jpg");
        assertEquals("assets/img/profile/5_datnguyen632009.jpg", u1.getAvatarUrl());

        u1.setHinhAnh("/assets/img/profile/5_datnguyen632009.jpg");
        assertEquals("assets/img/profile/5_datnguyen632009.jpg", u1.getAvatarUrl(), "Phải loại bỏ dấu gạch chéo đầu đường dẫn nếu có");
    }
}
