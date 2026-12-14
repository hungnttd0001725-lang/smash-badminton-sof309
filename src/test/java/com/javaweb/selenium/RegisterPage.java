package com.javaweb.selenium;

import org.openqa.selenium.Alert;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

/**
 * Page Object Model (POM) cho trang Đăng Ký Thành Viên (/register).
 * Ánh xạ chính xác các phần tử trong register_v1.jsp và xử lý chọn địa giới hành chính động (VietnamAddress).
 */
public class RegisterPage {

    private final WebDriver driver;
    private final WebDriverWait wait;

    private final By registerForm = By.id("registerForm");
    private final By fullNameInput = By.name("fullName");
    private final By phoneInput = By.name("phone");
    private final By emailInput = By.name("email");
    private final By cccdInput = By.id("cccdInput");
    private final By mstInput = By.id("mstInput");
    private final By dobInput = By.id("dobInput");
    private final By passwordInput = By.id("password");
    private final By confirmPasswordInput = By.id("confirmPassword");
    private final By provinceSelect = By.id("provinceSelect");
    private final By districtSelect = By.id("districtSelect");
    private final By wardSelect = By.id("wardSelect");
    private final By streetInput = By.id("streetInput");
    private final By submitBtn = By.id("submitBtn");

    private final By serverErrorAlert = By.cssSelector("div.alert.alert-danger span");
    private final By confirmPasswordFeedback = By.cssSelector("#confirmPasswordFeedback span");

    public RegisterPage(WebDriver driver, WebDriverWait wait) {
        this.driver = driver;
        this.wait = wait;
    }

    public void open() {
        driver.get(TestData.REGISTER_URL);
        wait.until(ExpectedConditions.visibilityOfElementLocated(registerForm));
    }

    public String getPageTitle() {
        return driver.getTitle();
    }

    public String getCurrentUrl() {
        return driver.getCurrentUrl();
    }

    public void enterFullName(String fullName) {
        WebElement el = wait.until(ExpectedConditions.visibilityOfElementLocated(fullNameInput));
        el.clear();
        if (fullName != null && !fullName.isEmpty()) {
            el.sendKeys(fullName);
        }
    }

    public void enterPhone(String phone) {
        WebElement el = wait.until(ExpectedConditions.visibilityOfElementLocated(phoneInput));
        el.clear();
        if (phone != null && !phone.isEmpty()) {
            el.sendKeys(phone);
        }
    }

    public void enterEmail(String email) {
        WebElement el = wait.until(ExpectedConditions.visibilityOfElementLocated(emailInput));
        el.clear();
        if (email != null && !email.isEmpty()) {
            el.sendKeys(email);
        }
    }

    public void enterCccd(String cccd) {
        WebElement el = wait.until(ExpectedConditions.visibilityOfElementLocated(cccdInput));
        el.clear();
        if (cccd != null && !cccd.isEmpty()) {
            el.sendKeys(cccd);
        }
    }

    public void enterDob(String isoDate) {
        WebElement el = wait.until(ExpectedConditions.visibilityOfElementLocated(dobInput));
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].value = arguments[1];"
                        + "arguments[0].dispatchEvent(new Event('input', {bubbles: true}));"
                        + "arguments[0].dispatchEvent(new Event('change', {bubbles: true}));",
                el, isoDate != null ? isoDate : "");
    }

    public void enterPassword(String password) {
        WebElement el = wait.until(ExpectedConditions.visibilityOfElementLocated(passwordInput));
        el.clear();
        if (password != null && !password.isEmpty()) {
            el.sendKeys(password);
        }
    }

    public void enterConfirmPassword(String confirmPassword) {
        WebElement el = wait.until(ExpectedConditions.visibilityOfElementLocated(confirmPasswordInput));
        el.clear();
        if (confirmPassword != null && !confirmPassword.isEmpty()) {
            el.sendKeys(confirmPassword);
        }
    }

    public void selectAddress(String provinceName, String street) {
        WebElement provEl = wait.until(ExpectedConditions.visibilityOfElementLocated(provinceSelect));
        wait.until(d -> new Select(provEl).getOptions().size() > 1);
        new Select(provEl).selectByVisibleText(provinceName);

        WebElement distEl = wait.until(ExpectedConditions.elementToBeClickable(districtSelect));
        wait.until(d -> distEl.isEnabled() && new Select(distEl).getOptions().size() > 1);
        new Select(distEl).selectByIndex(1);

        WebElement wardEl = wait.until(ExpectedConditions.elementToBeClickable(wardSelect));
        wait.until(d -> wardEl.isEnabled() && new Select(wardEl).getOptions().size() > 1);
        new Select(wardEl).selectByIndex(1);

        WebElement streetEl = wait.until(ExpectedConditions.visibilityOfElementLocated(streetInput));
        streetEl.clear();
        streetEl.sendKeys(street);
    }

    public void clickSubmit() {
        WebElement btn = wait.until(ExpectedConditions.presenceOfElementLocated(submitBtn));
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block: 'center'});", btn);
        wait.until(ExpectedConditions.elementToBeClickable(btn)).click();
    }

    public void fillAndSubmit(String fullName, String phone, String email, String cccd,
                              String dobIso, String password, String confirmPassword,
                              String provinceName, String street) {
        enterFullName(fullName);
        enterPhone(phone);
        enterEmail(email);
        if (cccd != null && !cccd.isEmpty()) {
            enterCccd(cccd);
        }
        if (dobIso != null && !dobIso.isEmpty()) {
            enterDob(dobIso);
        }
        enterPassword(password);
        enterConfirmPassword(confirmPassword);
        if (provinceName != null && !provinceName.isEmpty()) {
            selectAddress(provinceName, street);
        }
        clickSubmit();
    }

    public boolean isServerErrorDisplayed() {
        try {
            return wait.until(ExpectedConditions.visibilityOfElementLocated(serverErrorAlert)).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public String getServerErrorText() {
        return wait.until(ExpectedConditions.visibilityOfElementLocated(serverErrorAlert)).getText().trim();
    }

    public String getConfirmPasswordFeedbackText() {
        return wait.until(ExpectedConditions.visibilityOfElementLocated(confirmPasswordFeedback)).getText().trim();
    }

    public String acceptAlertAndGetText() {
        Alert alert = wait.until(ExpectedConditions.alertIsPresent());
        String msg = alert.getText();
        alert.accept();
        return msg;
    }

    public boolean isRegistrationFormDisplayed() {
        return wait.until(ExpectedConditions.visibilityOfElementLocated(registerForm)).isDisplayed()
                && driver.findElement(submitBtn).isDisplayed();
    }
}
