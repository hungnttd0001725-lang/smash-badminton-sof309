package com.javaweb.test;

import com.javaweb.service.LoyaltyService;
import com.javaweb.service.LoyaltyService.VIPTier;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Kiểm thử đơn vị toàn diện cho hệ thống Loyalty Points & VIP Tier
 */
public class LoyaltyServiceTest {

    private LoyaltyService loyaltyService;

    @BeforeEach
    public void setUp() {
        loyaltyService = LoyaltyService.getInstance();
    }

    @Test
    @DisplayName("Kiểm tra công thức tính điểm chi tiêu dưới  đồng")
    public void testSpendingBelowOneMillion() {
        assertEquals(0, loyaltyService.calculatePoints(null));
        assertEquals(0, loyaltyService.calculatePoints(BigDecimal.ZERO));
        assertEquals(0, loyaltyService.calculatePoints(new BigDecimal("500000")));
        assertEquals(0, loyaltyService.calculatePoints(new BigDecimal("999999")));
    }

    @Test
    @DisplayName("Kiểm tra công thức tính điểm từ  đồng trở lên")
    public void testSpendingAboveOneMillion() {
        //  đồng -> 100 + 1 * 100 = 200 điểm
        assertEquals(200, loyaltyService.calculatePoints(new BigDecimal("1000000")));
        
        //  đồng -> floor(1.999M) = 1M -> 200 điểm
        assertEquals(200, loyaltyService.calculatePoints(new BigDecimal("1999000")));

        //  đồng -> floor(2.5M) = 2M -> 100 + 200 = 300 điểm
        assertEquals(300, loyaltyService.calculatePoints(new BigDecimal("2500000")));

        //  đồng -> floor(9M) = 9M -> 100 + 900 = 1000 điểm
        assertEquals(1000, loyaltyService.calculatePoints(new BigDecimal("9000000")));

        //  đồng -> floor(10M) = 10M -> 100 + 1000 = 1100 điểm
        assertEquals(1100, loyaltyService.calculatePoints(new BigDecimal("10000000")));
    }

    @Test
    @DisplayName("Kiểm tra phân loại Hạng VIP theo các mốc điểm quy định")
    public void testVIPTierThresholds() {
        // Hạng Đồng: < 15.000 điểm
        assertEquals(VIPTier.DONG, loyaltyService.getVIPTier(0));
        assertEquals(VIPTier.DONG, loyaltyService.getVIPTier(200));
        assertEquals(VIPTier.DONG, loyaltyService.getVIPTier(14999));

        // Mốc 149M chi tiêu -> 100 + 149 * 100 = 15.000 điểm -> Đạt Hạng Bạc
        int points149M = loyaltyService.calculatePoints(new BigDecimal("149000000"));
        assertEquals(15000, points149M);
        assertEquals(VIPTier.BAC, loyaltyService.getVIPTier(points149M));

        // Hạng Bạc: 15.000 -> < 30.000 điểm
        assertEquals(VIPTier.BAC, loyaltyService.getVIPTier(20000));
        assertEquals(VIPTier.BAC, loyaltyService.getVIPTier(29999));

        // Mốc 299M chi tiêu -> 100 + 299 * 100 = 30.000 điểm -> Đạt Hạng Titan
        int points299M = loyaltyService.calculatePoints(new BigDecimal("299000000"));
        assertEquals(30000, points299M);
        assertEquals(VIPTier.TITAN, loyaltyService.getVIPTier(points299M));

        // Hạng Titan: 30.000 -> < 60.000 điểm
        assertEquals(VIPTier.TITAN, loyaltyService.getVIPTier(45000));
        assertEquals(VIPTier.TITAN, loyaltyService.getVIPTier(59999));

        // Mốc 599M chi tiêu -> 100 + 599 * 100 = 60.000 điểm -> Đạt Hạng Vàng
        int points599M = loyaltyService.calculatePoints(new BigDecimal("599000000"));
        assertEquals(60000, points599M);
        assertEquals(VIPTier.VANG, loyaltyService.getVIPTier(points599M));

        // Hạng Vàng: 60.000 -> < 100.000 điểm
        assertEquals(VIPTier.VANG, loyaltyService.getVIPTier(80000));
        assertEquals(VIPTier.VANG, loyaltyService.getVIPTier(99999));

        // Mốc 999M chi tiêu -> 100 + 999 * 100 = 100.000 điểm -> Đạt Hạng Kim Cương
        int points999M = loyaltyService.calculatePoints(new BigDecimal("999000000"));
        assertEquals(100000, points999M);
        assertEquals(VIPTier.KIM_CUONG, loyaltyService.getVIPTier(points999M));

        // Hạng Kim Cương: >= 100.000 điểm
        assertEquals(VIPTier.KIM_CUONG, loyaltyService.getVIPTier(150000));
    }

    @Test
    @DisplayName("Kiểm tra hiển thị nhãn Badge HTML của Hạng VIP")
    public void testVIPTierBadgeFormatting() {
        for (VIPTier tier : VIPTier.values()) {
            String badge = tier.getFormattedBadge();
            assertNotNull(badge);
            assertTrue(badge.contains(tier.getDisplayName()));
            assertTrue(badge.contains(tier.getIcon()));
        }
    }
}
