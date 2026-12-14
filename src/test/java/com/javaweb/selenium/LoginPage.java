package com.javaweb.selenium;

import org.openqa.selenium.Alert;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.NoAlertPresentException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

/**
 * Lớp LoginPage áp dụng mẫu thiết kế Page Object Model (POM).
 * Đóng gói toàn bộ Locator (ID, Name, CSS Selector, XPath) và hành động tương tác
 * trên trang Đăng nhập (login_v1.jsp / login_v2.jsp) và Khu vực sau đăng nhập của Badminton Shop.
 */
public class LoginPage {

    private final WebDriver driver;
    private final WebDriverWait wait;

    // ==================== KHAI BÁO LOCATOR TRANG LOGIN ====================
    // Ánh xạ trực tiếp từ login_v1.jsp và login_v2.jsp

    // Ô nhập Email hoặc Tên đăng nhập: <input type="text" name="email" id="email" required ...>
    private final By usernameInput = By.id("email");
    private final By usernameByName = By.name("email");
    private final By usernameByXpath = By.xpath("//input[@id='email' or @name='email']");

    // Ô nhập Mật khẩu: <input type="password" name="password" id="password" required ...>
    private final By passwordInput = By.id("password");
    private final By passwordByName = By.name("password");
    private final By passwordByXpath = By.xpath("//input[@id='password' or @name='password']");

    // Nút Submit: V1 có id="submitBtn", V2 có id="submitLoginBtn" -> scope theo form login để tránh đụng form tìm kiếm header
    private final By submitButton = By.cssSelector("form[action$='/login'] button[type='submit']");
    private final By submitButtonByXpath = By.xpath("//form[contains(@action, '/login')]//button[@type='submit']");

    // Form đăng nhập chính (V1: #loginForm, V2: #cyberLoginForm)
    private final By loginForm = By.cssSelector("form[action$='/login']");

    // Hộp thông báo lỗi từ Server: <div class="alert alert-danger ..."><span>...</span></div>
    private final By errorAlertBox = By.cssSelector("div.alert.alert-danger");
    private final By errorAlertText = By.xpath("//div[contains(@class, 'alert-danger')]//span");

    // ==================== LOCATOR KHU VỰC SECURE AREA & LOGOUT ====================
    // Nút mở menu tài khoản trên thanh Header Client (khi đã đăng nhập)
    private final By userDropdownToggle = By.cssSelector(".header-actions .dropdown a[data-bs-toggle='dropdown']");

    // Link Đăng xuất: desktop Client dropdown, Admin Top Bar, hoặc Admin Sidebar
    private final By desktopClientLogoutLink = By.cssSelector(".header-actions .dropdown-menu a[href$='/logout']");
    private final By adminHeaderLogoutLink = By.cssSelector(".navbar-admin-vip a[href$='/logout']");
    private final By logoutLink = By.cssSelector("a[href$='/logout']");
    private final By confirmModalSubmitBtn = By.id("globalConfirmSubmitBtn");

    // Phần tử nhận diện trang Admin Dashboard (Secure Area của Admin)
    private final By adminMainContent = By.cssSelector(".admin-main-content, .admin-shell");

    /**
     * Hàm khởi tạo Page Object nhận WebDriver và WebDriverWait từ BaseTest.
     */
    public LoginPage(WebDriver driver, WebDriverWait wait) {
        this.driver = driver;
        this.wait = wait;
    }

    // ==================== CÁC HÀNH ĐỘNG TRÊN TRANG LOGIN ====================

    /**
     * Mở trang Đăng nhập của website Badminton Shop.
     */
    public void open() {
        driver.get(TestData.LOGIN_URL);
        // Đợi form đăng nhập hiển thị hoàn toàn trước khi thao tác
        wait.until(ExpectedConditions.visibilityOfElementLocated(usernameInput));
    }

    /**
     * Điều hướng trình duyệt tới một URL bất kỳ (dùng kiểm tra Secure Area).
     */
    public void navigateTo(String url) {
        driver.get(url);
    }

    /**
     * Lấy tiêu đề (Title) hiện tại của trang web.
     */
    public String getPageTitle() {
        return driver.getTitle();
    }

    /**
     * Lấy URL hiện tại trên thanh địa chỉ trình duyệt.
     */
    public String getCurrentUrl() {
        return driver.getCurrentUrl();
    }

    /**
     * Kiểm tra ô nhập Username/Email có hiển thị trên màn hình hay không.
     */
    public boolean isUsernameDisplayed() {
        return driver.findElement(usernameInput).isDisplayed();
    }

    /**
     * Kiểm tra ô nhập Username/Email có cho phép nhập liệu hay không.
     */
    public boolean isUsernameEnabled() {
        return driver.findElement(usernameInput).isEnabled();
    }

    /**
     * Kiểm tra ô nhập Password có hiển thị hay không.
     */
    public boolean isPasswordDisplayed() {
        return driver.findElement(passwordInput).isDisplayed();
    }

    /**
     * Kiểm tra thuộc tính type của ô Password (phải là "password" để che ký tự).
     */
    public String getPasswordInputType() {
        return driver.findElement(passwordInput).getDomAttribute("type");
    }

    /**
     * Lấy giá trị hiện tại trong ô Username/Email.
     */
    public String getUsernameValue() {
        return driver.findElement(usernameInput).getDomProperty("value");
    }

    /**
     * Lấy giá trị hiện tại trong ô Password.
     */
    public String getPasswordValue() {
        return driver.findElement(passwordInput).getDomProperty("value");
    }

    /**
     * Kiểm tra nút Submit có hiển thị hay không.
     */
    public boolean isSubmitButtonDisplayed() {
        return driver.findElement(submitButton).isDisplayed();
    }

    /**
     * Kiểm tra nút Submit có đang ở trạng thái kích hoạt (enabled) hay không.
     */
    public boolean isSubmitButtonEnabled() {
        return driver.findElement(submitButton).isEnabled();
    }

    /**
     * Lấy nội dung chữ hiển thị trên nút Submit (VD: "Đăng Nhập Ngay").
     */
    public String getSubmitButtonText() {
        return driver.findElement(submitButton).getText().trim();
    }

    /**
     * Kiểm tra Form đăng nhập có đang hiển thị đầy đủ qua XPath hay không.
     */
    public boolean isLoginFormVisible() {
        return driver.findElement(usernameByXpath).isDisplayed()
                && driver.findElement(passwordByXpath).isDisplayed()
                && driver.findElement(submitButtonByXpath).isDisplayed();
    }

    /**
     * Nhập giá trị vào ô Email / Tên đăng nhập.
     */
    public void enterUsername(String username) {
        WebElement emailField = wait.until(ExpectedConditions.visibilityOfElementLocated(usernameByName));
        emailField.clear();
        if (username != null) {
            emailField.sendKeys(username);
        }
    }

    /**
     * Nhập giá trị vào ô Mật khẩu.
     */
    public void enterPassword(String password) {
        WebElement pwdField = wait.until(ExpectedConditions.visibilityOfElementLocated(passwordByName));
        pwdField.clear();
        if (password != null) {
            pwdField.sendKeys(password);
        }
    }

    /**
     * Nhấn nút Đăng Nhập Ngay (Submit).
     */
    public void clickSubmit() {
        WebElement btn = wait.until(ExpectedConditions.presenceOfElementLocated(submitButton));
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].scrollIntoView({behavior: 'instant', block: 'center'});", btn);
        wait.until(ExpectedConditions.elementToBeClickable(btn)).click();
    }

    /**
     * Thực hiện trọn vẹn quy trình: nhập Username, nhập Password và nhấn Submit.
     */
    public void loginAs(String username, String password) {
        enterUsername(username);
        enterPassword(password);
        clickSubmit();
    }

    /**
     * Tắt thuộc tính HTML5 'novalidate' trên form để kiểm thử thông báo lỗi trả về từ Server (LoginServlet).
     * Lưu ý: Mặc định thẻ input trong login_v1.jsp có thuộc tính 'required'.
     */
    public void disableHtml5ValidationForServerTest() {
        WebElement form = driver.findElement(loginForm);
        ((JavascriptExecutor) driver).executeScript("arguments[0].setAttribute('novalidate', 'true');", form);
    }

    /**
     * Lấy thông báo kiểm tra hợp lệ mặc định của trình duyệt Chrome (HTML5 validationMessage)
     * khi người dùng bỏ trống trường có thuộc tính 'required'.
     */
    public String getUsernameHtml5ValidationMessage() {
        return driver.findElement(usernameInput).getDomProperty("validationMessage");
    }

    public String getPasswordHtml5ValidationMessage() {
        return driver.findElement(passwordInput).getDomProperty("validationMessage");
    }

    /**
     * Kiểm tra khung thông báo lỗi (.alert-danger) từ Server có hiển thị hay không.
     */
    public boolean isErrorMessageDisplayed() {
        WebElement alert = wait.until(ExpectedConditions.visibilityOfElementLocated(errorAlertBox));
        return alert.isDisplayed();
    }

    /**
     * Lấy nội dung văn bản thông báo lỗi từ Server hiển thị trên màn hình.
     */
    public String getErrorMessageText() {
        WebElement alertSpan = wait.until(ExpectedConditions.visibilityOfElementLocated(errorAlertText));
        return alertSpan.getText().trim();
    }

    /**
     * Kiểm tra xem trình duyệt đã chuyển hướng khỏi trang /login thành công chưa.
     */
    public void waitForRedirectAwayFromLogin() {
        wait.until(ExpectedConditions.not(ExpectedConditions.urlContains("/login")));
    }

    /**
     * Kiểm tra xem trang Admin Dashboard (Secure Area) có hiển thị hay không.
     */
    public boolean isAdminDashboardDisplayed() {
        wait.until(ExpectedConditions.urlContains("/admin/dashboard"));
        return wait.until(ExpectedConditions.visibilityOfElementLocated(adminMainContent)).isDisplayed();
    }

    /**
     * Thực hiện thao tác nhấn nút Đăng xuất (Logout) trên giao diện web.
     * Tự động hỗ trợ cả giao diện Client (mở dropdown tài khoản) và giao diện Admin (xử lý hộp thoại confirm).
     */
    public void logout() {
        WebElement logoutBtn = null;
        boolean isAdminLogout = false;

        // Nếu đang ở giao diện Client có menu dropdown tài khoản -> click mở dropdown trước rồi chọn link desktop
        java.util.List<WebElement> dropdowns = driver.findElements(userDropdownToggle);
        if (!dropdowns.isEmpty() && dropdowns.get(0).isDisplayed()) {
            WebElement dropdown = wait.until(ExpectedConditions.elementToBeClickable(dropdowns.get(0)));
            dropdown.click();
            logoutBtn = wait.until(ExpectedConditions.elementToBeClickable(desktopClientLogoutLink));
        } else {
            isAdminLogout = true;
            // Giao diện Admin: ưu tiên nút Đăng xuất trên Top Header Bar
            for (WebElement candidate : driver.findElements(adminHeaderLogoutLink)) {
                if (candidate.isDisplayed()) {
                    logoutBtn = candidate;
                    break;
                }
            }
            if (logoutBtn == null) {
                for (WebElement candidate : driver.findElements(logoutLink)) {
                    if (candidate.isDisplayed()) {
                        logoutBtn = candidate;
                        break;
                    }
                }
            }
            if (logoutBtn == null) {
                logoutBtn = wait.until(ExpectedConditions.elementToBeClickable(logoutLink));
            }
            ((JavascriptExecutor) driver).executeScript(
                    "arguments[0].scrollIntoView({behavior: 'instant', block: 'center'});", logoutBtn);
            wait.until(ExpectedConditions.elementToBeClickable(logoutBtn));
        }

        logoutBtn.click();

        // Chỉ trang Admin mới bật Bootstrap Confirm Modal (#globalConfirmModal.show) hoặc alert confirm
        if (isAdminLogout) {
            By visibleModalOk = By.cssSelector("#globalConfirmModal.show #globalConfirmSubmitBtn");
            java.util.List<WebElement> modalOkBtns = driver.findElements(visibleModalOk);
            if (!modalOkBtns.isEmpty()) {
                wait.until(ExpectedConditions.elementToBeClickable(visibleModalOk)).click();
            } else {
                try {
                    Alert alert = driver.switchTo().alert();
                    alert.accept();
                } catch (NoAlertPresentException ignored) {
                    // Không có alert gốc
                }
            }
        }

        // Đợi chuyển hướng về trang chủ sau khi đăng xuất
        wait.until(ExpectedConditions.urlContains("/home"));
    }
}
