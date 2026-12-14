package com.javaweb.test;

import com.javaweb.model.NguoiDung;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Enterprise Production-Ready Verification Test Suite:
 * 1. Strict Role Boundary: Only Guest, Customer, Admin permitted; Staff,
 * Technician, Warehouse fully deactivated.
 * 2. Zero-Mock & Pure SQL: No static in-memory fallback collections or dummy
 * generators in DAOs.
 * 3. Database Schema Integrity: Complete CREATE TABLE declarations with 0 patch
 * queries (no sys.columns).
 * 4. Dual-Theme Synchronization: V1 Pure White Canvas vs V2 Titanium Obsidian
 * Dark Mode with high contrast typography.
 * 5. Clean UI & Menu Hygiene: Complete excision of Technician, Cashier, and
 * Warehouse views and menus.
 */
public class EnterpriseV2ThemeAndThreeRolePureSqlTest {

    private static final Path ROOT_DIR = Paths.get("").toAbsolutePath();
    private static final Path DB_SCRIPT_PATH = ROOT_DIR.resolve("Database").resolve("database.sql");
    private static final Path CSS_PATH = ROOT_DIR.resolve("src").resolve("main").resolve("webapp").resolve("assets")
            .resolve("css").resolve("cyber-v2-revolution.css");
    private static final Path VIEWS_DIR = ROOT_DIR.resolve("src").resolve("main").resolve("webapp").resolve("views");

    @Test
    @DisplayName("REQ-01: User Role Hierarchy restricts to Guest, Customer, Admin; Legacy roles return false")
    void testStrictUserRoleBoundary() {
        NguoiDung admin = new NguoiDung();
        admin.setVaiTro("Admin");
        assertTrue(admin.isAdmin(), "Admin role must validate isAdmin()");
        assertFalse(admin.isCustomer(), "Admin is not a Customer");
        assertFalse(admin.isStaff(), "Staff role must be permanently deactivated");
        assertFalse(admin.isTechnician(), "Technician role must be permanently deactivated");
        assertFalse(admin.isWarehouse(), "Warehouse role must be permanently deactivated");
        assertTrue(admin.isTechnicianOrAdmin(), "Admin must retain technician/admin fallback authorization");

        NguoiDung customer = new NguoiDung();
        customer.setVaiTro("Customer");
        assertTrue(customer.isCustomer(), "Customer role must validate isCustomer()");
        assertFalse(customer.isAdmin(), "Customer is not Admin");
        assertFalse(customer.isStaff(), "Customer is not Staff");
        assertFalse(customer.isTechnician(), "Customer is not Technician");
        assertFalse(customer.isWarehouse(), "Customer is not Warehouse");

        NguoiDung legacyStaff = new NguoiDung();
        legacyStaff.setVaiTro("Staff");
        assertFalse(legacyStaff.isStaff(), "Staff checks must unconditionally evaluate to false");
        assertFalse(legacyStaff.isAdmin(), "Staff is not Admin");

        NguoiDung legacyTech = new NguoiDung();
        legacyTech.setVaiTro("Technician");
        assertFalse(legacyTech.isTechnician(), "Technician checks must unconditionally evaluate to false");
        assertFalse(legacyTech.isTechnicianOrAdmin(), "Technician authorization must evaluate to false for non-admins");
    }

    @Test
    @DisplayName("REQ-02: Zero-Mock & 100% Pure SQL Verification - No FALLBACK_ static lists in DAOs")
    void testZeroMockStaticFallbackListsInDaos() throws Exception {
        String[] daoClasses = {
                "com.javaweb.dao.BaoHanhSanPhamDAO",
                "com.javaweb.dao.SystemConfigDAO",
                "com.javaweb.dao.PhieuNhapKhoDAO",
                "com.javaweb.dao.NhaCungCapDAO",
                "com.javaweb.dao.DichVuDanCuocDAO",
                "com.javaweb.dao.CaLamViecDAO"
        };

        for (String className : daoClasses) {
            Class<?> clazz = Class.forName(className);
            Field[] fields = clazz.getDeclaredFields();
            for (Field field : fields) {
                if (Modifier.isStatic(field.getModifiers())) {
                    assertFalse(
                            field.getName().startsWith("FALLBACK_"),
                            "DAO " + className + " must NOT declare in-memory fallback list: " + field.getName());
                }
            }
        }
    }

    @Test
    @DisplayName("REQ-03: database.sql has full CREATE TABLE columns and zero sys.columns patch statements")
    void testDatabaseSqlIntegrityAndNoPatches() throws IOException {
        assertTrue(Files.exists(DB_SCRIPT_PATH), "Database/database.sql must exist");
        String sql = Files.readString(DB_SCRIPT_PATH);

        // 1. Tuyệt đối không được dùng lệnh vá chắp vá sys.columns
        assertFalse(sql.contains("sys.columns"),
                "Database script must NOT contain dynamic sys.columns patch statements");
        assertFalse(sql.contains("IF NOT EXISTS (SELECT 1 FROM sys.columns"), "No IF NOT EXISTS sys.columns allowed");

        // 2. CREATE TABLE NGUOI_DUNG đầy đủ các cột cốt lõi
        assertTrue(sql.contains("CREATE TABLE NGUOI_DUNG"), "Must define CREATE TABLE NGUOI_DUNG");
        assertTrue(sql.contains("NgaySinh DATE NULL"), "NGUOI_DUNG must include NgaySinh");
        assertTrue(sql.contains("CCCD VARCHAR(20)"), "NGUOI_DUNG must include CCCD");
        assertTrue(sql.contains("MaSoThue VARCHAR(30)"), "NGUOI_DUNG must include MaSoThue");
        assertTrue(sql.contains("Username VARCHAR(50)"), "NGUOI_DUNG must include Username");
        assertTrue(sql.contains("CHECK (VaiTro IN ('Admin', 'Customer'))"),
                "VaiTro must strictly restrict to Admin and Customer");

        // 3. Đảm bảo toàn vẹn 100 sản phẩm gốc
        Matcher matcher = Pattern.compile("(?m)^\\((\\d+),\\s*\\d+,\\s*N'").matcher(sql);
        int productCount = 0;
        while (matcher.find()) {
            productCount++;
        }
        assertEquals(100, productCount, "database.sql must preserve exactly 100 original products");
        assertTrue(sql.contains("(100, 1, N'Yonex Astrox Nextage'"), "Must contain product #100");
    }

    @Test
    @DisplayName("REQ-04: Theme Dual-Engine (V1 White vs V2 Titanium Obsidian) and Clear Typography")
    void testThemeDualEngineAndTypographyContrast() throws IOException {
        assertTrue(Files.exists(CSS_PATH), "cyber-v2-revolution.css must exist");
        String css = Files.readString(CSS_PATH);

        // 1. Kiểm tra biến không gian V2 Obsidian & Titanium Ocean Slate
        assertTrue(css.contains("--cyber-space: #0b1328;"),
                "Background space variable must be Titanium Ocean Slate #0b1328");
        assertTrue(css.contains("#080d1a"), "Must include Titanium Obsidian #080d1a atmosphere layer");
        assertTrue(css.contains(".header-hotline-capsule"), "Hotline capsule must be styled");
        assertTrue(css.contains(".header-hotline-title"), "Hotline title must be styled");
        assertTrue(css.contains(".header-hotline-number"), "Hotline number must be styled");

        // 2. Kiểm tra bộ quy tắc V1 nền trắng đồng bộ
        assertTrue(css.contains("body:not(.cyber-body)"), "Must define distinct styles for V1 White Canvas");
        assertTrue(css.contains("background: #ffffff !important;"), "V1 canvas must enforce clean white background");

        // 3. Kiểm tra bộ quy tắc V2 nền đen nổi bật & triệt tiêu chữ đen chìm nền
        assertTrue(css.contains(".cyber-body .text-dark"), "Must override text-dark to bright contrast on V2");
        assertTrue(css.contains("color: #ffffff !important"), "Must force high-contrast white text for dark labels");
    }

    @Test
    @DisplayName("REQ-05: Excision of Staff, Technician, and Warehouse UI from Menus and Headers")
    void testExcisionOfLegacyRoleMenus() throws IOException {
        Path sidebarV2 = VIEWS_DIR.resolve("layout").resolve("sidebar_admin_v2.jsp");
        assertTrue(Files.exists(sidebarV2), "sidebar_admin_v2.jsp must exist");
        String sbContent = Files.readString(sidebarV2);

        // Kiểm tra loại bỏ các menu theo yêu cầu
        assertFalse(sbContent.contains("/technician"), "Admin sidebar must NOT link to technician workspace");
        assertTrue(sbContent.contains("/admin/stringing"), "Admin sidebar retains admin stringing");
        assertTrue(sbContent.contains("/admin/warranty"), "Admin sidebar retains admin warranty");
        assertFalse(sbContent.contains("/admin/command-center"), "Admin sidebar must NOT link to command center");
        assertFalse(sbContent.contains("/admin/system-config"), "Admin sidebar must NOT link to system config");
        assertFalse(sbContent.contains("/admin/suppliers"), "Admin sidebar must NOT link to suppliers");
        assertFalse(sbContent.contains("/admin/goods-receipts"), "Admin sidebar must NOT link to goods receipts");
        assertFalse(sbContent.contains("/admin/shifts"), "Admin sidebar must NOT link to cashier shifts");

        // Header V2 kiểm tra loại bỏ link
        Path headerV2 = VIEWS_DIR.resolve("layout").resolve("header_v2.jsp");
        assertTrue(Files.exists(headerV2), "header_v2.jsp must exist");
        String hdrContent = Files.readString(headerV2);

        assertFalse(hdrContent.contains("Bàn Làm Việc Kỹ Thuật Viên"), "Header must NOT link to Technician Workbench");
        assertFalse(hdrContent.contains("Ca làm việc thu ngân"), "Header must NOT link to Cashier Shifts");
        assertFalse(hdrContent.contains("Quản lý tồn kho / nhập kho"), "Header must NOT link to Warehouse");

        // Login V2 kiểm tra đăng nhập thủ công
        Path loginV2 = VIEWS_DIR.resolve("client").resolve("login_v2.jsp");
        assertTrue(Files.exists(loginV2), "login_v2.jsp must exist");
        String loginContent = Files.readString(loginV2);

        assertFalse(loginContent.contains("fillDemo("), "Login must require manual credentials without quick-fill demo chips");
        assertTrue(loginContent.contains("name=\"email\""), "Login form must have email input");
        assertTrue(loginContent.contains("name=\"password\""), "Login form must have password input");
    }
}
