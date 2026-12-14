package com.javaweb.selenium;

import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.MethodOrderer;
import org.junit.jupiter.api.Order;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestMethodOrder;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.openqa.selenium.support.ui.ExpectedConditions;

/**
 * Bộ kiểm thử tự động Selenium WebDriver + JUnit 5 cho chức năng Đăng nhập (Login)
 * và Khu vực bảo mật (Secure Area) của website SMASH Badminton Shop.
 *
 * Bao gồm 16 Test Cases chi tiết (vượt mức tối thiểu 15 Test Cases của yêu cầu Y4).
 * Chạy toàn bộ qua lệnh: mvn clean test -Dtest=LoginTest
 */
@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
@DisplayName("Y4 - Kiểm thử tự động Selenium chức năng Login Badminton Shop")
public class LoginTest extends BaseTest {

    private LoginPage loginPage;

    @BeforeEach
    public void initPage() {
        // Khởi tạo đối tượng Page Object trước mỗi test case
        loginPage = new LoginPage(driver, wait);
    }

    @Test
    @Order(1)
    @DisplayName("TC_LOGIN_01: Kiểm tra tải trang Login thành công")
    public void testLoadLoginPage() {
        // Arrange & Act: Mở trang /login bằng driver.get()
        loginPage.open();

        // Assert: URL hiện tại phải chứa /login và toàn bộ form hiển thị đầy đủ
        String currentUrl = loginPage.getCurrentUrl();
        Assertions.assertTrue(currentUrl.contains("/login"),
                "URL phải trỏ đúng tới trang /login, nhưng thực tế là: " + currentUrl);
        Assertions.assertTrue(loginPage.isLoginFormVisible(),
                "Form đăng nhập (Username, Password, nút Submit) phải hiển thị đầy đủ.");
    }

    @Test
    @Order(2)
    @DisplayName("TC_LOGIN_02: Kiểm tra tiêu đề (Title) trang Login")
    public void testLoginPageTitle() {
        loginPage.open();

        String title = loginPage.getPageTitle();
        Assertions.assertNotNull(title, "Tiêu đề trang không được rỗng.");
        Assertions.assertTrue(title.contains(TestData.EXPECTED_LOGIN_TITLE_KEYWORD),
                "Tiêu đề trang phải chứa '" + TestData.EXPECTED_LOGIN_TITLE_KEYWORD + "', thực tế: " + title);
        Assertions.assertTrue(title.contains(TestData.EXPECTED_SITE_KEYWORD),
                "Tiêu đề trang phải chứa tên thương hiệu '" + TestData.EXPECTED_SITE_KEYWORD + "', thực tế: " + title);
    }

    @Test
    @Order(3)
    @DisplayName("TC_LOGIN_03: Kiểm tra trường Username/Email hiển thị và cho phép nhập liệu")
    public void testUsernameField() {
        loginPage.open();

        Assertions.assertTrue(loginPage.isUsernameDisplayed(), "Trường nhập Email/Username phải hiển thị.");
        Assertions.assertTrue(loginPage.isUsernameEnabled(), "Trường nhập Email/Username phải cho phép nhập liệu.");

        // Kiểm tra nhập thử dữ liệu bằng sendKeys()
        loginPage.enterUsername("test.badminton@gmail.com");
        String enteredValue = loginPage.getUsernameValue();
        Assertions.assertEquals("test.badminton@gmail.com", enteredValue,
                "Giá trị vừa nhập vào ô Email/Username phải khớp chính xác.");
    }

    @Test
    @Order(4)
    @DisplayName("TC_LOGIN_04: Kiểm tra trường Password hiển thị và ẩn ký tự mật khẩu")
    public void testPasswordField() {
        loginPage.open();

        Assertions.assertTrue(loginPage.isPasswordDisplayed(), "Trường nhập Password phải hiển thị.");
        Assertions.assertEquals("password", loginPage.getPasswordInputType(),
                "Thuộc tính type của ô mật khẩu phải là 'password' để bảo mật khi người dùng nhập.");

        loginPage.enterPassword("MatKhauTest123");
        String enteredPwd = loginPage.getPasswordValue();
        Assertions.assertEquals("MatKhauTest123", enteredPwd,
                "Ô Password phải nhận đúng chuỗi ký tự người dùng gõ.");
    }

    @Test
    @Order(5)
    @DisplayName("TC_LOGIN_05: Kiểm tra nút Submit (Đăng Nhập Ngay) hiển thị và khả dụng")
    public void testSubmitButton() {
        loginPage.open();

        Assertions.assertTrue(loginPage.isSubmitButtonDisplayed(), "Nút Đăng nhập phải hiển thị trên giao diện.");
        Assertions.assertTrue(loginPage.isSubmitButtonEnabled(), "Nút Đăng nhập phải ở trạng thái sẵn sàng nhấn.");
        Assertions.assertTrue(loginPage.getSubmitButtonText().contains("Đăng Nhập"),
                "Nhãn của nút Submit phải chứa chữ 'Đăng Nhập'.");
    }

    @Test
    @Order(6)
    @DisplayName("TC_LOGIN_06: Đăng nhập thành công với tài khoản Khách hàng hợp lệ")
    public void testLoginSuccessAsCustomer() {
        loginPage.open();

        // Nhập tài khoản Khách hàng mẫu từ Database/database.sql và nhấn Submit
        loginPage.loginAs(TestData.VALID_CUSTOMER_EMAIL, TestData.VALID_CUSTOMER_PASSWORD);

        // Chờ trình duyệt chuyển hướng ra khỏi trang /login
        loginPage.waitForRedirectAwayFromLogin();

        String currentUrl = loginPage.getCurrentUrl();
        Assertions.assertTrue(currentUrl.contains("/home"),
                "Khách hàng đăng nhập thành công phải chuyển hướng về trang chủ /home, thực tế: " + currentUrl);
    }

    @Test
    @Order(7)
    @DisplayName("TC_LOGIN_07: Đăng nhập thành công với tài khoản Admin và chuyển tới Secure Area")
    public void testLoginSuccessAsAdmin() {
        loginPage.open();

        // Nhập tài khoản Admin mẫu và nhấn Submit
        loginPage.loginAs(TestData.VALID_ADMIN_EMAIL, TestData.VALID_ADMIN_PASSWORD);

        // Kiểm tra điều hướng thẳng vào khu vực quản trị /admin/dashboard
        Assertions.assertTrue(loginPage.isAdminDashboardDisplayed(),
                "Tài khoản Admin sau khi đăng nhập phải được đưa tới Secure Area (/admin/dashboard).");
    }

    @Test
    @Order(8)
    @DisplayName("TC_LOGIN_08: Kiểm tra chuyển hướng vào Secure Area của Khách hàng (/customer/dashboard)")
    public void testAccessCustomerSecureAreaAfterLogin() {
        // Bước 1: Chưa đăng nhập mà truy cập thẳng /customer/dashboard -> Phải bị chặn đẩy về /login
        loginPage.navigateTo(TestData.CUSTOMER_DASHBOARD_URL);
        wait.until(ExpectedConditions.urlContains("/login"));
        Assertions.assertTrue(loginPage.getCurrentUrl().contains("/login"),
                "Chưa đăng nhập truy cập /customer/dashboard phải bị chuyển hướng về /login.");

        // Bước 2: Đăng nhập thành công -> Truy cập được vào /customer/dashboard và /profile
        loginPage.loginAs(TestData.VALID_CUSTOMER_EMAIL, TestData.VALID_CUSTOMER_PASSWORD);
        wait.until(ExpectedConditions.not(ExpectedConditions.urlContains("/login")));

        loginPage.navigateTo(TestData.CUSTOMER_DASHBOARD_URL);
        wait.until(ExpectedConditions.urlContains("/customer/dashboard"));
        Assertions.assertTrue(loginPage.getCurrentUrl().contains("/customer/dashboard"),
                "Sau khi đăng nhập, khách hàng phải truy cập thành công trang /customer/dashboard.");
    }

    @Test
    @Order(9)
    @DisplayName("TC_LOGIN_09: Kiểm tra nút Logout hoạt động chính xác")
    public void testLogoutButton() {
        // Đăng nhập trước bằng tài khoản Khách hàng
        loginPage.open();
        loginPage.loginAs(TestData.VALID_CUSTOMER_EMAIL, TestData.VALID_CUSTOMER_PASSWORD);
        loginPage.waitForRedirectAwayFromLogin();

        // Nhấn nút Đăng xuất trong menu tài khoản trên Header
        loginPage.logout();

        // Xác nhận sau khi đăng xuất đã quay về trang chủ và nút Đăng nhập lại xuất hiện
        String urlAfterLogout = loginPage.getCurrentUrl();
        Assertions.assertTrue(urlAfterLogout.contains("/home"),
                "Sau khi Logout phải chuyển hướng về trang chủ /home, thực tế: " + urlAfterLogout);
    }

    @Test
    @Order(10)
    @DisplayName("TC_LOGIN_10: Kiểm tra truy cập lại Secure Area sau khi Logout bị từ chối")
    public void testAccessSecureAreaAfterLogout() {
        // Bước 1: Đăng nhập vào Admin Dashboard (Secure Area)
        loginPage.open();
        loginPage.loginAs(TestData.VALID_ADMIN_EMAIL, TestData.VALID_ADMIN_PASSWORD);
        Assertions.assertTrue(loginPage.isAdminDashboardDisplayed());

        // Bước 2: Thực hiện Logout
        loginPage.logout();

        // Bước 3: Cố tình truy cập lại URL Secure Area (/admin/dashboard và /profile)
        loginPage.navigateTo(TestData.ADMIN_DASHBOARD_URL);
        wait.until(ExpectedConditions.urlContains("/login"));
        Assertions.assertTrue(loginPage.getCurrentUrl().contains("/login"),
                "Truy cập lại /admin/dashboard sau khi Logout bắt buộc phải bị AuthFilter đẩy về /login.");

        loginPage.navigateTo(TestData.PROFILE_URL);
        wait.until(ExpectedConditions.urlContains("/login"));
        Assertions.assertTrue(loginPage.getCurrentUrl().contains("/login"),
                "Truy cập lại /profile sau khi Logout bắt buộc phải bị ProfileServlet đẩy về /login.");
    }

    @ParameterizedTest(name = "TC_LOGIN_11 [{index}]: Username không hợp lệ = {0}")
    @MethodSource("com.javaweb.selenium.TestData#invalidUsernameProvider")
    @Order(11)
    @DisplayName("TC_LOGIN_11: Kiểm tra đăng nhập thất bại khi Username/Email không hợp lệ")
    public void testInvalidUsername(String invalidUsername, String password, String expectedError) {
        loginPage.open();

        // Gửi dữ liệu Username không hợp lệ lên LoginServlet
        loginPage.loginAs(invalidUsername, password);

        // Kiểm tra thông báo lỗi hiển thị trên giao diện khớp với LoginServlet
        Assertions.assertTrue(loginPage.isErrorMessageDisplayed(),
                "Phải hiển thị thông báo lỗi khi Username/Email không hợp lệ.");
        String actualError = loginPage.getErrorMessageText();
        Assertions.assertTrue(actualError.contains(expectedError),
                "Thông báo lỗi phải chứa '" + expectedError + "', nhưng thực tế là: " + actualError);
        Assertions.assertTrue(loginPage.getCurrentUrl().contains("/login"),
                "Khi đăng nhập thất bại, URL phải giữ nguyên ở trang /login.");
    }

    @ParameterizedTest(name = "TC_LOGIN_12 [{index}]: Password không hợp lệ = {0}")
    @MethodSource("com.javaweb.selenium.TestData#invalidPasswordProvider")
    @Order(12)
    @DisplayName("TC_LOGIN_12: Kiểm tra đăng nhập thất bại khi Password không hợp lệ")
    public void testInvalidPassword(String wrongPassword) {
        loginPage.open();

        // Sử dụng Email hợp lệ nhưng nhập sai mật khẩu
        loginPage.loginAs(TestData.VALID_CUSTOMER_EMAIL, wrongPassword);

        Assertions.assertTrue(loginPage.isErrorMessageDisplayed(),
                "Phải hiển thị khung thông báo lỗi khi nhập sai mật khẩu.");
        String actualError = loginPage.getErrorMessageText();
        Assertions.assertEquals(TestData.ERR_WRONG_CREDENTIALS, actualError,
                "Thông báo lỗi sai mật khẩu phải khớp chính xác thông báo từ LoginServlet.");
    }

    @Test
    @Order(13)
    @DisplayName("TC_LOGIN_13: Kiểm tra trường hợp bỏ trống Username")
    public void testEmptyUsername() {
        loginPage.open();

        // Bỏ trống Email, chỉ nhập Password và nhấn Submit
        loginPage.loginAs("", TestData.VALID_CUSTOMER_PASSWORD);

        // Kiểm tra validation HTML5 trên trình duyệt Chrome giữ người dùng ở lại /login
        String validationMsg = loginPage.getUsernameHtml5ValidationMessage();
        Assertions.assertFalse(validationMsg == null || validationMsg.isEmpty(),
                "Trình duyệt phải hiển thị cảnh báo bắt buộc nhập (required) tại trường Email/Username.");
        Assertions.assertTrue(loginPage.getCurrentUrl().contains("/login"),
                "Không được chuyển trang khi bỏ trống Username.");
    }

    @Test
    @Order(14)
    @DisplayName("TC_LOGIN_14: Kiểm tra trường hợp bỏ trống Password")
    public void testEmptyPassword() {
        loginPage.open();

        // Nhập Email hợp lệ, bỏ trống Password và nhấn Submit
        loginPage.loginAs(TestData.VALID_CUSTOMER_EMAIL, "");

        String validationMsg = loginPage.getPasswordHtml5ValidationMessage();
        Assertions.assertFalse(validationMsg == null || validationMsg.isEmpty(),
                "Trình duyệt phải hiển thị cảnh báo bắt buộc nhập (required) tại trường Password.");
        Assertions.assertTrue(loginPage.getCurrentUrl().contains("/login"),
                "Không được chuyển trang khi bỏ trống Password.");
    }

    @Test
    @Order(15)
    @DisplayName("TC_LOGIN_15: Kiểm tra trường hợp bỏ trống cả Username và Password")
    public void testBothFieldsEmpty() {
        loginPage.open();

        // Nhấn nút Submit ngay khi cả 2 ô đều trống
        loginPage.loginAs("", "");

        String emailValidationMsg = loginPage.getUsernameHtml5ValidationMessage();
        Assertions.assertFalse(emailValidationMsg == null || emailValidationMsg.isEmpty(),
                "Khi bỏ trống cả hai trường, trình duyệt phải chặn Submit và báo lỗi tại ô đầu tiên.");
        Assertions.assertTrue(loginPage.getCurrentUrl().contains("/login"),
                "URL phải giữ nguyên ở trang /login.");
    }

    @Test
    @Order(16)
    @DisplayName("TC_LOGIN_16: Kiểm tra thông báo lỗi từ Server khi bỏ trống thông tin (Bypass HTML5 required)")
    public void testServerSideErrorMessageOnEmptySubmit() {
        loginPage.open();

        // Bỏ qua validation HTML5 của trình duyệt để kiểm thử trực tiếp thông báo lỗi trả về từ LoginServlet
        loginPage.disableHtml5ValidationForServerTest();
        loginPage.loginAs("", "");

        Assertions.assertTrue(loginPage.isErrorMessageDisplayed(),
                "LoginServlet phải trả về khung thông báo lỗi .alert-danger khi nhận tham số rỗng.");
        Assertions.assertEquals(TestData.ERR_EMPTY_FIELDS_SERVER, loginPage.getErrorMessageText(),
                "Thông báo lỗi từ Server phải khớp với thông báo trong LoginServlet.java.");
    }
}
