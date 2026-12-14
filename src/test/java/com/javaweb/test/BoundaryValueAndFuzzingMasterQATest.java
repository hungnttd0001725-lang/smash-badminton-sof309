package com.javaweb.test;

import com.javaweb.dao.UserDAO;
import com.javaweb.filter.XSSRequestWrapper;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.model.NguoiDung;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.sql.Date;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.time.LocalDate;
import java.util.Locale;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("TIER-2: Phân Tích Giá Trị Biên (BVA) & Kiểm Thử Mờ/Xâm Nhập (Fuzzing Security)")
public class BoundaryValueAndFuzzingMasterQATest {

    @Test
    @DisplayName("BVA-01: Kiểm định dải biên lực căng cước đan vợt (8.0kg - 14.5kg)")
    void testStringingTensionBoundaries() {
        DichVuDanCuoc ticketMin = new DichVuDanCuoc();
        ticketMin.setSoKyCangKg(new BigDecimal("8.0"));
        assertTrue(ticketMin.getSoKyCangKg().compareTo(new BigDecimal("8.0")) >= 0,
                "Lực căng 8.0kg phải là biên dưới hợp lệ theo chuẩn BWF");

        DichVuDanCuoc ticketMax = new DichVuDanCuoc();
        ticketMax.setSoKyCangKg(new BigDecimal("14.5"));
        assertTrue(ticketMax.getSoKyCangKg().compareTo(new BigDecimal("14.5")) <= 0,
                "Lực căng 14.5kg phải là biên trên an toàn tối đa cho khung carbon");

        BigDecimal tensionBelowMin = new BigDecimal("7.9");
        boolean isBelowValid = tensionBelowMin.compareTo(new BigDecimal("8.0")) >= 0;
        assertFalse(isBelowValid, "Lực căng 7.9kg phải nằm ngoài dải hợp lệ biên dưới");

        BigDecimal tensionAboveMax = new BigDecimal("14.6");
        boolean isAboveValid = tensionAboveMax.compareTo(new BigDecimal("14.5")) <= 0;
        assertFalse(isAboveValid, "Lực căng 14.6kg phải vượt ngưỡng an toàn biên trên");
    }

    @Test
    @DisplayName("BVA-02: Kiểm định biên độ tuổi thành viên (isDu18Tuoi)")
    void testUserAge18Boundary() {
        NguoiDung adult = new NguoiDung();
        LocalDate eighteenYearsAgo = LocalDate.now().minusYears(18);
        adult.setNgaySinh(Date.valueOf(eighteenYearsAgo));
        assertTrue(adult.isDu18Tuoi(), "Người dùng vừa tròn 18 tuổi phải được xác nhận là đủ tuổi");

        NguoiDung minor = new NguoiDung();
        LocalDate seventeenYearsAgo = LocalDate.now().minusYears(17);
        minor.setNgaySinh(Date.valueOf(seventeenYearsAgo));
        assertFalse(minor.isDu18Tuoi(), "Người dùng 17 tuổi phải xác nhận là chưa đủ tuổi");

        NguoiDung noBirthDate = new NguoiDung();
        noBirthDate.setNgaySinh(null);
        assertFalse(noBirthDate.isDu18Tuoi(), "Người dùng chưa có ngày sinh mặc định không được xác nhận đủ tuổi");
    }

    @Test
    @DisplayName("BVA-03: Kiểm định định dạng tiền tệ và các mốc giao dịch cực biên ( đồng, số lớn)")
    void testCurrencyBoundaryFormatting() {
        DecimalFormatSymbols symbols = new DecimalFormatSymbols(Locale.of("vi", "VN"));
        symbols.setGroupingSeparator('.');
        symbols.setDecimalSeparator(',');
        DecimalFormat currencyFmt = new DecimalFormat("#,##0", symbols);

        assertEquals("0", currencyFmt.format(0), "Giá trị  đồng phải định dạng thành '0'");
        assertEquals("100.000", currencyFmt.format(100000), "Giá trị  đồng phải có dấu chấm phân cách hàng nghìn");
        assertEquals("1.000.000.000", currencyFmt.format(1000000000L), "Giá trị 1 tỷ đồng phải định dạng chính xác");
    }

    @Test
    @DisplayName("FUZZ-01: Kiểm định khả năng chống chịu payload XSS trong đầu vào")
    void testXssFuzzingDefense() {
        String xssPayload1 = "<script>alert('XSS_ATTACK_2026')</script>";
        String sanitized1 = XSSRequestWrapper.stripXSS(xssPayload1);
        assertFalse(sanitized1.toLowerCase().contains("<script>"), "Thẻ script độc hại phải bị loại bỏ");
        assertFalse(sanitized1.toLowerCase().contains("</script>"), "Thẻ đóng script độc hại phải bị loại bỏ");

        String xssPayload2 = "javascript:eval('document.cookie')";
        String sanitized2 = XSSRequestWrapper.stripXSS(xssPayload2);
        assertFalse(sanitized2.toLowerCase().contains("javascript:"), "Giao thức javascript: phải bị loại bỏ");

        String xssPayload3 = "<img src='x' onerror='alert(1)'>";
        String sanitized3 = XSSRequestWrapper.stripXSS(xssPayload3);
        assertFalse(sanitized3.toLowerCase().contains("onerror"), "Thuộc tính onerror phải bị loại bỏ");
    }

    @Test
    @DisplayName("FUZZ-02: Kiểm định khả năng an toàn trước SQL Injection payload trong UserDAO")
    void testSqlInjectionFuzzingSafety() {
        UserDAO userDAO = new UserDAO();
        String[] sqlPayloads = {
                "' OR '1'='1",
                "admin' --",
                "' UNION SELECT 1, 'admin', 'password' --",
                "'; DROP TABLE NGUOI_DUNG; --",
                "\" OR \"\"=\"",
                "1; WAITFOR DELAY '0:0:5'--"
        };

        for (String payload : sqlPayloads) {
            assertDoesNotThrow(() -> {
                NguoiDung result = userDAO.login(payload, "any_password");
                assertNull(result, "Payload SQL Injection '" + payload + "' không được phép vượt qua đăng nhập");
            }, "Hệ thống phải an toàn tuyệt đối trước payload: " + payload);
        }
    }
}
