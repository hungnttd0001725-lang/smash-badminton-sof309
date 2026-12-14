package com.javaweb.utils;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Quản lý bảo mật đăng nhập chống tấn công Brute-force & Credential Stuffing quy mô lớn.
 * Bảo vệ CPU khỏi nghẽn thuật toán băm PBKDF2 khi hàng triệu lượt đăng nhập cùng lúc.
 */
public final class LoginSecurityManager {

    public static final int MAX_FAILED_ATTEMPTS = 5;
    public static final long LOCKOUT_DURATION_MS = 5 * 60 * 1000L; // 5 phút

    private static class AttemptTracker {
        private final AtomicInteger attempts = new AtomicInteger(0);
        private volatile long lockUntil = 0;
        private volatile long lastAttemptTime = System.currentTimeMillis();

        public boolean isLocked() {
            if (lockUntil == 0) {
                return false;
            }
            if (System.currentTimeMillis() < lockUntil) {
                return true;
            }
            // Hết hạn khóa -> Tự động giải phóng
            lockUntil = 0;
            attempts.set(0);
            return false;
        }

        public long getRemainingLockSeconds() {
            long remaining = lockUntil - System.currentTimeMillis();
            return remaining > 0 ? (remaining / 1000L) + 1 : 0;
        }

        public void recordFailure() {
            lastAttemptTime = System.currentTimeMillis();
            if (attempts.incrementAndGet() >= MAX_FAILED_ATTEMPTS) {
                lockUntil = System.currentTimeMillis() + LOCKOUT_DURATION_MS;
            }
        }

        public long getLastAttemptTime() {
            return lastAttemptTime;
        }
    }

    private static final ConcurrentHashMap<String, AttemptTracker> ATTEMPTS_MAP = new ConcurrentHashMap<>();
    private static volatile long lastCleanup = System.currentTimeMillis();

    private LoginSecurityManager() {
    }

    /**
     * Kiểm tra xem tài khoản hoặc IP có đang trong trạng thái bị khóa tạm thời không.
     */
    public static boolean isAccountLocked(String identifier) {
        if (identifier == null || identifier.trim().isEmpty()) {
            return false;
        }
        cleanupOldTrackers();
        AttemptTracker tracker = ATTEMPTS_MAP.get(identifier.trim().toLowerCase());
        return tracker != null && tracker.isLocked();
    }

    /**
     * Lấy số giây còn lại cần chờ trước khi thử đăng nhập lại.
     */
    public static long getRemainingLockSeconds(String identifier) {
        if (identifier == null || identifier.trim().isEmpty()) {
            return 0;
        }
        AttemptTracker tracker = ATTEMPTS_MAP.get(identifier.trim().toLowerCase());
        return tracker != null ? tracker.getRemainingLockSeconds() : 0;
    }

    /**
     * Ghi nhận một lần đăng nhập thất bại.
     */
    public static void recordLoginFailure(String identifier) {
        if (identifier == null || identifier.trim().isEmpty()) {
            return;
        }
        cleanupOldTrackers();
        ATTEMPTS_MAP.computeIfAbsent(identifier.trim().toLowerCase(), k -> new AttemptTracker()).recordFailure();
    }

    /**
     * Xóa sạch vết thất bại khi đăng nhập thành công.
     */
    public static void recordLoginSuccess(String identifier) {
        if (identifier == null || identifier.trim().isEmpty()) {
            return;
        }
        ATTEMPTS_MAP.remove(identifier.trim().toLowerCase());
    }

    /**
     * Dọn dẹp các bản ghi theo dõi cũ sau 15 phút không hoạt động để tránh lãng phí RAM.
     */
    private static void cleanupOldTrackers() {
        long now = System.currentTimeMillis();
        if (now - lastCleanup > 10 * 60 * 1000L) {
            lastCleanup = now;
            long expireThreshold = now - 15 * 60 * 1000L;
            ATTEMPTS_MAP.entrySet().removeIf(e -> e.getValue().getLastAttemptTime() < expireThreshold && !e.getValue().isLocked());
        }
    }

    /**
     * Dùng cho Unit Test để đặt lại bộ nhớ.
     */
    public static void resetForTesting() {
        ATTEMPTS_MAP.clear();
    }
}

