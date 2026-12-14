package com.javaweb.selenium;

import io.github.bonigarcia.wdm.WebDriverManager;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.extension.AfterTestExecutionCallback;
import org.junit.jupiter.api.extension.ExtensionContext;
import org.junit.jupiter.api.extension.RegisterExtension;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.Duration;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * Lớp BaseTest đóng vai trò lớp nền tảng cho mọi lớp kiểm thử Selenium UI.
 * Chức năng chính:
 * 1. Tự động tải và cấu hình ChromeDriver thông qua WebDriverManager.
 * 2. Khởi tạo Chrome Browser và WebDriverWait trước mỗi Test Case (@BeforeEach).
 * 3. Theo dõi kết quả từng Test Case: in trạng thái PASS/FAIL và tự động chụp ảnh màn hình khi FAIL.
 * 4. Đóng trình duyệt an toàn sau mỗi Test Case (@AfterEach).
 */
public class BaseTest {

    protected WebDriver driver;
    protected WebDriverWait wait;

    /**
     * Extension lắng nghe kết quả thực thi ngay sau khi phương thức @Test kết thúc
     * (chạy trước @AfterEach) để kịp chụp ảnh màn hình trước khi đóng Chrome.
     */
    @RegisterExtension
    AfterTestExecutionCallback screenshotOnFailureWatcher = new AfterTestExecutionCallback() {
        @Override
        public void afterTestExecution(ExtensionContext context) {
            String testName = context.getDisplayName();
            if (context.getExecutionException().isPresent()) {
                System.err.println("❌ [FAIL] Test Case thất bại: " + testName);
                captureScreenshot(context.getRequiredTestMethod().getName());
            } else {
                System.out.println("✅ [PASS] Test Case thành công: " + testName);
            }
        }
    };

    /**
     * Khởi tạo trình duyệt Chrome trước mỗi Test Case.
     */
    @BeforeEach
    public void setUp() {
        // Tự động tải ChromeDriver phù hợp với phiên bản Chrome trên máy
        WebDriverManager.chromedriver().setup();

        ChromeOptions options = new ChromeOptions();
        options.addArguments("--start-maximized");
        options.addArguments("--remote-allow-origins=*");

        // Chạy ngầm (headless) mặc định để không tự mở cửa sổ/tab Chrome làm gián đoạn trình duyệt người dùng; truyền -Dheadless=false nếu muốn xem trực tiếp
        if (!"false".equalsIgnoreCase(System.getProperty("headless"))) {
            options.addArguments("--headless=new");
            options.addArguments("--window-size=1920,1080");
        }

        driver = new ChromeDriver(options);
        driver.manage().timeouts().implicitlyWait(Duration.ofSeconds(3));
        wait = new WebDriverWait(driver, Duration.ofSeconds(10));
    }

    /**
     * Đóng trình duyệt Chrome sau mỗi Test Case để giải phóng bộ nhớ.
     */
    @AfterEach
    public void tearDown() {
        if (driver != null) {
            driver.quit();
            driver = null;
        }
    }

    /**
     * Chụp ảnh màn hình khi Test Case thất bại và lưu vào thư mục target/screenshots/.
     */
    protected void captureScreenshot(String methodName) {
        if (driver == null) {
            return;
        }
        try {
            File srcFile = ((TakesScreenshot) driver).getScreenshotAs(OutputType.FILE);
            Path screenshotDir = Paths.get("target", "screenshots");
            Files.createDirectories(screenshotDir);

            String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss"));
            String safeName = methodName.replaceAll("[^a-zA-Z0-9_-]", "_");
            Path destPath = screenshotDir.resolve(safeName + "_" + timestamp + ".png");

            Files.copy(srcFile.toPath(), destPath);
            System.err.println("📸 Đã lưu ảnh chụp màn hình lỗi tại: " + destPath.toAbsolutePath());
        } catch (IOException e) {
            System.err.println("⚠️ Không thể lưu ảnh màn hình: " + e.getMessage());
        }
    }
}
