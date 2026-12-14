package com.javaweb.test;

import com.javaweb.utils.CSRFUtils;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class CSRFUtilsTest {

    @Test
    @DisplayName("CSRFUtils: Sinh mã token hợp lệ không rỗng")
    public void testGenerateToken() {
        String token1 = CSRFUtils.generateRawToken();
        String token2 = CSRFUtils.generateRawToken();

        assertNotNull(token1);
        assertNotNull(token2);
        assertFalse(token1.trim().isEmpty());
        assertNotEquals(token1, token2, "Hai token sinh ra liên tiếp phải khác nhau");
    }

    @Test
    @DisplayName("CSRFUtils: Xác thực token hợp lệ")
    public void testValidateValidToken() {
        String token = CSRFUtils.generateRawToken();
        assertTrue(CSRFUtils.validateToken(token, token));
    }

    @Test
    @DisplayName("CSRFUtils: Từ chối token không khớp hoặc null")
    public void testValidateInvalidToken() {
        String token = CSRFUtils.generateRawToken();
        assertFalse(CSRFUtils.validateToken(token, "invalid_token"));
        assertFalse(CSRFUtils.validateToken(token, null));
        assertFalse(CSRFUtils.validateToken(null, token));
        assertFalse(CSRFUtils.validateToken(null, null));
    }
}
