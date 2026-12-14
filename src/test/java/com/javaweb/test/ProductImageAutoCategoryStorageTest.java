package com.javaweb.test;

import com.javaweb.dao.CategoryDAO;
import com.javaweb.model.DanhMuc;
import com.javaweb.model.SanPham;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Xác minh tính năng xóa ảnh ảo và tự động phân loại lưu ảnh vào thư mục danh mục")
public class ProductImageAutoCategoryStorageTest {

    @Test
    @DisplayName("TC-IMG-01: Xác nhận tất cả hình ảnh sản phẩm ảo trong assets/img đã bị xóa")
    void testFakeProductImagesRemoved() {
        String[] fakeImages = {
            "src/main/webapp/assets/img/default_racket.jpg",
            "src/main/webapp/assets/img/racket1.jpg",
            "src/main/webapp/assets/img/racket1.png",
            "src/main/webapp/assets/img/racket2.jpg"
        };

        for (String imgPath : fakeImages) {
            File f = new File(imgPath);
            assertFalse(f.exists(), "Hình ảnh ảo không được tồn tại trên đĩa: " + imgPath);
        }

        // Đảm bảo placeholder SVG hợp lệ tồn tại
        File placeholder = new File("src/main/webapp/assets/img/no-product-image.svg");
        assertTrue(placeholder.exists(), "File vector SVG placeholder no-product-image.svg phải tồn tại");
    }

    @Test
    @DisplayName("TC-IMG-02: Xác nhận thư mục con tương ứng với danh mục tồn tại trong assets/img")
    void testCategorySubdirectoriesExist() {
        File baseImg = new File("src/main/webapp/assets/img");
        assertTrue(baseImg.exists() && baseImg.isDirectory(), "Thư mục assets/img phải tồn tại");

        CategoryDAO categoryDAO = new CategoryDAO();
        List<DanhMuc> categories = categoryDAO.getAllCategories();
        assertNotNull(categories, "Danh sách danh mục không được rỗng");
        assertFalse(categories.isEmpty(), "Hệ thống phải có ít nhất 1 danh mục");

        for (DanhMuc cat : categories) {
            String sanitized = cat.getTenDanhMuc().replaceAll("[\\\\/:*?\"<>|]", "").trim();
            File subDir = new File(baseImg, sanitized);
            assertTrue(subDir.exists() && subDir.isDirectory(), 
                "Thư mục con theo danh mục phải tồn tại trong assets/img: " + sanitized);
        }
    }

    @Test
    @DisplayName("TC-IMG-03: Xác nhận model SanPham hỗ trợ tenDanhMuc và ánh xạ đúng")
    void testSanPhamCategoryMapping() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(100);
        sp.setMaDanhMuc(1);
        sp.setTenDanhMuc("Vợt Cầu Lông Yonex");
        sp.setTenSanPham("Yonex Nanoflare 1000Z");

        assertEquals("Vợt Cầu Lông Yonex", sp.getTenDanhMuc());
        assertEquals("Yonex Nanoflare 1000Z", sp.getTenSanPham());
    }
}
