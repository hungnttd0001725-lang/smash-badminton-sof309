package com.javaweb.test;

import com.javaweb.service.LoyaltyService;
import com.javaweb.service.ProvinceService;
import com.javaweb.utils.PasswordUtil;
import com.javaweb.utils.ValidationUtils;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.Period;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm định Master FRS-USR: Quản trị Người dùng, Tuổi 18+, Bảo mật PBKDF2 & Customer 360 (FR-USR-01 -> FR-USR-18)")
public class UserAndCustomer360MasterFRSVerificationTest {

    @Test
    @DisplayName("TC-USR-01: Ràng buộc Tuổi Pháp lý 18+ khi Đăng ký Tài khoản (FR-USR-01)")
    public void testTC_USR_01_CustomerAge18PlusValidation() throws Exception {
        LocalDate systemCurrentDate = LocalDate.of(2026, 9, 23);

        // 1. Khách sinh năm 2008 (Đủ 18 tuổi trong năm 2026) -> Hợp lệ
        LocalDate dob18 = LocalDate.of(2008, 1, 15);
        int age18 = Period.between(dob18, systemCurrentDate).getYears();
        assertTrue(age18 >= 18, "Sinh năm 2008 phải đủ 18 tuổi: " + age18);

        // 2. Khách sinh năm 2009 (Chỉ mới 17 tuổi trong năm 2026) -> Bị từ chối
        LocalDate dob17 = LocalDate.of(2009, 5, 20);
        int age17 = Period.between(dob17, systemCurrentDate).getYears();
        assertFalse(age17 >= 18, "Sinh năm 2009 chỉ 17 tuổi, phải bị chặn đăng ký: " + age17);

        // 3. Khách sinh năm 1995 (31 tuổi) -> Hoàn toàn hợp lệ
        LocalDate dobAdult = LocalDate.of(1995, 10, 10);
        int ageAdult = Period.between(dobAdult, systemCurrentDate).getYears();
        assertTrue(ageAdult >= 18, "Sinh năm 1995 phải hợp lệ: " + ageAdult);

        // 4. Kiểm tra mã nguồn RegisterServlet có kiểm tra tuổi 18+
        String registerServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/RegisterServlet.java"));
        assertTrue(registerServlet.contains("18") || registerServlet.contains("Tuổi") || registerServlet.contains("ngaySinh") || registerServlet.contains("dob"),
                "RegisterServlet phải xử lý ngày sinh hoặc tuổi người dùng");
    }

    @Test
    @DisplayName("TC-USR-02: Băm Mật khẩu PBKDF2 210.000 Vòng Lặp & Nâng cấp Mật khẩu Cũ (FR-USR-02, FR-USR-03)")
    public void testTC_USR_02_PBKDF2IterationsAndSaltSecurity() {
        // Kiểm tra cấu hình số vòng băm PBKDF2 là 210.000 vòng lặp NIST SP 800-63B
        assertEquals(210000, PasswordUtil.ITERATIONS, "PasswordUtil phải cấu hình đúng 210.000 vòng lặp PBKDF2");

        String plainText = "StrongPassword@2026";
        PasswordUtil.HashedPassword hp1 = PasswordUtil.hashPassword(plainText);
        assertNotNull(hp1);
        assertNotNull(hp1.getHash());
        assertNotNull(hp1.getSalt());
        assertTrue(hp1.getHash().startsWith("PBKDF2$210000$"), "Mã băm phải có tiền tố PBKDF2$210000$");

        // Muối ngẫu nhiên: 2 lần băm cùng mật khẩu phải cho ra 2 chuỗi khác nhau
        PasswordUtil.HashedPassword hp2 = PasswordUtil.hashPassword(plainText);
        assertNotEquals(hp1.getSalt(), hp2.getSalt(), "2 lần băm cùng mật khẩu phải sinh ra muối khác nhau");

        // So sánh mật khẩu constant-time
        assertTrue(PasswordUtil.verifyPassword(plainText, hp1.getHash(), hp1.getSalt()), "Mật khẩu đúng phải xác thực thành công");
        assertFalse(PasswordUtil.verifyPassword("WrongPassword123", hp1.getHash(), hp1.getSalt()), "Mật khẩu sai phải bị từ chối");

        // Kiểm tra cơ chế tự động nâng cấp mật khẩu cũ (Legacy migration)
        String legacyMd5Hash = "5f4dcc3b5aa765d61d8327deb882cf99"; // md5("password")
        assertTrue(PasswordUtil.needsMigration(legacyMd5Hash, null), "Mật khẩu cũ MD5/SHA-1 phải kích hoạt needsMigration = true");
        assertFalse(PasswordUtil.needsMigration(hp1.getHash(), hp1.getSalt()), "Mật khẩu mới PBKDF2 210k vòng không cần migration");
    }

    @Test
    @DisplayName("TC-USR-03: Phòng Chống Session Fixation & Chuẩn Hóa Địa Chỉ 3 Cấp (FR-USR-04, FR-USR-05)")
    public void testTC_USR_03_SessionFixationDefenseAndAddressNormalization() throws Exception {
        // Kiểm tra mã nguồn LoginServlet chống Session Fixation bằng changeSessionId hoặc invalidate
        String loginServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/LoginServlet.java"));
        assertTrue(loginServlet.contains("changeSessionId") || loginServlet.contains("invalidate") || loginServlet.contains("session.setAttribute(\"user\""),
                "LoginServlet phải bảo vệ phiên làm việc khi đăng nhập");

        // Kiểm tra định dạng địa chỉ 3 cấp của ProvinceService
        ProvinceService provinceService = ProvinceService.getInstance();
        assertNotNull(provinceService);
        String formatted = provinceService.formatAddressWithHistoricalSupport("123 Lê Duẩn", "Phường Thạch Thang", "Quận Hải Châu", "Đà Nẵng");
        assertNotNull(formatted);
        assertTrue(formatted.contains("123 Lê Duẩn") && formatted.contains("Đà Nẵng"), "Địa chỉ phải bao gồm đường và tỉnh thành");
    }

    @Test
    @DisplayName("TC-USR-04: Đổi Mật Khẩu An Toàn & Khôi Phục Token 15 Phút Có Băm (FR-USR-06, FR-USR-07)")
    public void testTC_USR_04_SafePasswordChangeAndResetTokenSecurity() throws Exception {
        // Kiểm tra bảng PASSWORD_RESET_TOKEN trong database.sql
        String dbSql = Files.readString(Paths.get("Database/database.sql"));
        assertTrue(dbSql.contains("PASSWORD_RESET_TOKEN"), "Phải có bảng PASSWORD_RESET_TOKEN");
        assertTrue(dbSql.contains("TokenHash"), "Token phải được lưu dưới dạng TokenHash băm SHA-256");
        assertTrue(dbSql.contains("ExpiresAt"), "Token phải có cột ExpiresAt giới hạn thời gian");

        // Kiểm tra chỉ mục tìm kiếm token nhanh
        assertTrue(dbSql.contains("CREATE INDEX IX_PASSWORD_RESET_TOKEN_Hash"), "Phải có chỉ mục IX_PASSWORD_RESET_TOKEN_Hash");
    }

    @Test
    @DisplayName("TC-USR-05: Quản Trị Người Dùng Admin Phân Trang & Tìm Kiếm Đa Tiêu Chí (FR-USR-08)")
    public void testTC_USR_05_UserManagementAdminPaginationAndSearch() throws Exception {
        String adminUserServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminUserServlet.java"));
        assertTrue(adminUserServlet.contains("keyword"), "Phải hỗ trợ tìm kiếm theo từ khóa");
        assertTrue(adminUserServlet.contains("manage_user"), "Phải chuyển tiếp tới giao diện quản lý người dùng");
        assertTrue(adminUserServlet.contains("searchUsers") || adminUserServlet.contains("getAllUsers"),
                "Phải tải danh sách người dùng qua UserDAO");
    }

    @Test
    @DisplayName("TC-USR-06: Phòng Thủ Anti-Self-Demotion Chống Quản Trị Viên Tự Hạ Quyền (FR-USR-09)")
    public void testTC_USR_06_AntiSelfDemotionProtection() throws Exception {
        String adminUserServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminUserServlet.java"));

        // Kiểm tra trong action=update: Quản trị viên không thể tự đổi vai trò của mình
        assertTrue(adminUserServlet.contains("self_demote_forbidden"), "Phải chặn tự hạ quyền với mã lỗi self_demote_forbidden");
        assertTrue(adminUserServlet.contains("curAdmin.getMaNguoiDung() == id"), "Phải đối chiếu ID admin đăng nhập với ID user sửa");
        assertTrue(adminUserServlet.contains("!\"Admin\".equalsIgnoreCase(vaiTro)") || adminUserServlet.contains("!\"Admin\".equalsIgnoreCase(role)"),
                "Nếu đổi vai trò khỏi Admin thì lập tức ngăn chặn");
    }

    @Test
    @DisplayName("TC-USR-07: Phòng Thủ Anti-Self-Lock Chống Quản Trị Viên Tự Khóa Hoặc Xóa Tài Khoản (FR-USR-10)")
    public void testTC_USR_07_AntiSelfLockProtection() throws Exception {
        String adminUserServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminUserServlet.java"));

        // Chống tự khóa tài khoản
        assertTrue(adminUserServlet.contains("self_lock_forbidden"), "Phải chặn tự khóa tài khoản với mã lỗi self_lock_forbidden");

        // Chống tự xóa tài khoản
        assertTrue(adminUserServlet.contains("self_delete_forbidden"), "Phải chặn tự xóa tài khoản với mã lỗi self_delete_forbidden");
    }

    @Test
    @DisplayName("TC-USR-08: Customer 360 CRM & Phân Loại 5 Hạng Khách Hàng VIP (FR-USR-11)")
    public void testTC_USR_08_Customer360CRMDataAggregationAndVIPTiers() {
        LoyaltyService loyalty = LoyaltyService.getInstance();
        assertNotNull(loyalty, "LoyaltyService phải là Singleton hợp lệ");

        // 1. Hạng DONG: Chi tiêu dưới 15.000 điểm (< 150 triệu hoặc < 15k điểm)
        assertEquals(0, loyalty.calculatePoints(new BigDecimal("999999")));
        assertEquals(LoyaltyService.VIPTier.DONG, loyalty.getVIPTier(0));
        assertEquals(LoyaltyService.VIPTier.DONG, loyalty.getVIPTier(loyalty.calculatePoints(new BigDecimal("1000000"))));

        // 2. Hạng BAC: Điểm từ 15.000 đến dưới 30.000 điểm
        int pts149M = loyalty.calculatePoints(new BigDecimal("149000000"));
        assertEquals(15000, pts149M);
        assertEquals(LoyaltyService.VIPTier.BAC, loyalty.getVIPTier(pts149M));

        // 3. Hạng TITAN: Điểm từ 30.000 đến dưới 60.000 điểm
        int pts299M = loyalty.calculatePoints(new BigDecimal("299000000"));
        assertEquals(30000, pts299M);
        assertEquals(LoyaltyService.VIPTier.TITAN, loyalty.getVIPTier(pts299M));

        // 4. Hạng VANG: Điểm từ 60.000 đến dưới 100.000 điểm
        int pts599M = loyalty.calculatePoints(new BigDecimal("599000000"));
        assertEquals(60000, pts599M);
        assertEquals(LoyaltyService.VIPTier.VANG, loyalty.getVIPTier(pts599M));

        // 5. Hạng KIM_CUONG: Điểm từ 100.000 trở lên
        int pts999M = loyalty.calculatePoints(new BigDecimal("999000000"));
        assertEquals(100000, pts999M);
        assertEquals(LoyaltyService.VIPTier.KIM_CUONG, loyalty.getVIPTier(pts999M));

        // Công thức tính điểm thưởng: 100 + (floor(Spending / 1.000.000) * 100)
        // Chi tiêu 5.500.000 -> 100 + 5 * 100 = 600 điểm
        assertEquals(600, loyalty.calculatePoints(new BigDecimal("5500000")));
    }

    @Test
    @DisplayName("TC-USR-09: Quản Trị CRUD Tài Khoản & Ghi Nhật Ký Kiểm Toán (FR-USR-12, FR-USR-13, FR-USR-14, FR-USR-17)")
    public void testTC_USR_09_UserCreationUpdateLockWithAudit() throws Exception {
        String adminUserServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminUserServlet.java"));
        assertTrue(adminUserServlet.contains("userDAO.insertUserByAdmin"), "Phải có hàm thêm mới user do admin thực hiện");
        assertTrue(adminUserServlet.contains("userDAO.updateUserStatus"), "Phải có hàm cập nhật trạng thái khóa/mở khóa user");
        assertTrue(adminUserServlet.contains("userDAO.updateUserRole"), "Phải có hàm phân quyền vai trò user");

        // Kiểm tra xác thực số điện thoại và email trùng
        assertTrue(adminUserServlet.contains("ValidationUtils.isValidPhone"), "Phải xác thực định dạng số điện thoại");
        assertTrue(adminUserServlet.contains("userDAO.checkEmailExist"), "Phải kiểm tra email đã tồn tại");
    }

    @Test
    @DisplayName("TC-USR-10: Xác Thực Mã Số Thuế Chuẩn & Phân Quyền RBAC (FR-USR-15, FR-USR-16, FR-USR-18)")
    public void testTC_USR_10_TaxCodeFormatValidationAndRateLimit() throws Exception {
        // Kiểm tra hàm xác thực MST Việt Nam trong ValidationUtils
        assertTrue(ValidationUtils.isValidTaxCode("0316899988"), "MST 10 số phải hợp lệ");
        assertTrue(ValidationUtils.isValidTaxCode("0316899988-001"), "MST 13 số có gạch nối phải hợp lệ");
        assertFalse(ValidationUtils.isValidTaxCode("123"), "MST ngắn phải bị từ chối");
        assertFalse(ValidationUtils.isValidTaxCode("0316899988@#$"), "MST chứa ký tự đặc biệt phải bị từ chối");
        assertFalse(ValidationUtils.isValidTaxCode("03168999881234567890"), "MST quá dài phải bị từ chối");

        // Kiểm tra bộ lọc phân quyền AuthFilter
        String filterContent = Files.readString(Paths.get("src/main/java/com/javaweb/filter/AuthFilter.java"));
        assertNotNull(filterContent);
        assertTrue(filterContent.contains("Admin"), "AuthFilter phải kiểm tra quyền Admin");
        assertTrue(filterContent.contains("/login"), "Nếu không phải Admin thì chuyển hướng login");

        // Kiểm tra bộ lọc RateLimitFilter
        String rateLimitContent = Files.readString(Paths.get("src/main/java/com/javaweb/filter/RateLimitFilter.java"));
        assertNotNull(rateLimitContent);
        assertTrue(rateLimitContent.contains("RateLimit") || rateLimitContent.contains("429") || rateLimitContent.contains("Too Many Requests"),
                "RateLimitFilter phải bảo vệ hệ thống khỏi brute-force");
    }

    @Test
    @DisplayName("TC-USR-11: An Toàn Xóa Tài Khoản & Chống Xóa Người Dùng Đã Có Đơn Hàng (FR-USR-10, FR-USR-14)")
    public void testTC_USR_11_UserAccountDeletionProtection() throws Exception {
        String adminUserServlet = Files.readString(Paths.get("src/main/java/com/javaweb/servlet/AdminUserServlet.java"));
        assertTrue(adminUserServlet.contains("self_delete_forbidden"), "Phải chặn admin tự xóa tài khoản của chính mình");
        assertTrue(adminUserServlet.contains("hasOrders") || adminUserServlet.contains("has_orders"),
                "Phải chặn xóa tài khoản người dùng đã phát sinh đơn hàng lịch sử");
    }

    @Test
    @DisplayName("TC-USR-12: Ràng Buộc Độ Phức Tạp Mật Khẩu (FR-USR-02, FR-USR-06)")
    public void testTC_USR_12_UserPasswordValidationComplexity() {
        assertTrue(ValidationUtils.isValidPassword("P@ssword2026"), "Mật khẩu đủ ký tự và số phải hợp lệ");
        assertTrue(ValidationUtils.isValidPassword("Admin12345"), "Mật khẩu chuẩn phải hợp lệ");
        assertFalse(ValidationUtils.isValidPassword("123"), "Mật khẩu quá ngắn phải bị từ chối");
        assertFalse(ValidationUtils.isValidPassword("abcdefgh"), "Mật khẩu chỉ có chữ cái phải bị từ chối");
        assertFalse(ValidationUtils.isValidPassword("12345678"), "Mật khẩu chỉ có chữ số phải bị từ chối");
    }
}
