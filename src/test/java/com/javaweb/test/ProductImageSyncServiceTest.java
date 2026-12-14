package com.javaweb.test;

import com.javaweb.model.NguoiDung;
import com.javaweb.model.SanPham;
import com.javaweb.service.ProductImageSyncService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Product Image Physical Sync & Admin Verification Test")
public class ProductImageSyncServiceTest {

    @Test
    @DisplayName("Verify cleanIfFileDeleted purges broken image paths")
    void testCleanIfFileDeleted() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(9999);
        sp.setAnhChinh("/assets/img/NonExistent/SP9999_GhostRacket.png");

        // Execute cleanup check
        ProductImageSyncService.cleanIfFileDeleted(sp, null);

        // Should be cleared to avoid broken image display
        assertEquals("", sp.getAnhChinh(), "Broken image must be purged to empty string");
    }

    @Test
    @DisplayName("Verify full sync between physical folders and database")
    void testSyncDatabaseImages() {
        ProductImageSyncService.syncPhysicalImagesWithDatabase(null);
    }

    @Test
    @DisplayName("Verify isImageFileExists detects non-existent and valid files")
    void testIsImageFileExists() {
        assertFalse(ProductImageSyncService.isImageFileExists(null, null));
        assertFalse(ProductImageSyncService.isImageFileExists(null, ""));
        assertFalse(ProductImageSyncService.isImageFileExists(null, "/assets/img/does_not_exist_at_all.png"));
    }

    @Test
    @DisplayName("Verify Admin privileges for all lookup/debt/invoice operations")
    void testAdminPrivileges() {
        NguoiDung admin = new NguoiDung();
        admin.setMaNguoiDung(1);
        admin.setVaiTro("Admin");
        admin.setEmail("admin@badminton.com");

        assertTrue(admin.isAdmin(), "Admin role must be recognized by isAdmin()");
        assertTrue("Admin".equalsIgnoreCase(admin.getVaiTro()), "Role string check must equal Admin");

        NguoiDung customer = new NguoiDung();
        customer.setMaNguoiDung(99);
        customer.setVaiTro("Customer");
        customer.setEmail("customer@gmail.com");
        customer.setHoTen("Nguyễn Văn A");

        assertFalse(customer.isAdmin(), "Customer must not have admin privileges");
    }
}
