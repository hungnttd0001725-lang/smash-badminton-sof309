package com.javaweb.selenium;

import com.javaweb.connect.DBConnection;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.MethodOrderer;
import org.junit.jupiter.api.Order;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestMethodOrder;
import org.openqa.selenium.support.ui.ExpectedConditions;

import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 * Bộ kiểm thử Selenium UI tự động cho chức năng Đăng ký Tài khoản (/register) — Yêu cầu Y4.
 * Bao phủ: Kiểm tra giao diện, Validate Họ tên, Định dạng Email, Khớp mật khẩu, Độ tuổi >= 18,
 * Trùng Email trong DB, và Đăng ký thành công (Auto-login về /home?register=success + Dọn dẹp DB).
 */
@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
@DisplayName("Selenium UI Automation - Chức năng Đăng Ký Tài Khoản (RegisterServlet)")
public class RegisterTest extends BaseTest {

    private static final String TEST_EMAIL = "auto_reg_selenium@badminton.vn";
    private static final String TEST_PHONE = "0988777666";
    private static final String TEST_PROVINCE = "Thành phố Đà Nẵng";
    private static final String TEST_STREET = "123 Nguyễn Văn Linh";

    private RegisterPage registerPage;

    @BeforeEach
    public void initPageAndCleanDb() {
        cleanupTestUser();
        registerPage = new RegisterPage(driver, wait);
    }

    @AfterEach
    public void cleanupAfterTest() {
        cleanupTestUser();
    }

    private void cleanupTestUser() {
        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) {
                return;
            }
            try (PreparedStatement ps = conn.prepareStatement("DELETE FROM NGUOI_DUNG WHERE Email = ? OR SoDienThoai = ?")) {
                ps.setString(1, TEST_EMAIL);
                ps.setString(2, TEST_PHONE);
                ps.executeUpdate();
            }
        } catch (Exception ignored) {
            // Bỏ qua nếu không cần xóa bản ghi
        }
    }

    @Test
    @Order(1)
    @DisplayName("TC_REG_01: Kiểm tra trang Đăng ký tải đầy đủ form và trường nhập liệu")
    public void testRegisterPageElementsLoaded() {
        registerPage.open();
        Assertions.assertTrue(registerPage.getPageTitle().contains("Đăng Ký"),
                "Tiêu đề trang /register phải chứa 'Đăng Ký'.");
        Assertions.assertTrue(registerPage.isRegistrationFormDisplayed(),
                "Form #registerForm và nút Submit phải hiển thị.");
    }

    @Test
    @Order(2)
    @DisplayName("TC_REG_02: Đăng ký thất bại khi bỏ trống Họ và tên")
    public void testRegisterFailWhenEmptyFullName() {
        registerPage.open();
        registerPage.fillAndSubmit(
                "", TEST_PHONE, TEST_EMAIL, "048200001234",
                "2000-05-20", "SmashPass2026@", "SmashPass2026@",
                TEST_PROVINCE, TEST_STREET
        );

        Assertions.assertTrue(registerPage.isServerErrorDisplayed(),
                "Phải hiển thị thông báo lỗi từ server khi bỏ trống Họ tên.");
        Assertions.assertTrue(registerPage.getServerErrorText().contains("họ và tên"),
                "Nội dung lỗi phải nhắc nhập họ và tên.");
        Assertions.assertTrue(registerPage.getCurrentUrl().contains("/register"));
    }

    @Test
    @Order(3)
    @DisplayName("TC_REG_03: Đăng ký thất bại khi Email sai định dạng")
    public void testRegisterFailWithInvalidEmailFormat() {
        registerPage.open();
        registerPage.fillAndSubmit(
                "Nguyễn Test Auto", TEST_PHONE, "email_khong_hop_le", "048200001234",
                "2000-05-20", "SmashPass2026@", "SmashPass2026@",
                TEST_PROVINCE, TEST_STREET
        );

        Assertions.assertTrue(registerPage.isServerErrorDisplayed(),
                "Phải hiển thị hộp lỗi khi Email sai định dạng.");
        Assertions.assertTrue(registerPage.getServerErrorText().contains("Email không hợp lệ"),
                "Thông báo lỗi phải chỉ rõ Email không hợp lệ.");
    }

    @Test
    @Order(4)
    @DisplayName("TC_REG_04: Đăng ký thất bại khi Xác nhận mật khẩu không khớp")
    public void testRegisterFailWhenPasswordsMismatch() {
        registerPage.open();
        registerPage.fillAndSubmit(
                "Nguyễn Test Auto", TEST_PHONE, TEST_EMAIL, "048200001234",
                "2000-05-20", "SmashPass2026@", "KhacMatKhau999@",
                TEST_PROVINCE, TEST_STREET
        );

        String feedback = registerPage.getConfirmPasswordFeedbackText();
        Assertions.assertTrue(feedback.contains("không khớp"),
                "Phải hiển thị cảnh báo 'Mật khẩu xác nhận không khớp'. Thực tế: " + feedback);
        Assertions.assertTrue(registerPage.getCurrentUrl().contains("/register"));
    }

    @Test
    @Order(5)
    @DisplayName("TC_REG_05 [BVA]: Đăng ký bị từ chối khi người dùng chưa đủ 18 tuổi")
    public void testRegisterBlockedUnder18YearsOld() {
        registerPage.open();
        registerPage.fillAndSubmit(
                "Nguyễn Vị Thành Niên", TEST_PHONE, TEST_EMAIL, "",
                "2013-06-15", "SmashPass2026@", "SmashPass2026@",
                TEST_PROVINCE, TEST_STREET
        );

        String alertMsg = registerPage.acceptAlertAndGetText();
        Assertions.assertTrue(alertMsg.contains("18 tuổi"),
                "Trình duyệt phải cảnh báo yêu cầu đủ 18 tuổi. Alert thực tế: " + alertMsg);
        Assertions.assertTrue(registerPage.getCurrentUrl().contains("/register"));
    }

    @Test
    @Order(6)
    @DisplayName("TC_REG_06: Đăng ký thất bại khi Email đã tồn tại trong CSDL")
    public void testRegisterFailWithDuplicateEmail() {
        registerPage.open();
        registerPage.fillAndSubmit(
                "Nguyễn Trùng Email", TEST_PHONE, TestData.VALID_CUSTOMER_EMAIL, "048200001234",
                "2000-05-20", "SmashPass2026@", "SmashPass2026@",
                TEST_PROVINCE, TEST_STREET
        );

        Assertions.assertTrue(registerPage.isServerErrorDisplayed());
        Assertions.assertTrue(registerPage.getServerErrorText().contains("đã được sử dụng"),
                "Phải từ chối Email đã tồn tại trong NGUOI_DUNG.");
    }

    @Test
    @Order(7)
    @DisplayName("TC_REG_07: Đăng ký thành công với dữ liệu hợp lệ (Happy Path)")
    public void testRegisterSuccessHappyPath() {
        registerPage.open();
        registerPage.fillAndSubmit(
                "Nguyễn Văn Automation", TEST_PHONE, TEST_EMAIL, "048200001234",
                "2000-05-20", "SmashPass2026@", "SmashPass2026@",
                TEST_PROVINCE, TEST_STREET
        );

        wait.until(ExpectedConditions.urlContains("/home"));
        Assertions.assertTrue(registerPage.getCurrentUrl().contains("register=success"),
                "Đăng ký thành công phải auto-login và chuyển hướng sang /home?register=success. URL hiện tại: "
                        + registerPage.getCurrentUrl());
    }
}
