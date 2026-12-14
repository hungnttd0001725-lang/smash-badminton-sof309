package com.javaweb.service;

import com.javaweb.dao.PasswordResetDAO;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.sql.Timestamp;
import java.util.Base64;

public class PasswordResetService {
    private static final PasswordResetDAO passwordResetDAO = new PasswordResetDAO();
    private static final UserDAO userDAO = new UserDAO();
    
    // Token validity: 1 hour (3600 seconds)
    private static final long TOKEN_VALIDITY_MS = 60 * 60 * 1000L;

    /**
     * Hashes token using SHA-256 before DB lookup/storage
     */
    private static String hashToken(String rawToken) {
        if (rawToken == null) return null;
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] digest = md.digest(rawToken.getBytes(StandardCharsets.UTF_8));
            return Base64.getUrlEncoder().withoutPadding().encodeToString(digest);
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 algorithm not available", e);
        }
    }

    /**
     * Generates a cryptographically secure reset token, hashes it for DB storage, and returns raw token.
     */
    public static String generateToken(String email) {
        NguoiDung user = userDAO.findByEmail(email);
        if (user == null) {
            return null;
        }

        SecureRandom secureRandom = new SecureRandom();
        byte[] tokenBytes = new byte[32];
        secureRandom.nextBytes(tokenBytes);
        String rawToken = Base64.getUrlEncoder().withoutPadding().encodeToString(tokenBytes);

        String tokenHash = hashToken(rawToken);
        Timestamp expiresAt = new Timestamp(System.currentTimeMillis() + TOKEN_VALIDITY_MS);

        boolean created = passwordResetDAO.createResetToken(user.getMaNguoiDung(), tokenHash, expiresAt);
        return created ? rawToken : null;
    }

    /**
     * Validates the given raw token. Returns associated email if valid, null otherwise.
     */
    public static String validateToken(String rawToken) {
        if (rawToken == null || rawToken.trim().isEmpty()) {
            return null;
        }
        String tokenHash = hashToken(rawToken.trim());
        Integer userId = passwordResetDAO.validateAndGetUserId(tokenHash);
        if (userId != null) {
            NguoiDung user = userDAO.findById(userId);
            if (user != null) {
                return user.getEmail();
            }
        }
        return null;
    }

    /**
     * Marks the token as used after successful password reset.
     */
    public static void removeToken(String rawToken) {
        if (rawToken != null) {
            String tokenHash = hashToken(rawToken.trim());
            passwordResetDAO.markTokenUsed(tokenHash);
        }
    }

    /**
     * Tiêu thụ token nguyên tử (single-use) và trả về userId liên kết nếu hợp lệ.
     */
    public static Integer consumeTokenAndGetUserId(String rawToken) {
        if (rawToken == null || rawToken.trim().isEmpty()) {
            return null;
        }
        String tokenHash = hashToken(rawToken.trim());
        return passwordResetDAO.consumeTokenAndGetUserId(tokenHash);
    }
}
