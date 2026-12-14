package com.javaweb.utils;

import java.math.BigDecimal;
import java.util.regex.Pattern;

/**
 * NFR-08: Bộ xác thực dữ liệu tập trung (Centralized Backend Validation Engine).
 * Nguồn chân lý duy nhất (Single Source of Truth) cho toàn bộ quy tắc nghiệp vụ
 * về tài khoản, mật khẩu, liên hệ, hành chính, giỏ hàng, sản phẩm và thanh toán.
 */
public final class ValidationUtils {

    private ValidationUtils() {
        // Utility class
    }

    public static final Pattern EMAIL_PATTERN =
            Pattern.compile("^[\\w.+-]+@(?:[a-zA-Z0-9-]+\\.)+[a-zA-Z]{2,}$");

    public static final Pattern PHONE_PATTERN =
            Pattern.compile("^(0[35789][0-9]{8}|0\\d{9,10})$");

    public static final Pattern PASSWORD_PATTERN =
            Pattern.compile("^(?=.*[A-Za-z])(?=.*\\d).{8,}$");

    public static final Pattern CCCD_PATTERN =
            Pattern.compile("^[0-9]{9,12}$");

    public static final Pattern TAX_CODE_PATTERN =
            Pattern.compile("^[0-9A-Za-z-]{10,14}$");

    public static final int MAX_ITEM_QUANTITY = 99;

    /**
     * Xác thực định dạng địa chỉ Email hợp lệ theo tiêu chuẩn RFC
     */
    public static boolean isValidEmail(String email) {
        if (email == null) return false;
        String trimmed = email.trim();
        return !trimmed.isEmpty() && trimmed.length() <= 100 && EMAIL_PATTERN.matcher(trimmed).matches();
    }

    /**
     * Xác thực định dạng Số điện thoại di động Việt Nam (10-11 chữ số bắt đầu bằng 0)
     */
    public static boolean isValidPhone(String phone) {
        if (phone == null) return false;
        String trimmed = phone.trim();
        return !trimmed.isEmpty() && PHONE_PATTERN.matcher(trimmed).matches();
    }

    /**
     * Xác thực độ mạnh mật khẩu (Tối thiểu 8 ký tự, gồm cả chữ cái và chữ số)
     */
    public static boolean isValidPassword(String password) {
        if (password == null) return false;
        return password.length() >= 8 && PASSWORD_PATTERN.matcher(password).matches();
    }

    /**
     * Xác thực mật khẩu xác nhận khớp 100%
     */
    public static boolean isPasswordMatch(String password, String confirmPassword) {
        if (password == null || confirmPassword == null) return false;
        return password.equals(confirmPassword);
    }

    /**
     * Xác thực số Căn cước công dân / CMND (9 đến 12 chữ số)
     */
    public static boolean isValidCCCD(String cccd) {
        if (cccd == null || cccd.trim().isEmpty()) return true; // Trường tùy chọn
        return CCCD_PATTERN.matcher(cccd.trim()).matches();
    }

    /**
     * Xác thực Mã số thuế doanh nghiệp / cá nhân (10 đến 14 ký tự)
     */
    public static boolean isValidTaxCode(String taxCode) {
        if (taxCode == null || taxCode.trim().isEmpty()) return true; // Trường tùy chọn
        return TAX_CODE_PATTERN.matcher(taxCode.trim()).matches();
    }

    /**
     * Xác thực họ và tên người dùng (Không rỗng, từ 2 đến 100 ký tự)
     */
    public static boolean isValidName(String name) {
        if (name == null) return false;
        String trimmed = name.trim();
        return trimmed.length() >= 2 && trimmed.length() <= 100;
    }

    public static boolean isValidFullName(String name) {
        return isValidName(name);
    }

    public static boolean isValidCccd(String cccd) {
        return isValidCCCD(cccd);
    }

    public static boolean isPasswordMatching(String password, String confirmPassword) {
        return isPasswordMatch(password, confirmPassword);
    }

    /**
     * Chuyển đổi chuỗi tiền tệ an toàn sang BigDecimal, xử lý định dạng dấu phẩy/chấm/ký hiệu tiền
     */
    public static BigDecimal parseCurrency(String str) {
        if (str == null || str.trim().isEmpty()) return BigDecimal.ZERO;
        String trimmed = str.trim();
        try {
            return new BigDecimal(trimmed);
        } catch (Exception e) {
            String cleaned = trimmed.replace(",", "").replace("đồng", "").replace("đ", "").replace("₫", "").replace("VND", "").trim();
            try {
                return new BigDecimal(cleaned);
            } catch (Exception ex) {
                return BigDecimal.ZERO;
            }
        }
    }

    /**
     * Xác thực số lượng mua hàng (Phải lớn hơn 0 và không vượt quá giới hạn mỗi lượt mua)
     */
    public static boolean isValidQuantity(int quantity) {
        return quantity > 0 && quantity <= MAX_ITEM_QUANTITY;
    }

    /**
     * Xác thực giá tiền (Bắt buộc không âm)
     */
    public static boolean isValidPrice(BigDecimal price) {
        return price != null && price.compareTo(BigDecimal.ZERO) >= 0;
    }

    /**
     * Xác thực số điểm đánh giá (Từ 1 đến 5 sao)
     */
    public static boolean isValidRating(int rating) {
        return rating >= 1 && rating <= 5;
    }

    /**
     * Mã hóa ký tự HTML chống Stored XSS và Reflected XSS
     */
    public static String escapeHtml(String input) {
        if (input == null) return "";
        return input.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#x27;")
                    .replace("/", "&#x2F;");
    }

    /**
     * Làm sạch văn bản người dùng nhập, loại bỏ các thẻ script/html và giới hạn độ dài
     */
    public static String sanitizePlainText(String input, int maxLength) {
        if (input == null) return "";
        String trimmed = input.trim();
        // Loại bỏ thẻ HTML thô
        String stripped = trimmed.replaceAll("<[^>]*>", "");
        if (maxLength > 0 && stripped.length() > maxLength) {
            stripped = stripped.substring(0, maxLength);
        }
        return stripped.trim();
    }

    /**
     * Làm sạch và mã hóa chuỗi an toàn chống XSS
     */
    public static String sanitizeHtml(String input) {
        if (input == null) return "";
        return escapeHtml(input.trim());
    }

    /**
     * Chuyển đổi an toàn chuỗi sang số nguyên, chống NumberFormatException
     */
    public static int parseIntSafe(String val, int defaultVal) {
        if (val == null || val.trim().isEmpty()) return defaultVal;
        try {
            return Integer.parseInt(val.trim());
        } catch (NumberFormatException e) {
            return defaultVal;
        }
    }

    /**
     * Chuyển đổi an toàn chuỗi sang BigDecimal với giá trị mặc định
     */
    public static BigDecimal parseBigDecimalSafe(String val, BigDecimal defaultVal) {
        if (val == null || val.trim().isEmpty()) return defaultVal;
        try {
            return new BigDecimal(val.trim());
        } catch (Exception e) {
            return defaultVal;
        }
    }

    /**
     * Làm sạch tên tệp ảnh tải lên, loại bỏ các ký tự nguy hiểm chống Directory Traversal
     */
    public static String sanitizeFileName(String fileName) {
        if (fileName == null) return "product_image";
        return fileName.replaceAll("[\\\\/:*?\"<>|\\.]", "_").replaceAll("\\s+", " ").trim();
    }
}
