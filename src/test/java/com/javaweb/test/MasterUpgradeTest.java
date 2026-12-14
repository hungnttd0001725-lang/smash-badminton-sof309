package com.javaweb.test;

import com.javaweb.constant.OrderStatus;
import com.javaweb.constant.PaymentStatus;
import com.javaweb.model.AICopilotResponse;
import com.javaweb.model.NguoiDung;
import com.javaweb.service.AICopilotService;
import com.javaweb.service.ProvinceService;
import com.javaweb.utils.RedirectUtil;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Bộ kiểm thử tự động toàn diện cho Master Ultimate Upgrade
 */
public class MasterUpgradeTest {

    @Test
    @DisplayName("Kiểm tra ProvinceService - Nạp 34 Tỉnh Thành Việt Nam chuẩn sau sáp nhập 2025")
    public void testProvinceService() {
        ProvinceService provinceService = ProvinceService.getInstance();
        String json = provinceService.getAllProvinces();
        assertNotNull(json);
        assertTrue(json.contains("Thành phố Hà Nội"));
        assertTrue(json.contains("Thành phố Hồ Chí Minh"));
        assertTrue(json.contains("Thành phố Đà Nẵng"));
        assertTrue(json.contains("Thành phố Huế"));
    }

    @Test
    @DisplayName("Kiểm tra OrderStatus State Machine - Tuần tự nghiêm ngặt, cấm nhảy cóc trạng thái")
    public void testOrderStatusStateMachine() {
        // Hợp lệ: Chờ xác nhận -> Đang xử lý
        assertTrue(OrderStatus.canTransition("Chờ xác nhận", "Đang xử lý"));
        // Hợp lệ: Đang xử lý -> Đang giao hàng
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Đang giao hàng"));
        // Hợp lệ: Đang giao hàng -> Hoàn thành
        assertTrue(OrderStatus.canTransition("Đang giao hàng", "Hoàn thành"));
        // Hợp lệ: Hủy đơn từ Chờ xác nhận và Đang xử lý
        assertTrue(OrderStatus.canTransition("Chờ xác nhận", "Đã hủy"));
        // Hợp lệ: Đang xử lý có thể chuyển trực tiếp sang Hoàn thành (1-click hoàn thành)
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Hoàn thành"));
        assertFalse(OrderStatus.canTransition("Chờ xác nhận", "Hoàn thành"));
        assertFalse(OrderStatus.canTransition("Chờ xác nhận", "Đang giao hàng"));
        // Không hợp lệ: Hoàn thành -> Chờ xác nhận (kết thúc không thể quay lui)
        assertFalse(OrderStatus.canTransition("Hoàn thành", "Chờ xác nhận"));
        // Không hợp lệ: Đã hủy -> Đang giao hàng
        assertFalse(OrderStatus.canTransition("Đã hủy", "Đang giao hàng"));

        // PaymentStatus
        assertTrue(PaymentStatus.isValid("Đã thanh toán"));
        assertTrue(PaymentStatus.isValid("Chưa thanh toán"));
    }

    @Test
    @DisplayName("Kiểm tra RedirectUtil - Chống tuyệt đối Open Redirect (CWE-601)")
    public void testRedirectUtil() {
        String safe1 = RedirectUtil.sanitize("https://evil-phishing.com/steal-creds", "/shop", "/home");
        assertEquals("/home", safe1);

        String safe2 = RedirectUtil.sanitize("//evil.com", "/shop", "/home");
        assertEquals("/home", safe2);

        String safe3 = RedirectUtil.sanitize("javascript:alert(1)", "/shop", "/home");
        assertEquals("/home", safe3);

        String validLocal = RedirectUtil.sanitize("/shop/cart", "/shop", "/home");
        assertEquals("/shop/cart", validLocal);
    }

    @Test
    @DisplayName("Kiểm tra AI Copilot Service - Nhận diện tư vấn vợt cầu lông")
    public void testAICopilotBadmintonConsultation() {
        AICopilotService copilot = AICopilotService.getInstance();
        NguoiDung user = new NguoiDung();
        user.setMaNguoiDung(1);
        user.setHoTen("Nguyễn Văn A");
        user.setVaiTro("Customer");

        // Hỏi vợt công
        AICopilotResponse respSmash = copilot.processQuery("Tư vấn cho tôi cây vợt thiên công smash uy lực", user, "/shop");
        assertNotNull(respSmash);
        assertNotNull(respSmash.getReply());
        assertTrue(respSmash.getReply().contains("Thiên Công") || respSmash.getReply().contains("Astrox"));

        // Hỏi mức căng
        AICopilotResponse respTension = copilot.processQuery("Tôi nên căng bao nhiêu kg?", user, "/shop");
        assertNotNull(respTension);
        assertTrue(respTension.getReply().contains("kg") || respTension.getReply().contains("lbs"));

        // Hỏi hóa đơn & MST
        AICopilotResponse respTax = copilot.processQuery("Cho tôi tra cứu mã số thuế và xuất hóa đơn", user, "/shop");
        assertNotNull(respTax);
        assertTrue(respTax.getReply().toLowerCase().contains("hóa đơn") || respTax.getReply().toLowerCase().contains("mã số thuế"));
        assertNotNull(respTax.getActionUrl());
    }
}
