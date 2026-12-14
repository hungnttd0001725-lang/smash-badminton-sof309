package com.javaweb.selenium;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

/**
 * Page Object Model (POM) cho trang Quản Lý Sản Phẩm Admin (/admin/products).
 * Bao phủ đầy đủ thao tác CRUD: Tạo mới (Create), Tìm kiếm/Đọc (Read), Cập nhật (Update), Ngừng bán/Mở bán (Delete/Activate).
 */
public class AdminProductPage {

    private final WebDriver driver;
    private final WebDriverWait wait;

    private final By productTable = By.id("productTable");
    private final By addNewBtn = By.cssSelector(".admin-main-content a[href*='/admin/products?action=add']");
    private final By searchInput = By.id("searchProductKeyword");
    private final By filterBtn = By.id("btnApplyFilter");
    private final By resetFilterBtn = By.id("btnResetFilter");

    // Locators trên product_form_v1.jsp
    private final By productForm = By.id("productForm");
    private final By categorySelect = By.id("maDanhMuc");
    private final By nameInput = By.id("tenSanPham");
    private final By priceInput = By.id("gia");
    private final By stockInput = By.id("soLuongTon");
    private final By brandInput = By.id("thuongHieu");
    private final By descTextarea = By.id("moTa");
    private final By saveFormBtn = By.cssSelector("#productForm button[type='submit']");

    // Modal xác nhận thao tác trong animations.js
    private final By confirmModalSubmitBtn = By.id("globalConfirmSubmitBtn");

    public AdminProductPage(WebDriver driver, WebDriverWait wait) {
        this.driver = driver;
        this.wait = wait;
    }

    public void openList() {
        driver.get(TestData.ADMIN_PRODUCTS_URL);
        wait.until(ExpectedConditions.visibilityOfElementLocated(productTable));
    }

    public boolean isProductTableDisplayed() {
        return wait.until(ExpectedConditions.visibilityOfElementLocated(productTable)).isDisplayed();
    }

    private void scrollAndClick(WebElement element) {
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].scrollIntoView({behavior: 'instant', block: 'center'});", element);
        try {
            wait.until(ExpectedConditions.elementToBeClickable(element)).click();
        } catch (org.openqa.selenium.ElementClickInterceptedException ex) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", element);
        }
    }

    public void clickAddNewProduct() {
        WebElement btn = wait.until(ExpectedConditions.presenceOfElementLocated(addNewBtn));
        scrollAndClick(btn);
        wait.until(ExpectedConditions.visibilityOfElementLocated(productForm));
    }

    public void fillProductForm(int categoryIndex, String name, String price, String stock, String brand, String desc) {
        WebElement catEl = wait.until(ExpectedConditions.visibilityOfElementLocated(categorySelect));
        Select catSelect = new Select(catEl);
        if (categoryIndex >= 1 && catSelect.getOptions().size() > categoryIndex) {
            catSelect.selectByIndex(categoryIndex);
        } else if (catSelect.getOptions().size() > 1) {
            catSelect.selectByIndex(1);
        }

        WebElement nameEl = wait.until(ExpectedConditions.visibilityOfElementLocated(nameInput));
        nameEl.clear();
        nameEl.sendKeys(name);

        WebElement priceEl = driver.findElement(priceInput);
        priceEl.clear();
        priceEl.sendKeys(price);

        WebElement stockEl = driver.findElement(stockInput);
        stockEl.clear();
        stockEl.sendKeys(stock);

        WebElement brandEl = driver.findElement(brandInput);
        brandEl.clear();
        brandEl.sendKeys(brand);

        if (desc != null) {
            WebElement descEl = driver.findElement(descTextarea);
            descEl.clear();
            descEl.sendKeys(desc);
        }
    }

    public void submitProductForm() {
        WebElement submit = wait.until(ExpectedConditions.presenceOfElementLocated(saveFormBtn));
        scrollAndClick(submit);
        wait.until(ExpectedConditions.visibilityOfElementLocated(productTable));
    }

    public void searchProduct(String keyword) {
        WebElement input = wait.until(ExpectedConditions.visibilityOfElementLocated(searchInput));
        input.clear();
        input.sendKeys(keyword);
        driver.findElement(filterBtn).click();
    }

    public void resetSearch() {
        driver.findElement(resetFilterBtn).click();
    }

    public boolean isProductRowVisible(String productName) {
        By rowLocator = By.cssSelector("tr[data-product-name='" + productName.replace("'", "\\'") + "']");
        java.util.List<WebElement> rows = driver.findElements(rowLocator);
        return !rows.isEmpty() && rows.get(0).isDisplayed();
    }

    public String getProductRowStatus(String productName) {
        By rowLocator = By.cssSelector("tr[data-product-name='" + productName.replace("'", "\\'") + "']");
        WebElement row = wait.until(ExpectedConditions.presenceOfElementLocated(rowLocator));
        return row.getAttribute("data-status");
    }

    public String getProductRowStock(String productName) {
        By rowLocator = By.cssSelector("tr[data-product-name='" + productName.replace("'", "\\'") + "']");
        WebElement row = wait.until(ExpectedConditions.presenceOfElementLocated(rowLocator));
        return row.getAttribute("data-stock");
    }

    public void clickEditProduct(String productName) {
        By rowLocator = By.cssSelector("tr[data-product-name='" + productName.replace("'", "\\'") + "']");
        WebElement row = wait.until(ExpectedConditions.visibilityOfElementLocated(rowLocator));
        WebElement editBtn = row.findElement(By.cssSelector("a[href*='action=edit']"));
        scrollAndClick(editBtn);
        wait.until(ExpectedConditions.visibilityOfElementLocated(productForm));
    }

    public void deactivateProduct(String productName) {
        By rowLocator = By.cssSelector("tr[data-product-name='" + productName.replace("'", "\\'") + "']");
        WebElement row = wait.until(ExpectedConditions.visibilityOfElementLocated(rowLocator));
        WebElement delBtn = row.findElement(By.cssSelector("form button.btn-outline-danger[type='submit']"));
        scrollAndClick(delBtn);

        // Xác nhận trong Bootstrap Modal (#globalConfirmSubmitBtn) của animations.js
        WebElement okBtn = wait.until(ExpectedConditions.elementToBeClickable(confirmModalSubmitBtn));
        okBtn.click();
        wait.until(ExpectedConditions.stalenessOf(row));
        wait.until(ExpectedConditions.visibilityOfElementLocated(productTable));
    }

    public int countVisibleProductRows() {
        int count = 0;
        for (WebElement row : driver.findElements(By.cssSelector("#productTable tbody tr.product-row-dropzone"))) {
            if (row.isDisplayed()) {
                count++;
            }
        }
        return count;
    }
}
