package com.javaweb.selenium;

import com.javaweb.connect.DBConnection;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.MethodOrderer;
import org.junit.jupiter.api.Order;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestMethodOrder;

import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 * Bộ kiểm thử Selenium UI tự động cho luồng CRUD Sản phẩm Admin (/admin/products) — Yêu cầu Y4.
 * Tự chọn webpage CRUD: Quản lý Sản phẩm (Create -> Read/Search -> Update -> Soft Delete/Deactivate).
 * Dọn sạch dữ liệu test khỏi SAN_PHAM trong @BeforeAll và @AfterAll để giữ nguyên dữ liệu gốc.
 */
@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
@DisplayName("Selenium UI Automation - CRUD Quản Lý Sản Phẩm (/admin/products)")
public class AdminProductCrudTest extends BaseTest {

    private static final String PRODUCT_CREATED_NAME = "AUTO_TEST_SELENIUM Vot Yonex Astrox Pro 2026";
    private static final String PRODUCT_UPDATED_NAME = "AUTO_TEST_SELENIUM Vot Yonex Astrox Updated";

    private LoginPage loginPage;
    private AdminProductPage adminProductPage;

    @BeforeAll
    public static void cleanupBeforeSuite() {
        cleanupTestProducts();
    }

    @AfterAll
    public static void cleanupAfterSuite() {
        cleanupTestProducts();
    }

    private static void cleanupTestProducts() {
        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) {
                return;
            }
            try (PreparedStatement psLog = conn.prepareStatement(
                    "DELETE FROM NHAT_KY_HE_THONG WHERE CHARINDEX('[AUTO_TEST]', HanhDong) > 0 OR CHARINDEX('AUTO_TEST_SELENIUM', HanhDong) > 0")) {
                psLog.executeUpdate();
            } catch (Exception ignored) {
            }
            try (PreparedStatement psSp = conn.prepareStatement(
                    "DELETE FROM SAN_PHAM WHERE CHARINDEX('[AUTO_TEST]', TenSanPham) > 0 OR TenSanPham LIKE 'AUTO_TEST_SELENIUM%'")) {
                psSp.executeUpdate();
            }
        } catch (Exception ignored) {
        }
    }

    @BeforeEach
    public void loginAsAdminAndInitPage() {
        loginPage = new LoginPage(driver, wait);
        adminProductPage = new AdminProductPage(driver, wait);
        loginPage.open();
        loginPage.loginAs(TestData.VALID_ADMIN_EMAIL, TestData.VALID_ADMIN_PASSWORD);
        Assertions.assertTrue(loginPage.isAdminDashboardDisplayed(),
                "Admin phải đăng nhập thành công trước khi vào CRUD Sản phẩm.");
        adminProductPage.openList();
    }

    @Test
    @Order(1)
    @DisplayName("TC_CRUD_01 [Read]: Truy cập danh sách sản phẩm và kiểm tra hiển thị bảng")
    public void testAdminProductListLoads() {
        Assertions.assertTrue(adminProductPage.isProductTableDisplayed(),
                "Bảng #productTable phải hiển thị khi mở /admin/products.");
        Assertions.assertTrue(adminProductPage.countVisibleProductRows() > 0,
                "Bảng sản phẩm phải chứa ít nhất 1 sản phẩm từ CSDL.");
    }

    @Test
    @Order(2)
    @DisplayName("TC_CRUD_02 [Create]: Thêm mới sản phẩm hợp lệ qua giao diện Admin")
    public void testCreateProduct() {
        adminProductPage.clickAddNewProduct();
        adminProductPage.fillProductForm(
                1, PRODUCT_CREATED_NAME, "2500000", "15", "Yonex",
                "Sản phẩm tạo bởi Selenium WebDriver UI Automation Test."
        );
        adminProductPage.submitProductForm();

        Assertions.assertTrue(adminProductPage.isProductRowVisible(PRODUCT_CREATED_NAME),
                "Sản phẩm vừa thêm mới phải hiển thị ngay trong danh sách /admin/products.");
        Assertions.assertEquals("15", adminProductPage.getProductRowStock(PRODUCT_CREATED_NAME));
        Assertions.assertEquals("Active", adminProductPage.getProductRowStatus(PRODUCT_CREATED_NAME));
    }

    @Test
    @Order(3)
    @DisplayName("TC_CRUD_03 [Search/Read]: Tìm kiếm sản phẩm theo tên trong bộ lọc realtime")
    public void testSearchCreatedProduct() {
        adminProductPage.searchProduct("Astrox Pro 2026");

        Assertions.assertTrue(adminProductPage.isProductRowVisible(PRODUCT_CREATED_NAME),
                "Bộ lọc phải tìm thấy sản phẩm [AUTO_TEST] vừa tạo.");
        Assertions.assertEquals(1, adminProductPage.countVisibleProductRows(),
                "Khi tìm đúng tên duy nhất, bảng chỉ hiển thị 1 dòng kết quả.");
    }

    @Test
    @Order(4)
    @DisplayName("TC_CRUD_04 [Update]: Cập nhật tên, giá bán và tồn kho sản phẩm")
    public void testUpdateProduct() {
        adminProductPage.clickEditProduct(PRODUCT_CREATED_NAME);
        adminProductPage.fillProductForm(
                1, PRODUCT_UPDATED_NAME, "2850000", "25", "Yonex",
                "Mô tả đã được cập nhật bởi Selenium UI Automation Test."
        );
        adminProductPage.submitProductForm();

        Assertions.assertTrue(adminProductPage.isProductRowVisible(PRODUCT_UPDATED_NAME),
                "Tên sản phẩm mới sau cập nhật phải hiển thị trong bảng.");
        Assertions.assertEquals("25", adminProductPage.getProductRowStock(PRODUCT_UPDATED_NAME));
    }

    @Test
    @Order(5)
    @DisplayName("TC_CRUD_05 [Delete]: Ngừng bán sản phẩm với xác nhận Bootstrap Modal")
    public void testSoftDeleteProduct() {
        adminProductPage.deactivateProduct(PRODUCT_UPDATED_NAME);

        Assertions.assertTrue(adminProductPage.isProductRowVisible(PRODUCT_UPDATED_NAME),
                "Sản phẩm vẫn còn dòng trong bảng Admin nhưng chuyển trạng thái.");
        Assertions.assertEquals("Inactive", adminProductPage.getProductRowStatus(PRODUCT_UPDATED_NAME),
                "Sau khi bấm Ngừng bán và xác nhận modal, trạng thái phải chuyển sang Inactive.");
    }
}
