package com.javaweb.test;

import com.javaweb.constant.PaymentStatus;
import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.utils.AvatarUtil;
import com.javaweb.utils.CSRFUtils;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Bộ kiểm thử tự động toàn diện Master QA Audit Hardening (Enterprise v2.0):
 * 1. Kiểm định Magic Bytes tệp Upload (chống WebShell / Polyglot).
 * 2. Kiểm định Tính tuần tự của Mã Bảo Hành Laser (BH000001, BH000002...).
 * 3. Kiểm định Tính nhất quán của Enum Trạng thái Thanh toán (PaymentStatus).
 * 4. Kiểm định Định dạng Serial Khắc Laser 4 chữ + 3 số (APAC742, YNEX...).
 * 5. Kiểm định Bảo mật CSRF Token cho Admin & Người dùng.
 */
public class MasterAuditHardeningTest {

    @Test
    @DisplayName("Bảo mật File Upload: Magic Bytes xác thực hợp lệ PNG, JPEG, GIF, WebP và từ chối mã độc")
    public void testAvatarMagicBytesValidation() {
        // PNG Header: 89 50 4E 47
        byte[] validPng = new byte[]{(byte) 0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00};
        assertTrue(AvatarUtil.isValidImageBytes(validPng), "PNG Header chuẩn phải được chấp nhận");

        // JPEG Header: FF D8 FF
        byte[] validJpeg = new byte[]{(byte) 0xFF, (byte) 0xD8, (byte) 0xFF, (byte) 0xE0, 0x00, 0x10, 0x4A, 0x46};
        assertTrue(AvatarUtil.isValidImageBytes(validJpeg), "JPEG Header chuẩn phải được chấp nhận");

        // GIF Header: GIF8
        byte[] validGif = new byte[]{'G', 'I', 'F', '8', '9', 'a', 0x01, 0x00};
        assertTrue(AvatarUtil.isValidImageBytes(validGif), "GIF Header chuẩn phải được chấp nhận");

        // WebP Header: RIFF....WEBP
        byte[] validWebp = new byte[]{'R', 'I', 'F', 'F', 0x20, 0x00, 0x00, 0x00, 'W', 'E', 'B', 'P'};
        assertTrue(AvatarUtil.isValidImageBytes(validWebp), "WebP Header chuẩn phải được chấp nhận");

        // Fake Image / WebShell script
        byte[] maliciousJsp = "<% out.println(\"Webshell\"); %>".getBytes();
        assertFalse(AvatarUtil.isValidImageBytes(maliciousJsp), "Tệp script JSP giả mạo phải bị từ chối");

        // Null / Short binary
        assertFalse(AvatarUtil.isValidImageBytes(null), "Null byte array phải bị từ chối");
        assertFalse(AvatarUtil.isValidImageBytes(new byte[]{1, 2, 3}), "Byte array quá ngắn phải bị từ chối");
    }

    @Test
    @DisplayName("Bảo hành Điện tử: Mã Bảo Hành Sản Phẩm format chuẩn tuần tự BH000001, BH000002...")
    public void testSequentialWarrantyFormatting() {
        BaoHanhSanPham w1 = new BaoHanhSanPham();
        w1.setMaBaoHanh(1);
        assertEquals("BH000001", w1.getMaPhieuBaoHanh(), "Đơn hàng đầu tiên sản phẩm 1 phải là BH000001");

        BaoHanhSanPham w2 = new BaoHanhSanPham();
        w2.setMaBaoHanh(2);
        assertEquals("BH000002", w2.getMaPhieuBaoHanh(), "Sản phẩm 2 phải là BH000002");

        BaoHanhSanPham w3 = new BaoHanhSanPham();
        w3.setMaBaoHanh(3);
        assertEquals("BH000003", w3.getMaPhieuBaoHanh(), "Sản phẩm 3 phải là BH000003");

        BaoHanhSanPham w18 = new BaoHanhSanPham();
        w18.setMaBaoHanh(18);
        assertEquals("BH000018", w18.getMaPhieuBaoHanh(), "Mã ID 18 phải sinh chính xác BH000018");

        BaoHanhSanPham w9999 = new BaoHanhSanPham();
        w9999.setMaBaoHanh(9999);
        assertEquals("BH009999", w9999.getMaPhieuBaoHanh(), "Mã ID 9999 phải sinh chính xác BH009999");

        BaoHanhSanPham wCustom = new BaoHanhSanPham();
        wCustom.setMaBaoHanh(7); // Giả lập trường hợp DB Identity là 7 do test chạy trước đó
        wCustom.setMaPhieuBaoHanh("BH000001"); // Mã nghiệp vụ chuẩn tuần tự
        assertEquals("BH000001", wCustom.getMaPhieuBaoHanh(), "MaPhieuBaoHanh tuần tự nghiệp vụ phải luôn được ưu tiên hơn DB auto-increment ID");
    }

    @Test
    @DisplayName("Dữ liệu Trạng Thái: PaymentStatus tương thích chuẩn có dấu và hỗ trợ legacy không dấu")
    public void testPaymentStatusEnumConsistency() {
        // Chuẩn có dấu
        PaymentStatus pending = PaymentStatus.fromString("Chờ xác nhận");
        assertEquals(PaymentStatus.PENDING_CONFIRMATION, pending);
        assertEquals("Chờ xác nhận", pending.getValue());

        PaymentStatus paid = PaymentStatus.fromString("Đã thanh toán");
        assertEquals(PaymentStatus.PAID, paid);
        assertEquals("Đã thanh toán", paid.getValue());

        PaymentStatus rejected = PaymentStatus.fromString("Từ chối");
        assertEquals(PaymentStatus.REJECTED, rejected);

        // Hỗ trợ legacy không dấu để không gãy đối soát
        PaymentStatus legacyPending = PaymentStatus.fromString("Cho xac nhan");
        assertEquals(PaymentStatus.PENDING_CONFIRMATION, legacyPending);

        assertTrue(PaymentStatus.isValid("Chờ xác nhận"));
        assertTrue(PaymentStatus.isValid("Cho xac nhan"));
        assertTrue(PaymentStatus.isValid("Đã thanh toán"));
        assertFalse(PaymentStatus.isValid("TRANG_THAI_KHONG_TON_TAI"));
    }

    @Test
    @DisplayName("Laser Serial Generator: Sinh đúng định dạng 4 ký tự in hoa + 3 chữ số")
    public void testBaoHanhLaserSerialFormat() {
        String apacsSerial = BaoHanhSanPhamDAO.generateLaserSerial4Letters3Digits("Apacs", "Apacs Z Ziggler");
        assertNotNull(apacsSerial);
        assertTrue(apacsSerial.startsWith("APAC"), "Thương hiệu Apacs phải bắt đầu bằng APAC");
        assertEquals(7, apacsSerial.length(), "Độ dài mã serial laser phải đúng 7 ký tự (4 chữ + 3 số)");
        assertTrue(apacsSerial.substring(4).matches("\\d{3}"), "3 ký tự cuối phải là 3 chữ số");

        String yonexSerial = BaoHanhSanPhamDAO.generateLaserSerial4Letters3Digits("Yonex", "Yonex Astrox 88D Pro");
        assertNotNull(yonexSerial);
        assertTrue(yonexSerial.startsWith("YNEX"), "Thương hiệu Yonex phải bắt đầu bằng YNEX");
        assertEquals(7, yonexSerial.length());
        assertTrue(yonexSerial.substring(4).matches("\\d{3}"));
    }

    @Test
    @DisplayName("Tuần tự hóa Mã Tra Cứu Bảo Hành (Serial Laser) 4 ký tự + 4 số tuần tự theo thương hiệu")
    public void testSequentialLaserSerialAndBrandPrefix() {
        BaoHanhSanPhamDAO dao = new BaoHanhSanPhamDAO();
        // Kiểm tra tiền tố thương hiệu chuẩn
        assertEquals("APAC", BaoHanhSanPhamDAO.getBrandPrefix("Apacs", "Apacs Z Ziggler"));
        assertEquals("YNEX", BaoHanhSanPhamDAO.getBrandPrefix("Yonex", "Yonex Astrox 88D Pro"));
        assertEquals("VICT", BaoHanhSanPhamDAO.getBrandPrefix("Victor", "Victor Auraspeed 90K II"));
        assertEquals("LNIN", BaoHanhSanPhamDAO.getBrandPrefix("Li-Ning", "Li-Ning Aeronaut 9000C"));
        assertEquals("MIZU", BaoHanhSanPhamDAO.getBrandPrefix("Mizuno", "Mizuno Caliber AF"));

        // Khi khởi tạo hệ thống từ đầu (không có kết nối hoặc bảng trống), số thứ tự đầu tiên luôn bắt đầu từ 0001
        assertEquals("APAC0001", dao.generateNextLaserSerial(null, "Apacs", "Apacs Z Ziggler"));
        assertEquals("YNEX0001", dao.generateNextLaserSerial(null, "Yonex", "Yonex Astrox 88D Pro"));
        assertEquals("VICT0001", dao.generateNextLaserSerial(null, "Victor", "Victor Auraspeed 90K II"));
        assertEquals("LNIN0001", dao.generateNextLaserSerial(null, "Li-Ning", "Li-Ning Aeronaut 9000C"));
        assertEquals("MIZU0001", dao.generateNextLaserSerial(null, "Mizuno", "Mizuno Caliber AF"));
        assertEquals("BH000001", dao.generateNextMaPhieuBaoHanh(null));
    }

    @Test
    @DisplayName("An Ninh CSRF: Xác thực token hợp lệ và chặn đứng CSRF giả mạo")
    public void testCSRFTokenSecurity() {
        String validToken = CSRFUtils.generateRawToken();
        assertNotNull(validToken);

        // Token trùng khớp -> Pass
        assertTrue(CSRFUtils.validateToken(validToken, validToken));

        // Token giả mạo hoặc rỗng -> Chặn 100%
        assertFalse(CSRFUtils.validateToken(validToken, "hacker_tampered_token"));
        assertFalse(CSRFUtils.validateToken(validToken, ""));
        assertFalse(CSRFUtils.validateToken(validToken, null));
    }
}

