package com.javaweb.test;

import com.javaweb.utils.PasswordUtil;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class PasswordUtilTest {

    @Test
    public void testHashAndVerifyPBKDF2Success() {
        String rawPassword = "SecurePassword@123";
        String salt = PasswordUtil.generateSalt();
        assertNotNull(salt);
        assertEquals(32, salt.length()); // 16 bytes = 32 hex chars

        String hash = PasswordUtil.hashPassword(rawPassword, salt);
        assertNotNull(hash);
        assertTrue(hash.startsWith("PBKDF2$210000$"));

        assertTrue(PasswordUtil.verifyPassword(rawPassword, hash, salt));
        assertFalse(PasswordUtil.verifyPassword("WrongPassword", hash, salt));
        assertFalse(PasswordUtil.needsMigration(hash, salt));
    }

    @Test
    public void testLegacyPlaintextCompatibilityAndMigration() {
        String legacyPassword = "plainPassword123";
        
        // Legacy user with null or empty salt and plaintext stored as password
        assertTrue(PasswordUtil.verifyPassword(legacyPassword, legacyPassword, null));
        assertTrue(PasswordUtil.verifyPassword(legacyPassword, legacyPassword, ""));
        assertFalse(PasswordUtil.verifyPassword("wrong", legacyPassword, null));

        // Detect legacy state for automatic transparent migration
        assertTrue(PasswordUtil.needsMigration(legacyPassword, null));
        assertTrue(PasswordUtil.needsMigration(legacyPassword, ""));
    }

    @Test
    public void testLegacySHA256CompatibilityAndMigration() {
        String rawPassword = "OldSha256Password123";
        String salt = PasswordUtil.generateSalt();
        // Compute old SHA256 manually
        try {
            java.security.MessageDigest md = java.security.MessageDigest.getInstance("SHA-256");
            byte[] digest = md.digest((rawPassword + salt).getBytes(java.nio.charset.StandardCharsets.UTF_8));
            String oldHash = PasswordUtil.bytesToHex(digest);

            assertEquals(64, oldHash.length());
            assertTrue(PasswordUtil.verifyPassword(rawPassword, oldHash, salt));
            assertFalse(PasswordUtil.verifyPassword("WrongPassword", oldHash, salt));
            assertTrue(PasswordUtil.needsMigration(oldHash, salt));
        } catch (Exception e) {
            fail("SHA-256 computation failed in test: " + e.getMessage());
        }
    }

    @Test
    public void testNullSafety() {
        assertFalse(PasswordUtil.verifyPassword(null, "hash", "salt"));
        assertFalse(PasswordUtil.verifyPassword("pwd", null, "salt"));
        assertNull(PasswordUtil.hashPassword(null, "salt"));
    }

    @Test
    public void testPlainTextStorageAndVerification() {
        String plain = "MySecret123";
        assertTrue(PasswordUtil.verifyPassword(plain, plain, null));
        assertFalse(PasswordUtil.verifyPassword("WrongSecret", plain, null));
    }
}

