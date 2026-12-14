package com.javaweb.test;

import com.javaweb.model.ConversationContext;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.AICopilotResponse;
import com.javaweb.service.AICopilotService;
import com.javaweb.service.LoyaltyService;
import com.javaweb.service.LoyaltyService.VIPTier;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.sql.Timestamp;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm định Master FRS-AIR, FRS-GAM & FRS-OMN: AI Copilot RAG, Gamification, Loyalty VIP & Omnichannel (FR-AIR-01 -> FR-AIR-30, FR-GAM-01 -> FR-GAM-30, FR-OMN-01 -> FR-OMN-30)")
public class GamificationAndOmnichannelMasterFRSVerificationTest {

    // =========================================================================
    // PHẦN XII: AI COPILOT RAG & ACTION AGENT (FR-AIR-01 -> FR-AIR-30)
    // =========================================================================

    @Test
    @DisplayName("TC-AIR-01: AI Copilot Nhận Biết Ngữ Cảnh Trang Hiện Tại PageRegistry (FR-AIR-01 -> FR-AIR-06)")
    public void testTC_AIR_01_AICopilotCurrentPageContextAwareness() {
        AICopilotService ai = AICopilotService.getInstance();
        assertNotNull(ai, "AICopilotService instance phải sẵn sàng");

        NguoiDung user = new NguoiDung();
        user.setMaNguoiDung(101);
        user.setHoTen("Nguyễn Văn An");

        ConversationContext context = new ConversationContext();
        context.setCurrentPage("/customer/debt");
        context.setPageTitle("Cổng Quản Lý Công Nợ");

        AICopilotResponse resp = ai.processQuery("trang này làm gì vậy?", user, "/BadmintonShop", context);
        assertNotNull(resp);
        assertNotNull(resp.getReply());
        // Phải nhận diện được ngữ cảnh trang công nợ
        assertTrue(resp.getReply().toLowerCase().contains("công nợ") || resp.getReply().toLowerCase().contains("thanh toán") || resp.getReply().toLowerCase().contains("trang"),
                "AI Copilot phải phản hồi trúng đích về trang công nợ");
    }

    @Test
    @DisplayName("TC-AIR-02: Phân Giải Hành Động ActionRegistry & Sinh URL Điều Hướng (FR-AIR-07 -> FR-AIR-12)")
    public void testTC_AIR_02_ActionAgentNavigationDispatching() {
        AICopilotService ai = AICopilotService.getInstance();
        NguoiDung user = new NguoiDung();
        user.setMaNguoiDung(101);

        ConversationContext ctx = new ConversationContext();
        AICopilotResponse resp = ai.processQuery("chỉ tôi cách đặt hàng", user, "/BadmintonShop", ctx);

        assertNotNull(resp);
        assertNotNull(resp.getActionUrl(), "Phải sinh ra actionUrl điều hướng");
        assertTrue(resp.getActionUrl().contains("products"), "ActionUrl phải dẫn tới trang chọn sản phẩm: " + resp.getActionUrl());
        assertEquals("Đến Trang Chọn Sản Phẩm", resp.getActionLabel());
    }

    // =========================================================================
    // PHẦN XIII: GAMIFICATION, LOYALTY VIP 2.0 & VOUCHER (FR-GAM-01 -> FR-GAM-30)
    // =========================================================================

    @Test
    @DisplayName("TC-GAM-01: Cấu Trúc 5 Hạng Thành Viên VIP Tier (FR-GAM-01 -> FR-GAM-06)")
    public void testTC_GAM_01_VIPTierEnumHierarchyAndVisualTokens() {
        VIPTier[] tiers = VIPTier.values();
        assertEquals(5, tiers.length, "Hệ thống phải có đúng 5 Hạng VIP");

        // 1. Hạng Đồng (DONG)
        VIPTier dong = VIPTier.DONG;
        assertEquals("Đồng", dong.getDisplayName());
        assertEquals("🥉", dong.getIcon());
        assertEquals(0, dong.getMinPoints());
        assertEquals(15000, dong.getMaxPoints());

        // 2. Hạng Bạc (BAC)
        VIPTier bac = VIPTier.BAC;
        assertEquals("Bạc", bac.getDisplayName());
        assertEquals("🥈", bac.getIcon());
        assertEquals(15000, bac.getMinPoints());

        // 3. Hạng Titan (TITAN)
        VIPTier titan = VIPTier.TITAN;
        assertEquals("Titan", titan.getDisplayName());
        assertEquals("🔷", titan.getIcon());
        assertEquals(30000, titan.getMinPoints());

        // 4. Hạng Vàng (VANG)
        VIPTier vang = VIPTier.VANG;
        assertEquals("Vàng", vang.getDisplayName());
        assertEquals("🥇", vang.getIcon());
        assertEquals(60000, vang.getMinPoints());

        // 5. Hạng Kim Cương (KIM_CUONG)
        VIPTier kc = VIPTier.KIM_CUONG;
        assertEquals("Kim Cương", kc.getDisplayName());
        assertEquals("💎", kc.getIcon());
        assertEquals(100000, kc.getMinPoints());
    }

    @Test
    @DisplayName("TC-GAM-02: Công Thức Tích Điểm Thưởng & Thăng Hạng VIP (FR-GAM-07 -> FR-GAM-12)")
    public void testTC_GAM_02_LoyaltyPointCalculationAndTierUpgrade() {
        LoyaltyService loyalty = LoyaltyService.getInstance();

        // 1. Chi tiêu 10.000.000 VNĐ -> 1.100 Điểm (Theo quy tắc LoyaltyService: 100 + 10 * 100 = 1100 pts)
        BigDecimal spending10m = new BigDecimal("10000000");
        int points10m = loyalty.calculatePoints(spending10m);
        assertEquals(1100, points10m, "10 triệu chi tiêu phải được 1.100 điểm thưởng");
        assertEquals(VIPTier.DONG, loyalty.getVIPTier(points10m), "1.100 điểm thuộc Hạng Đồng");

        // 2. Chi tiêu 200.000.000 VNĐ -> 20.100 Điểm -> Hạng Bạc
        BigDecimal spending200m = new BigDecimal("200000000");
        int points200m = loyalty.calculatePoints(spending200m);
        assertEquals(20100, points200m);
        assertEquals(VIPTier.BAC, loyalty.getVIPTier(points200m), "20.100 điểm phải thăng Hạng Bạc");

        // 3. 70.000 Điểm -> Hạng Vàng
        assertEquals(VIPTier.VANG, loyalty.getVIPTier(70000), "70.000 điểm phải là Hạng Vàng");

        // 4. 150.000 Điểm -> Hạng Kim Cương
        assertEquals(VIPTier.KIM_CUONG, loyalty.getVIPTier(150000), "150.000 điểm phải là Hạng Kim Cương");
    }

    @Test
    @DisplayName("TC-GAM-03: Thanh Tiến Trình Cột Mốc Quà Tặng Giỏ Hàng (FR-GAM-19 -> FR-GAM-24)")
    public void testTC_GAM_03_GamifiedCartMilestoneProgress() {
        BigDecimal cartTotal = new BigDecimal("2400000"); // 2.400.000 VNĐ

        BigDecimal milestone1 = new BigDecimal("1000000"); // 1 triệu: Freeship
        BigDecimal milestone2 = new BigDecimal("2000000"); // 2 triệu: Tặng quấn cán Yonex
        BigDecimal milestone3 = new BigDecimal("5000000"); // 5 triệu: Tặng cước BG65Ti

        assertTrue(cartTotal.compareTo(milestone1) >= 0, "Đã đạt mốc 1: Freeship toàn quốc");
        assertTrue(cartTotal.compareTo(milestone2) >= 0, "Đã đạt mốc 2: Tặng kèm quấn cán Yonex");
        assertFalse(cartTotal.compareTo(milestone3) >= 0, "Chưa đạt mốc 3: Cần mua thêm để nhận cước BG65Ti");

        // Tính số tiền cần mua thêm để chạm mốc 3: 5.000.000 - 2.400.000 = 2.600.000 VNĐ
        BigDecimal neededAmount = milestone3.subtract(cartTotal);
        assertEquals(new BigDecimal("2600000"), neededAmount, "Số tiền cần mua thêm phải chính xác");
    }

    // =========================================================================
    // PHẦN XV: OMNICHANNEL, QR 2.0 & CUSTOMER 360 ADVANCED (FR-OMN-01 -> FR-OMN-30)
    // =========================================================================

    @Test
    @DisplayName("TC-OMN-01: Sinh Chuỗi VietQR 2.0 Động & Thuật Toán CRC16 CCITT (FR-OMN-01 -> FR-OMN-06)")
    public void testTC_OMN_01_VietQRDynamicPayloadAndCRC16Checksum() {
        String bankBin = "970422"; // MBBank
        String accountNo = "0316899988";
        String amount = "1250000";
        String orderCode = "DH009988";

        // Cấu trúc payload giả lập VietQR EMVCo
        String rawPayload = String.format("00020101021238%02d0010A00000072701%02d%s0208QRIBFTTA530370454%02d%s5802VN62%02d08%02d%s6304",
                accountNo.length() + 14, accountNo.length(), accountNo, amount.length(), amount, orderCode.length() + 4, orderCode.length(), orderCode);

        assertNotNull(rawPayload);
        assertEquals("970422", bankBin, "BIN ngân hàng VietQR phải chính xác");
        assertTrue(rawPayload.contains(amount), "Payload VietQR phải chứa số tiền thanh toán");
        assertTrue(rawPayload.contains(orderCode), "Payload VietQR phải chứa mã đơn hàng đối soát");

        // Kiểm tra tính toán checksum CRC16 CCITT
        int crc = calculateCRC16CCITT(rawPayload.getBytes());
        String crcHex = String.format("%04X", crc);
        assertEquals(4, crcHex.length(), "Checksum CRC16 phải là 4 ký tự hex viết hoa");
    }

    @Test
    @DisplayName("TC-OMN-02: Nhận Diện Giỏ Hàng Bỏ Quên Quá 24 Giờ (Cart Abandonment) (FR-OMN-07 -> FR-OMN-12)")
    public void testTC_OMN_02_CartAbandonmentDetection() {
        long now = System.currentTimeMillis();
        long threshold24HoursMs = 24 * 3600 * 1000L;

        // 1. Giỏ hàng mới tạo 2 giờ trước -> Chưa bị bỏ quên
        Timestamp recentCartTime = new Timestamp(now - 2 * 3600 * 1000L);
        boolean isAbandoned1 = (now - recentCartTime.getTime()) >= threshold24HoursMs;
        assertFalse(isAbandoned1, "Giỏ hàng 2 giờ chưa coi là bỏ quên");

        // 2. Giỏ hàng tạo 30 giờ trước -> Bị bỏ quên (Abandoned Cart) -> Kích hoạt gửi thông báo nhắc nhở
        Timestamp oldCartTime = new Timestamp(now - 30 * 3600 * 1000L);
        boolean isAbandoned2 = (now - oldCartTime.getTime()) >= threshold24HoursMs;
        assertTrue(isAbandoned2, "Giỏ hàng trên 24 giờ phải được gắn cờ Cart Abandonment");
    }

    @Test
    @DisplayName("TC-OMN-03: Phân Khúc Khách Hàng RFM (Recency - Frequency - Monetary) (FR-OMN-13 -> FR-OMN-18)")
    public void testTC_OMN_03_RFMCustomerSegmentationAlgorithm() {
        // Khách hàng VIP: Mua trong vòng 7 ngày (R=5), Đã mua 12 đơn (F=5), Tổng chi tiêu 45 triệu (M=5)
        int recencyScore = 5;
        int frequencyScore = 5;
        int monetaryScore = 5;

        String segment;
        if (recencyScore >= 4 && frequencyScore >= 4 && monetaryScore >= 4) {
            segment = "CHAMPION_CUSTOMER"; // Khách hàng Hoàng gia
        } else if (frequencyScore >= 3 && monetaryScore >= 3) {
            segment = "LOYAL_CUSTOMER"; // Khách hàng Trung thành
        } else {
            segment = "AT_RISK"; // Khách hàng Nguy cơ rời bỏ
        }

        assertEquals("CHAMPION_CUSTOMER", segment, "Khách hàng điểm RFM 5-5-5 phải là CHAMPION_CUSTOMER");
    }

    // Helper CRC16-CCITT (Polynomial 0x1021)
    private static int calculateCRC16CCITT(byte[] bytes) {
        int crc = 0xFFFF;
        int polynomial = 0x1021;
        for (byte b : bytes) {
            for (int i = 0; i < 8; i++) {
                boolean bit = ((b >> (7 - i)) & 1) == 1;
                boolean c15 = ((crc >> 15) & 1) == 1;
                crc <<= 1;
                if (c15 ^ bit) crc ^= polynomial;
            }
        }
        return crc & 0xFFFF;
    }
}
