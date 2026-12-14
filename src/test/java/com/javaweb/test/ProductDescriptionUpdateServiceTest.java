package com.javaweb.test;

import com.javaweb.service.ProductCombatDescriptionsData;
import com.javaweb.service.ProductDescriptionUpdateService;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Unit Test verification suite for ProductDescriptionUpdateService & ProductCombatDescriptionsData
 */
public class ProductDescriptionUpdateServiceTest {

    @Test
    @DisplayName("1. Verify curated description lookup for popular rackets")
    public void testCuratedCombatDescriptionLookup() {
        String apacsZiggler = ProductCombatDescriptionsData.getDescription("Apacs Z Ziggler");
        Assertions.assertNotNull(apacsZiggler, "Apacs Z Ziggler should have a curated description");
        Assertions.assertTrue(apacsZiggler.contains("Compact Quad Voltaic"), "Should contain technology keyword");
        Assertions.assertTrue(apacsZiggler.length() > 80, "Description should be detailed and substantial");

        String victor90k = ProductCombatDescriptionsData.getDescription("Victor Auraspeed 90K II");
        Assertions.assertNotNull(victor90k, "Victor Auraspeed 90K II should have a curated description");
        Assertions.assertTrue(victor90k.contains("Dynamic-Sword"), "Should contain Dynamic-Sword");
    }

    @Test
    @DisplayName("2. Verify 3-sentence generation with fallback for custom rackets")
    public void testGenerateThreeSentenceDescriptionFallback() {
        String generated = ProductDescriptionUpdateService.generateThreeSentenceDescription(
                "Vợt Cầu Lông Pro Test 900",
                "Lining",
                "Tấn công",
                "Cứng",
                "High Modulus Graphite",
                "3U (85-89g)"
        );

        Assertions.assertNotNull(generated, "Generated description must not be null");
        Assertions.assertTrue(generated.contains("Lining"), "Should mention brand Lining");
        Assertions.assertTrue(generated.contains("3U (85-89g)"), "Should mention weight spec");
        Assertions.assertTrue(generated.contains("smash"), "Should mention combat smash keyword");
        Assertions.assertTrue(generated.contains("30 lbs"), "Should mention tension capability");
    }

    @Test
    @DisplayName("3. Verify default fallbacks when arguments are null or empty")
    public void testGenerateThreeSentenceDescriptionWithNulls() {
        String generated = ProductDescriptionUpdateService.generateThreeSentenceDescription(
                null, null, null, null, null, null
        );

        Assertions.assertNotNull(generated, "Generated description with nulls must not be null");
        Assertions.assertTrue(generated.contains("chính hãng"), "Should fallback to default brand text");
        Assertions.assertTrue(generated.contains("4U (80-84g)"), "Should fallback to default weight");
    }
}
