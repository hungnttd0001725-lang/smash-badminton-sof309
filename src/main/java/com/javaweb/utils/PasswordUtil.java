package com.javaweb.utils;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.KeySpec;

/**
 * Enterprise Production-Grade Password Utility:
 * - PBKDF2WithHmacSHA256 Key Derivation Function (OWASP compliant, NO BCrypt)
 * - 210,000 Iterations for cryptographic resistance
 * - 16 bytes (128 bits) SecureRandom salt
 * - 256-bit derived key (64 hex characters)
 * - Timing-attack resistant verification via MessageDigest.isEqual
 * - Safe one-time legacy migration from plaintext / legacy SHA-256
 */
public class PasswordUtil {

    private static final String ALGORITHM = "PBKDF2WithHmacSHA256";
    public static final int ITERATIONS = 210000;
    public static final int KEY_LENGTH = 256; // bits
    private static final SecureRandom SECURE_RANDOM = new SecureRandom();
    public static final String PREFIX = "PBKDF2$";

    public static class HashedPassword {
        private final String hash;
        private final String salt;

        public HashedPassword(String hash, String salt) {
            this.hash = hash;
            this.salt = salt;
        }

        public String getHash() { return hash; }
        public String getSalt() { return salt; }
    }

    /**
     * Sinh salt ngẫu nhiên bảo mật 16 bytes -> 32 hex chars
     */
    public static String generateSalt() {
        byte[] salt = new byte[16];
        SECURE_RANDOM.nextBytes(salt);
        return bytesToHex(salt);
    }

    /**
     * Băm mật khẩu với salt mới được sinh tự động
     */
    public static HashedPassword hashPassword(String password) {
        String salt = generateSalt();
        String hash = hashPassword(password, salt);
        return new HashedPassword(hash, salt);
    }

    /**
     * Băm mật khẩu sử dụng PBKDF2WithHmacSHA256:
     * Định dạng lưu: PBKDF2${iterations}${derivedKeyHex}
     */
    public static String hashPassword(String password, String salt) {
        if (password == null) return null;
        if (salt == null || salt.trim().isEmpty()) {
            salt = generateSalt();
        }
        try {
            byte[] saltBytes = hexToBytes(salt);
            KeySpec spec = new PBEKeySpec(password.toCharArray(), saltBytes, ITERATIONS, KEY_LENGTH);
            SecretKeyFactory factory = SecretKeyFactory.getInstance(ALGORITHM);
            byte[] hash = factory.generateSecret(spec).getEncoded();
            return PREFIX + ITERATIONS + "$" + bytesToHex(hash);
        } catch (NoSuchAlgorithmException | InvalidKeySpecException e) {
            throw new RuntimeException("Lỗi thuật toán mã hóa mật khẩu PBKDF2", e);
        }
    }

    /**
     * Kiểm tra mật khẩu:
     * 1. Đối chiếu định dạng chuẩn PBKDF2 (constant-time).
     * 2. Fallback tạm thời đối chiếu legacy SHA-256 để hỗ trợ tự động nâng cấp.
     * 3. Fallback tạm thời đối chiếu plaintext cũ để hỗ trợ tự động nâng cấp.
     */
    public static boolean verifyPassword(String plainPassword, String storedHash, String salt) {
        if (plainPassword == null || storedHash == null) {
            return false;
        }

        // 1. Kiểm tra định dạng chuẩn PBKDF2
        if (storedHash.startsWith(PREFIX)) {
            try {
                String[] parts = storedHash.split("\\$");
                if (parts.length == 3) {
                    int iter = Integer.parseInt(parts[1]);
                    String expectedHashHex = parts[2];
                    if (salt == null || salt.trim().isEmpty()) {
                        return false;
                    }
                    byte[] saltBytes = hexToBytes(salt);
                    KeySpec spec = new PBEKeySpec(plainPassword.toCharArray(), saltBytes, iter, KEY_LENGTH);
                    SecretKeyFactory factory = SecretKeyFactory.getInstance(ALGORITHM);
                    byte[] computedHash = factory.generateSecret(spec).getEncoded();
                    byte[] expectedHash = hexToBytes(expectedHashHex);
                    return MessageDigest.isEqual(computedHash, expectedHash);
                }
            } catch (Exception e) {
                return false;
            }
        }

        // 2. Fallback an toàn: Legacy Salted SHA-256 (đối với tài khoản cũ chưa migrate)
        if (salt != null && !salt.trim().isEmpty() && storedHash.length() == 64 && !storedHash.startsWith(PREFIX)) {
            try {
                MessageDigest md = MessageDigest.getInstance("SHA-256");
                String combined = plainPassword + salt;
                byte[] computedHash = md.digest(combined.getBytes(StandardCharsets.UTF_8));
                byte[] expectedHash = hexToBytes(storedHash);
                if (MessageDigest.isEqual(computedHash, expectedHash)) {
                    return true;
                }
            } catch (Exception ignored) {}
        }

        // 3. Fallback an toàn: Legacy Plain Text (đối với tài khoản cũ chưa migrate)
        if (MessageDigest.isEqual(plainPassword.getBytes(StandardCharsets.UTF_8), storedHash.getBytes(StandardCharsets.UTF_8))) {
            return true;
        }

        return false;
    }

    /**
     * Xác định tài khoản có cần tự động nâng cấp lên PBKDF2 hay không.
     * Trả về true nếu mật khẩu đang ở dạng plaintext hoặc SHA-256 cũ.
     */
     public static boolean needsMigration(String storedHash, String salt) {
         if (storedHash == null || storedHash.trim().isEmpty()) return false;
         return !storedHash.startsWith(PREFIX);
     }

     public static boolean needsMigration(String storedHash) {
         return needsMigration(storedHash, null);
     }

    /**
     * Giữ tương thích ngược với code cũ gọi isLegacyPlaintext
     */
    public static boolean isLegacyPlaintext(String storedHash, String salt) {
        return needsMigration(storedHash, salt);
    }

    public static boolean isLegacyPlaintext(String storedHash) {
        return needsMigration(storedHash, null);
    }

    public static String bytesToHex(byte[] bytes) {
        StringBuilder sb = new StringBuilder(bytes.length * 2);
        for (byte b : bytes) {
            sb.append(String.format("%02x", b));
        }
        return sb.toString();
    }

    public static byte[] hexToBytes(String hex) {
        int len = hex.length();
        byte[] data = new byte[len / 2];
        for (int i = 0; i < len; i += 2) {
            data[i / 2] = (byte) ((Character.digit(hex.charAt(i), 16) << 4)
                                 + Character.digit(hex.charAt(i+1), 16));
        }
        return data;
    }
}

