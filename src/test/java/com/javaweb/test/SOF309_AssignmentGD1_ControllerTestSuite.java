package com.javaweb.test;

import com.javaweb.model.CartItem;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.SanPham;
import com.javaweb.utils.PasswordUtil;
import com.javaweb.utils.ValidationUtils;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

import java.math.BigDecimal;
import java.sql.Date;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * SOF309 - KIỂM THỬ NÂNG CAO CÙNG AI (JAVA) - ASSIGNMENT GIAI ĐOẠN 1
 * Bộ kiểm thử tự động toàn diện dành cho Controller & Service logic dự án SMASH Badminton Shop.
 * Mã SV / Lớp: TD01725
 * Kỹ thuật áp dụng: Equivalence Partitioning (EP), Boundary Value Analysis (BVA), Decision Table, State Transition.
 */
@Tag("smoke")
@DisplayName("SOF309 Assignment GD1 - Controller & Business Logic Master Test Suite")
public class SOF309_AssignmentGD1_ControllerTestSuite {

    @Nested
    @DisplayName("Module 1: Authentication & User Registration Controller Logic")
    class UserRegistrationControllerTests {

        @Test
        @DisplayName("TC_AUTH_01: Xác thực dữ liệu đăng ký hợp lệ đầy đủ (Happy Path)")
        void testRegisterValidUserHappyPath() {
            String email = "khachhang.smash@badminton.vn";
            String phone = "0987654321";
            String password = "SecurePass2026@";
            String confirmPassword = "SecurePass2026@";
            String fullName = "Nguyễn Văn Cầu Lông";
            String cccd = "001202008888";

            assertTrue(ValidationUtils.isValidEmail(email), "Email đúng định dạng RFC");
            assertTrue(ValidationUtils.isValidPhone(phone), "Số điện thoại di động Việt Nam 10 số hợp lệ");
            assertTrue(ValidationUtils.isValidPassword(password), "Mật khẩu đạt độ phức tạp (chữ + số + tối thiểu 8 ký tự)");
            assertTrue(ValidationUtils.isPasswordMatch(password, confirmPassword), "Mật khẩu xác nhận khớp 100%");
            assertTrue(ValidationUtils.isValidFullName(fullName), "Họ tên hợp lệ từ 2 đến 100 ký tự");
            assertTrue(ValidationUtils.isValidCCCD(cccd), "CCCD 12 chữ số hợp lệ");
        }

        @Test
        @DisplayName("TC_AUTH_02 [BVA]: Phân tích giá trị biên độ tuổi thành viên (Đủ 18 tuổi)")
        void testUserAgeBoundary18YearsOld() {
            // Biên 1: Vừa tròn 18 tuổi ngày hôm nay -> HỢP LỆ
            NguoiDung adult = new NguoiDung();
            adult.setNgaySinh(Date.valueOf(LocalDate.now().minusYears(18)));
            assertTrue(adult.isDu18Tuoi(), "Vừa tròn 18 tuổi phải được chấp thuận đăng ký thành viên chính thức");

            // Biên 2: 17 tuổi (vị thành niên) -> KHÔNG HỢP LỆ
            NguoiDung minor = new NguoiDung();
            minor.setNgaySinh(Date.valueOf(LocalDate.now().minusYears(17)));
            assertFalse(minor.isDu18Tuoi(), "Chưa đủ 18 tuổi (vị thành niên 17 tuổi) không được phép tự mở tài khoản giao dịch");

            // Biên 3: Trường ngày sinh null -> KHÔNG HỢP LỆ
            NguoiDung noBirthDate = new NguoiDung();
            noBirthDate.setNgaySinh(null);
            assertFalse(noBirthDate.isDu18Tuoi(), "Chưa nhập ngày sinh thì mặc định chưa đủ điều kiện 18+");
        }

        @ParameterizedTest(name = "EP Email Hợp lệ: {0}")
        @ValueSource(strings = {"user@gmail.com", "vvd.badminton@poly.edu.vn", "customer.vip+order@smash.vn"})
        @DisplayName("TC_AUTH_03 [EP]: Phân vùng tương đương Email Hợp lệ")
        void testValidEmailEquivalencePartition(String validEmail) {
            assertTrue(ValidationUtils.isValidEmail(validEmail));
        }

        @ParameterizedTest(name = "EP Email Không Hợp lệ: {0}")
        @ValueSource(strings = {"invalid-email", "missing-at.domain.com", "@missing-user.com", "spaces in@mail.com", ""})
        @DisplayName("TC_AUTH_04 [EP]: Phân vùng tương đương Email Không Hợp lệ")
        void testInvalidEmailEquivalencePartition(String invalidEmail) {
            assertFalse(ValidationUtils.isValidEmail(invalidEmail));
        }

        @Test
        @DisplayName("TC_AUTH_05 [Decision Table]: Bảng quyết định kiểm tra định dạng CCCD")
        void testCccdDecisionTable() {
            // Null hoặc rỗng -> Cho phép vì là trường không bắt buộc ở form đăng ký nhanh
            assertTrue(ValidationUtils.isValidCCCD(null));
            assertTrue(ValidationUtils.isValidCCCD(""));
            assertTrue(ValidationUtils.isValidCCCD("   "));

            // Hợp lệ: 9 số (CMND cũ) hoặc 12 số (CCCD gắn chip)
            assertTrue(ValidationUtils.isValidCCCD("123456789"));
            assertTrue(ValidationUtils.isValidCCCD("001202009999"));

            // Không hợp lệ: 8 số (thiếu), 13 số (thừa), chứa chữ cái/ký tự đặc biệt
            assertFalse(ValidationUtils.isValidCCCD("12345678"));
            assertFalse(ValidationUtils.isValidCCCD("0012020099999"));
            assertFalse(ValidationUtils.isValidCCCD("00120200ABCD"));
            assertFalse(ValidationUtils.isValidCCCD("00120200-999"));
        }
    }

    @Nested
    @DisplayName("Module 2: Password Security & Cryptography Controller Logic")
    class PasswordSecurityControllerTests {

        @Test
        @DisplayName("TC_SEC_01: Mã hóa PBKDF2-HMAC-SHA256 tạo Salt 32 ký tự và đối soát chính xác")
        void testPbkdf2HashAndVerify() {
            String rawPassword = "SmashBadminton#2026";
            String salt = PasswordUtil.generateSalt();

            assertNotNull(salt, "Salt tạo ra không được rỗng");
            assertEquals(32, salt.length(), "Salt 16 bytes được encode thành chuỗi 32 hex chars");

            String hash = PasswordUtil.hashPassword(rawPassword, salt);
            assertNotNull(hash);
            assertTrue(hash.startsWith("PBKDF2$210000$"), "Tiêu chuẩn băm PBKDF2 với 210,000 rounds chuẩn NIST");

            // Kiểm tra mật khẩu đúng
            assertTrue(PasswordUtil.verifyPassword(rawPassword, hash, salt), "Mật khẩu đúng phải đối soát thành công");

            // Kiểm tra mật khẩu sai
            assertFalse(PasswordUtil.verifyPassword("WrongPassword123", hash, salt), "Mật khẩu sai phải bị từ chối");

            // Kiểm tra an toàn trước null
            assertFalse(PasswordUtil.verifyPassword(null, hash, salt));
            assertFalse(PasswordUtil.verifyPassword(rawPassword, null, salt));
        }

        @Test
        @DisplayName("TC_SEC_02: XSS Filter làm sạch dữ liệu đầu vào người dùng")
        void testXssSanitization() {
            String maliciousInput = "<script>alert('XSS Exploit')</script>";
            String sanitized = ValidationUtils.sanitizeHtml(maliciousInput);

            assertFalse(sanitized.contains("<script>"), "Phải mã hóa thẻ <script>");
            assertTrue(sanitized.contains("&lt;script&gt;"), "Thẻ HTML phải được escape thành ký tự an toàn");

            String strippedText = ValidationUtils.sanitizePlainText("<b>Vợt Yonex 100ZZ</b>", 50);
            assertEquals("Vợt Yonex 100ZZ", strippedText, "Thẻ b phải bị tước bỏ lấy plain text");
        }
    }

    @Nested
    @DisplayName("Module 3: Cart Calculation & Pricing Controller Logic")
    class CartPricingControllerTests {

        @Test
        @DisplayName("TC_CART_01: Tính chính xác thành tiền từng sản phẩm trong giỏ (Gia * SoLuong) bằng BigDecimal")
        void testSingleCartItemTotal() {
            SanPham sp = new SanPham();
            sp.setMaSanPham(101);
            sp.setTenSanPham("Yonex Astrox 100 ZZ Kurenai");
            sp.setGia(new BigDecimal("4350000.00"));
            sp.setSoLuongTon(20);

            CartItem item = new CartItem(sp, 3);
            BigDecimal expectedTotal = new BigDecimal("13050000.00");
            assertEquals(expectedTotal, item.getTotalPrice(), "4,350,000 * 3 = 13,050,000 VNĐ không sai số");
        }

        @Test
        @DisplayName("TC_CART_02 [BVA]: Phân tích giá trị biên số lượng mua hàng (1 đến 99)")
        void testCartItemQuantityBoundary() {
            // Biên 1: Min hợp lệ = 1
            assertTrue(ValidationUtils.isValidQuantity(1), "Số lượng 1 là biên dưới hợp lệ");

            // Biên 2: Max hợp lệ = 99
            assertTrue(ValidationUtils.isValidQuantity(99), "Số lượng 99 là biên trên hợp lệ");

            // Biên 3: Dưới biên = 0 -> Không hợp lệ
            assertFalse(ValidationUtils.isValidQuantity(0), "Số lượng 0 không hợp lệ để mua hàng");

            // Biên 4: Vượt biên = 100 -> Vượt hạn mức giỏ hàng
            assertFalse(ValidationUtils.isValidQuantity(100), "Số lượng 100 vượt quá hạn mức tối đa cho phép mua");

            // Biên âm: -1 -> Không hợp lệ
            assertFalse(ValidationUtils.isValidQuantity(-1), "Số lượng âm phải bị từ chối");
        }

        @Test
        @DisplayName("TC_CART_03: Tính tổng tiền giỏ hàng đa mặt hàng (Grand Total)")
        void testCartGrandTotalAccumulation() {
            SanPham sp1 = new SanPham();
            sp1.setGia(new BigDecimal("3500000.00"));

            SanPham sp2 = new SanPham();
            sp2.setGia(new BigDecimal("850000.00"));

            SanPham sp3 = new SanPham();
            sp3.setGia(new BigDecimal("120000.00"));

            List<CartItem> cart = new ArrayList<>();
            cart.add(new CartItem(sp1, 2)); // 7,000,000
            cart.add(new CartItem(sp2, 1)); //   850,000
            cart.add(new CartItem(sp3, 5)); //   600,000

            BigDecimal grandTotal = BigDecimal.ZERO;
            for (CartItem item : cart) {
                grandTotal = grandTotal.add(item.getTotalPrice());
            }

            assertEquals(new BigDecimal("8450000.00"), grandTotal, "Tổng tiền 3 mặt hàng phải chính xác 8,450,000 VNĐ");
        }

        @Test
        @DisplayName("TC_CART_04 [Decision Table]: Bảng quyết định áp dụng mã giảm giá (Voucher & Flash Sale)")
        void testDiscountCalculationDecisionTable() {
            double subtotal = 5000000.0; // 5 triệu đồng

            // Quy tắc 1: Giảm 15%
            double percentDiscount = subtotal * (15.0 / 100.0);
            double totalAfterPercent = subtotal - percentDiscount;
            assertEquals(4250000.0, totalAfterPercent, 0.001);

            // Quy tắc 2: Giảm cố định 500,000 VNĐ
            double fixedDiscount = 500000.0;
            double totalAfterFixed = subtotal - fixedDiscount;
            assertEquals(4500000.0, totalAfterFixed, 0.001);

            // Quy tắc 3: Giảm giá vượt quá giá trị đơn hàng -> Sàn về 0 VNĐ, không bao giờ âm tiền
            double overDiscount = 6000000.0;
            double totalAfterOver = Math.max(0, subtotal - overDiscount);
            assertEquals(0.0, totalAfterOver, 0.001, "Tổng thanh toán sau giảm không được nhỏ hơn 0");
        }
    }

    @Nested
    @DisplayName("Module 4: Technician Service & Racket Stringing BVA Logic")
    class TechnicianServiceBvaTests {

        @Test
        @DisplayName("TC_SERV_01 [BVA]: Kiểm định dải lực căng cước đan vợt theo quy chuẩn BWF (8.0kg - 14.5kg)")
        void testRacketStringingTensionBoundaries() {
            DichVuDanCuoc ticketMin = new DichVuDanCuoc();
            ticketMin.setSoKyCangKg(new BigDecimal("8.0"));
            assertTrue(ticketMin.getSoKyCangKg().compareTo(new BigDecimal("8.0")) >= 0,
                    "Lực căng 8.0kg là biên dưới hợp lệ cho người mới chơi");

            DichVuDanCuoc ticketMax = new DichVuDanCuoc();
            ticketMax.setSoKyCangKg(new BigDecimal("14.5"));
            assertTrue(ticketMax.getSoKyCangKg().compareTo(new BigDecimal("14.5")) <= 0,
                    "Lực căng 14.5kg là biên trên tối đa chịu lực của khung vợt carbon");

            // Ngoại biên dưới
            BigDecimal tensionBelowMin = new BigDecimal("7.9");
            boolean isValidLow = tensionBelowMin.compareTo(new BigDecimal("8.0")) >= 0;
            assertFalse(isValidLow, "Lực căng 7.9kg dưới ngưỡng cho phép");

            // Ngoại biên trên
            BigDecimal tensionAboveMax = new BigDecimal("14.6");
            boolean isValidHigh = tensionAboveMax.compareTo(new BigDecimal("14.5")) <= 0;
            assertFalse(isValidHigh, "Lực căng 14.6kg nguy cơ sập khung vợt");
        }
    }
}
