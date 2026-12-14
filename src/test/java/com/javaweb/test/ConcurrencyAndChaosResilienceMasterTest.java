package com.javaweb.test;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.CartItem;
import com.javaweb.model.SanPham;
import com.javaweb.utils.PasswordUtil;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicInteger;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("TIER-3: Kiểm Thử Đa Luồng Đồng Thời & Độ Chống Chịu Sự Cố (Concurrency & Resilience)")
public class ConcurrencyAndChaosResilienceMasterTest {

    @Test
    @DisplayName("CHAOS-01: Kiểm định 20 luồng đồng thời truy vấn Connection Pool HikariCP")
    void testConcurrentDatabaseConnectionPool() throws Exception {
        int threadCount = 20;
        ExecutorService executor = Executors.newFixedThreadPool(threadCount);
        CountDownLatch latch = new CountDownLatch(threadCount);
        AtomicInteger successCount = new AtomicInteger(0);
        List<Future<Boolean>> futures = new ArrayList<>();

        for (int i = 0; i < threadCount; i++) {
            futures.add(executor.submit(() -> {
                try {
                    latch.countDown();
                    latch.await(5, TimeUnit.SECONDS);

                    try (Connection conn = DBConnection.getConnection();
                         Statement stmt = conn.createStatement()) {
                        stmt.execute("SELECT 1");
                        successCount.incrementAndGet();
                        return true;
                    }
                } catch (Exception e) {
                    return false;
                }
            }));
        }

        executor.shutdown();
        boolean finished = executor.awaitTermination(15, TimeUnit.SECONDS);
        assertTrue(finished, "Toàn bộ 20 luồng phải hoàn thành trong 15 giây");

        for (Future<Boolean> f : futures) {
            assertTrue(f.get(), "Mỗi luồng phải truy vấn CSDL thành công");
        }
        assertEquals(threadCount, successCount.get(), "Tất cả 20 luồng đồng thời phải lấy và giải phóng kết nối an toàn");
    }

    @Test
    @DisplayName("CHAOS-02: Kiểm định đa luồng xác thực mật khẩu PBKDF2 không bị xung đột")
    void testConcurrentPasswordVerification() throws Exception {
        int threadCount = 10;
        ExecutorService executor = Executors.newFixedThreadPool(threadCount);
        String rawPassword = "SecurePassword2026@!";
        String salt = PasswordUtil.generateSalt();
        String hash = PasswordUtil.hashPassword(rawPassword, salt);

        List<Callable<Boolean>> tasks = new ArrayList<>();
        for (int i = 0; i < threadCount; i++) {
            tasks.add(() -> PasswordUtil.verifyPassword(rawPassword, hash, salt));
        }

        List<Future<Boolean>> results = executor.invokeAll(tasks);
        executor.shutdown();

        for (Future<Boolean> r : results) {
            assertTrue(r.get(), "Mỗi lần kiểm tra mật khẩu đồng thời đều phải trả về true");
        }
    }

    @Test
    @DisplayName("CHAOS-03: Kiểm định tính độc lập và toàn vẹn của giỏ hàng trong môi trường đa luồng")
    void testConcurrentCartCalculationIntegrity() throws Exception {
        int threadCount = 10;
        ExecutorService executor = Executors.newFixedThreadPool(threadCount);
        List<Callable<Double>> tasks = new ArrayList<>();

        for (int i = 0; i < threadCount; i++) {
            final int index = i;
            tasks.add(() -> {
                SanPham sp = new SanPham();
                sp.setGia(new BigDecimal("1000000.00"));
                CartItem item = new CartItem(sp, index + 1);
                return item.getTotalPrice().doubleValue();
            });
        }

        List<Future<Double>> results = executor.invokeAll(tasks);
        executor.shutdown();

        for (int i = 0; i < threadCount; i++) {
            double expected = (i + 1) * 1000000.0;
            assertEquals(expected, results.get(i).get(), 0.01,
                    "Tổng tiền giỏ hàng luồng " + i + " phải độc lập và chính xác");
        }
    }
}
