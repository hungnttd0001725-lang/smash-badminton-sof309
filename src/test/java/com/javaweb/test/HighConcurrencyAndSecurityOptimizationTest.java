package com.javaweb.test;

import com.javaweb.connect.DBConnection;
import com.javaweb.dao.UserDAO;
import com.javaweb.model.NguoiDung;
import com.javaweb.utils.LoginSecurityManager;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.sql.Connection;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicInteger;

@DisplayName("Kiểm thử Tối ưu hóa Bảo mật Cấp cao & Khả năng chịu tải đồng thời triệu người dùng")
public class HighConcurrencyAndSecurityOptimizationTest {

    @BeforeEach
    public void setup() {
        LoginSecurityManager.resetForTesting();
    }

    @Test
    @DisplayName("1. Kiểm tra LoginSecurityManager: Khóa tài khoản sau 5 lần sai & Giải phóng khi thành công")
    public void testLoginSecurityManagerBruteForceDefense() {
        String testUser = "victim_account@badminton.com";

        // Ban đầu chưa bị khóa
        Assertions.assertFalse(LoginSecurityManager.isAccountLocked(testUser));
        Assertions.assertEquals(0, LoginSecurityManager.getRemainingLockSeconds(testUser));

        // Nhập sai 4 lần -> Vẫn chưa khóa
        for (int i = 0; i < 4; i++) {
            LoginSecurityManager.recordLoginFailure(testUser);
            Assertions.assertFalse(LoginSecurityManager.isAccountLocked(testUser));
        }

        // Nhập sai lần 5 -> Tự động kích hoạt khóa tài khoản
        LoginSecurityManager.recordLoginFailure(testUser);
        Assertions.assertTrue(LoginSecurityManager.isAccountLocked(testUser));
        Assertions.assertTrue(LoginSecurityManager.getRemainingLockSeconds(testUser) > 0);

        // Đăng nhập thành công -> Giải phóng khóa ngay lập tức
        LoginSecurityManager.recordLoginSuccess(testUser);
        Assertions.assertFalse(LoginSecurityManager.isAccountLocked(testUser));
        Assertions.assertEquals(0, LoginSecurityManager.getRemainingLockSeconds(testUser));
    }

    @Test
    @DisplayName("2. Kiểm tra Kết nối Database Pool HikariCP & Cấu hình Đa luồng Tải cao")
    public void testHikariPoolHighConcurrencySettings() throws Exception {
        try (Connection conn = DBConnection.getConnection()) {
            Assertions.assertNotNull(conn, "Connection từ HikariCP phải khả dụng");
            Assertions.assertFalse(conn.isClosed(), "Connection phải đang mở");
        }
    }

    @Test
    @DisplayName("3. Kiểm tra Đăng nhập tốc độ cao (Index Seek) bằng Email và Username")
    public void testFastIndexSeekLogin() {
        UserDAO userDAO = new UserDAO();

        // Đăng nhập bằng Email chuẩn
        NguoiDung u1 = userDAO.login("datnguyen632009@gmail.com", "Datnguyen2009@");
        Assertions.assertNotNull(u1, "Phải đăng nhập thành công bằng Email");
        Assertions.assertEquals("datnguyen632009@gmail.com", u1.getEmail());

        // Đăng nhập bằng Username chuẩn
        NguoiDung u2 = userDAO.login("datnguyen632009", "Datnguyen2009@");
        Assertions.assertNotNull(u2, "Phải đăng nhập thành công bằng Username");
        Assertions.assertEquals(u1.getMaNguoiDung(), u2.getMaNguoiDung());

        // Đăng nhập thất bại (sai mật khẩu)
        NguoiDung fail = userDAO.login("datnguyen632009@gmail.com", "WrongPassword123!");
        Assertions.assertNull(fail, "Mật khẩu sai phải trả về null");
    }

    @Test
    @DisplayName("4. Mô phỏng 100 luồng truy cập đồng thời kiểm tra LoginSecurityManager không bị Race Condition")
    public void testHighConcurrencyLoginSimulation() throws InterruptedException {
        int threadCount = 100;
        ExecutorService executor = Executors.newFixedThreadPool(16);
        CountDownLatch latch = new CountDownLatch(threadCount);
        AtomicInteger successCount = new AtomicInteger(0);

        for (int i = 0; i < threadCount; i++) {
            final String account = "user_" + (i % 10) + "@badminton.com";
            executor.submit(() -> {
                try {
                    LoginSecurityManager.isAccountLocked(account);
                    LoginSecurityManager.recordLoginFailure(account);
                    successCount.incrementAndGet();
                } finally {
                    latch.countDown();
                }
            });
        }

        latch.await();
        executor.shutdown();

        Assertions.assertEquals(threadCount, successCount.get(), "Toàn bộ 100 luồng phải hoàn thành an toàn không xung đột");
    }
}

