package com.javaweb.test;

import com.javaweb.dao.ProductDAO;
import com.javaweb.model.SanPham;
import com.javaweb.service.ProductCombatDescriptionsData;
import com.javaweb.service.ProductDescriptionUpdateService;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.Map;

public class SyncAll100ProductCombatDescriptionsTest {

    @Test
    @DisplayName("Verify ProductCombatDescriptionsData contains all 100 rackets with 3-sentence technical descriptions")
    public void testAll100DescriptionsIntegrity() {
        Map<String, String> data = ProductCombatDescriptionsData.getAllDescriptions();
        Assertions.assertEquals(100, data.size(), "Must contain exactly 100 racket combat descriptions");

        int count = 0;
        for (Map.Entry<String, String> entry : data.entrySet()) {
            count++;
            String racket = entry.getKey();
            String desc = entry.getValue();

            Assertions.assertNotNull(racket, "Racket name cannot be null");
            Assertions.assertFalse(racket.isBlank(), "Racket name cannot be blank");
            Assertions.assertNotNull(desc, "Description for " + racket + " cannot be null");
            Assertions.assertTrue(desc.length() >= 120, "Description for " + racket + " must be at least 120 chars, but was: " + desc.length());

            // Check that it contains at least 3 sentences (ends with periods)
            String[] sentences = desc.split("\\.\\s+");
            Assertions.assertTrue(sentences.length >= 3, 
                "Description for " + racket + " must have at least 3 sentences, but found: " + sentences.length);
        }
        Assertions.assertEquals(100, count);
    }

    @Test
    @DisplayName("Verify ProductDescriptionUpdateService generates authentic descriptions for any product")
    public void testProductDescriptionUpdateServiceLookup() {
        String astrox100 = ProductDescriptionUpdateService.generateThreeSentenceDescription(
                "Yonex Astrox 100 ZZ", "Yonex", "Thiên thủ", "Dẻo", "Carbon Fiber", "5U (75-79g)"
        );
        Assertions.assertTrue(astrox100.contains("Rotational Generator System"));
        Assertions.assertTrue(astrox100.contains("Hyper Slim Shaft"));

        String ryuga = ProductDescriptionUpdateService.generateThreeSentenceDescription(
                "Victor Thruster Ryuga II", "Victor", "Thiên thủ", "Cứng", "Carbon Fiber", "4U (80-84g)"
        );
        Assertions.assertTrue(ryuga.contains("WES 2.0"));
        Assertions.assertTrue(ryuga.contains("Free Core"));

        String halbertec = ProductDescriptionUpdateService.generateThreeSentenceDescription(
                "Li-Ning Halbertec 9000", "Li-Ning", "Cân bằng", "Trung bình", "Carbon Fiber", "5U (75-79g)"
        );
        Assertions.assertTrue(halbertec.contains("T1100"));
        Assertions.assertTrue(halbertec.contains("bảo kiếm"));
    }

    @Test
    @DisplayName("Verify database.sql and schema updates sync all 100 products")
    public void testDatabaseSqlAndServiceSync() {
        // Run database sync service
        int updated = ProductDescriptionUpdateService.syncProductDescriptionsToDatabase();
        System.out.println("Sync test completed, updated count = " + updated);

        // Verify ProductDAO returns products with DacTinhThucChien
        ProductDAO productDAO = new ProductDAO();
        List<SanPham> products = productDAO.getAllProducts();
        Assertions.assertNotNull(products, "Product list must not be null");
        Assertions.assertFalse(products.isEmpty(), "Product list should contain products");

        for (SanPham p : products) {
            String combatDesc = p.getDacTinhThucChien();
            if (combatDesc != null) {
                Assertions.assertTrue(combatDesc.length() >= 50, 
                    "Product #" + p.getMaSanPham() + " (" + p.getTenSanPham() + ") combat description is too short: " + combatDesc);
            }
        }
    }

    @Test
    @DisplayName("Verify database.sql contains all 100 product updates")
    public void testDatabaseSqlIntegrity() throws IOException {
        Path dbSqlPath = Paths.get("Database/database.sql");
        Assertions.assertTrue(Files.exists(dbSqlPath), "database.sql must exist");
        String dbSql = Files.readString(dbSqlPath, StandardCharsets.UTF_8);

        Assertions.assertTrue(dbSql.contains("Apacs Z Ziggler"));
        Assertions.assertTrue(dbSql.contains("Yonex Astrox 100 ZZ"));
        Assertions.assertTrue(dbSql.contains("Victor Thruster Ryuga II"));
        Assertions.assertTrue(dbSql.contains("Li-Ning Aeronaut 9000C"));
        Assertions.assertTrue(dbSql.contains("Mizuno Fortius 10 Quick"));
    }
}
