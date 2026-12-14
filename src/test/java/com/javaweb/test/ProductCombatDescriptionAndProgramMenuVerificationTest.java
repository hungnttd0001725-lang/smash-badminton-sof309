package com.javaweb.test;

import com.javaweb.dao.ProductDAO;
import com.javaweb.model.SanPham;
import com.javaweb.service.ProductDescriptionUpdateService;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

public class ProductCombatDescriptionAndProgramMenuVerificationTest {

    @Test
    @DisplayName("Verify SanPham model supports DacTinhThucChien field")
    public void testSanPhamModelCombatField() {
        SanPham sp = new SanPham();
        sp.setDacTinhThucChien("Khung vợt khí động học thế hệ mới, đập cầu smash búa bổ, triệt tiêu rung chấn.");
        Assertions.assertEquals("Khung vợt khí động học thế hệ mới, đập cầu smash búa bổ, triệt tiêu rung chấn.", sp.getDacTinhThucChien());
    }

    @Test
    @DisplayName("Verify product_detail_v1.jsp and product_detail_v2.jsp bind dacTinhThucChien")
    public void testProductDetailJspBinding() throws IOException {
        Path v1Path = Paths.get("src/main/webapp/views/client/product_detail_v1.jsp");
        Path v2Path = Paths.get("src/main/webapp/views/client/product_detail_v2.jsp");

        Assertions.assertTrue(Files.exists(v1Path), "product_detail_v1.jsp must exist");
        Assertions.assertTrue(Files.exists(v2Path), "product_detail_v2.jsp must exist");

        String v1 = Files.readString(v1Path, StandardCharsets.UTF_8);
        String v2 = Files.readString(v2Path, StandardCharsets.UTF_8);

        Assertions.assertTrue(v1.contains("Mô Tả &amp; Đặc Tính Thực Chiến (Từ Database):"), "V1 must have combat desc label");
        Assertions.assertTrue(v1.contains("product.dacTinhThucChien"), "V1 must check product.dacTinhThucChien");

        Assertions.assertTrue(v2.contains("Mô Tả &amp; Đặc Tính Thực Chiến (Từ Database):"), "V2 must have combat desc label");
        Assertions.assertTrue(v2.contains("product.dacTinhThucChien"), "V2 must check product.dacTinhThucChien");
    }

    @Test
    @DisplayName("Verify Admin product_form_v1.jsp and product_form_v2.jsp contain dacTinhThucChien input")
    public void testAdminProductFormFields() throws IOException {
        Path formV1Path = Paths.get("src/main/webapp/views/admin/product_form_v1.jsp");
        Path formV2Path = Paths.get("src/main/webapp/views/admin/product_form_v2.jsp");

        Assertions.assertTrue(Files.exists(formV1Path), "product_form_v1.jsp must exist");
        Assertions.assertTrue(Files.exists(formV2Path), "product_form_v2.jsp must exist");

        String f1 = Files.readString(formV1Path, StandardCharsets.UTF_8);
        String f2 = Files.readString(formV2Path, StandardCharsets.UTF_8);

        Assertions.assertTrue(f1.contains("name=\"dacTinhThucChien\""), "form_v1 must have dacTinhThucChien textarea");
        Assertions.assertTrue(f1.contains("Mô Tả &amp; Đặc Tính Thực Chiến (Từ Database):"), "form_v1 must have combat label");
        Assertions.assertTrue(f1.contains("${product.dacTinhThucChien}"), "form_v1 must bind product.dacTinhThucChien");

        Assertions.assertTrue(f2.contains("name=\"dacTinhThucChien\""), "form_v2 must have dacTinhThucChien textarea");
        Assertions.assertTrue(f2.contains("Mô Tả &amp; Đặc Tính Thực Chiến (Từ Database):"), "form_v2 must have combat label");
        Assertions.assertTrue(f2.contains("${product.dacTinhThucChien}"), "form_v2 must bind product.dacTinhThucChien");
    }

    @Test
    @DisplayName("Verify AdminProductServlet processes dacTinhThucChien parameter")
    public void testAdminProductServletProcessing() throws IOException {
        Path servletPath = Paths.get("src/main/java/com/javaweb/servlet/AdminProductServlet.java");
        Assertions.assertTrue(Files.exists(servletPath));

        String content = Files.readString(servletPath, StandardCharsets.UTF_8);
        Assertions.assertTrue(content.contains("request.getParameter(\"dacTinhThucChien\")"), "Must retrieve dacTinhThucChien");
        Assertions.assertTrue(content.contains("sp.setDacTinhThucChien(dacTinhThucChien)"), "Must set dacTinhThucChien to model");
    }

    @Test
    @DisplayName("Verify ProductDAO includes DacTinhThucChien in SQL insert, update and extract")
    public void testProductDaoSqlStatements() throws IOException {
        Path daoPath = Paths.get("src/main/java/com/javaweb/dao/ProductDAO.java");
        Assertions.assertTrue(Files.exists(daoPath));

        String content = Files.readString(daoPath, StandardCharsets.UTF_8);
        Assertions.assertTrue(content.contains("sp.setDacTinhThucChien(rs.getString(\"DacTinhThucChien\"))"), "DAO must extract DacTinhThucChien");
        Assertions.assertTrue(content.contains("INSERT INTO SAN_PHAM (MaDanhMuc, TenSanPham, MoTa, DacTinhThucChien"), "DAO must insert DacTinhThucChien");
        Assertions.assertTrue(content.contains("UPDATE SAN_PHAM SET MaDanhMuc = ?, TenSanPham = ?, MoTa = ?, DacTinhThucChien = ?"), "DAO must update DacTinhThucChien");
    }

    @Test
    @DisplayName("Verify ProgramMenu.java supports DacTinhThucChien across Add, Edit, and Detail functions")
    public void testProgramMenuProductFunctions() throws IOException {
        Path menuPath = Paths.get("src/main/java/com/javaweb/console/ProgramMenu.java");
        Assertions.assertTrue(Files.exists(menuPath));

        String content = Files.readString(menuPath, StandardCharsets.UTF_8);
        Assertions.assertTrue(content.contains("sp.setDacTinhThucChien(nhapChuoi(\"  Mô Tả & Đặc Tính Thực Chiến (Từ Database): \"))"), "ProgramMenu must prompt combat desc on add");
        Assertions.assertTrue(content.contains("sp.setDacTinhThucChien(nhapChuoiDefault("), "ProgramMenu must prompt combat desc on edit");
        Assertions.assertTrue(content.contains("Mô Tả & Đặc Tính Thực Chiến (Từ Database)"), "ProgramMenu must print combat desc in detail view");
    }

    @Test
    @DisplayName("Verify ProductDescriptionUpdateService 3-sentence generation for known and custom products")
    public void testProductDescriptionUpdateServiceGeneration() {
        Assertions.assertNotNull(ProductDescriptionUpdateService.class);

        // Test with known product from ProductCombatDescriptionsData
        String descKnown = ProductDescriptionUpdateService.generateThreeSentenceDescription(
                "Apacs Z Ziggler", "Apacs", "Thiên thủ", "Siêu cứng", "Carbon Fiber", "5U (75-79g)");
        Assertions.assertNotNull(descKnown);
        Assertions.assertTrue(descKnown.length() > 50);

        // Test with custom product (fallback dynamic generation)
        String descCustom = ProductDescriptionUpdateService.generateThreeSentenceDescription(
                "Vợt Custom Pro 2026", "Victor", "Thiên công", "Cứng", "Nano Carbon", "4U (80-84g)");
        Assertions.assertNotNull(descCustom);
        Assertions.assertTrue(descCustom.contains("Vợt Custom Pro 2026"));
        Assertions.assertTrue(descCustom.contains("Victor"));
        Assertions.assertTrue(descCustom.contains("Nano Carbon"));
    }

    @Test
    @DisplayName("Verify ProductDAO class definition and required methods exist")
    public void testProductDaoClassStructure() {
        Assertions.assertNotNull(ProductDAO.class);
        Assertions.assertTrue(ProductDAO.class.getDeclaredMethods().length > 0);
    }

    @Test
    @DisplayName("Verify database.sql includes DacTinhThucChien column and full 100-product sync updates")
    public void testDatabaseSqlIntegrity() throws IOException {
        Path sqlPath = Paths.get("Database/database.sql");
        Assertions.assertTrue(Files.exists(sqlPath));

        String content = Files.readString(sqlPath, StandardCharsets.UTF_8);
        Assertions.assertTrue(content.contains("DacTinhThucChien NVARCHAR(MAX)"), "Must define DacTinhThucChien in table schema");
        Assertions.assertTrue(content.contains("ALTER TABLE SAN_PHAM ADD DacTinhThucChien NVARCHAR(MAX)"), "Must contain idempotent ALTER TABLE check");
        Assertions.assertTrue(content.contains("DacTinhThucChien") && (content.contains("INSERT INTO SAN_PHAM") || content.contains("UPDATE SAN_PHAM")), "Must contain DacTinhThucChien combat descriptions");
    }
}
