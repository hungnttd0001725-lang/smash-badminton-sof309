package com.javaweb.test;

import com.javaweb.ai.registry.ActionRegistry;
import com.javaweb.ai.registry.PageInfo;
import com.javaweb.ai.registry.PageRegistry;
import com.javaweb.model.AICopilotResponse;
import com.javaweb.model.ConversationContext;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.SanPham;
import com.javaweb.service.AICopilotService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test Suite kiểm thử toàn diện Website-Aware AI Copilot & Website Action Agent
 */
public class AICopilotActionAgentTest {

    @Test
    @DisplayName("Kiểm tra PageRegistry - Lập chỉ mục đầy đủ các trang cốt lõi")
    public void testPageRegistryCompleteness() {
        PageRegistry registry = PageRegistry.getInstance();
        assertNotNull(registry);

        assertTrue(registry.pageExists("/home"));
        assertTrue(registry.pageExists("/products"));
        assertTrue(registry.pageExists("/product/detail"));
        assertTrue(registry.pageExists("/cart"));
        assertTrue(registry.pageExists("/checkout"));
        assertTrue(registry.pageExists("/order-history"));
        assertTrue(registry.pageExists("/order/detail"));
        assertTrue(registry.pageExists("/order/invoice"));
        assertTrue(registry.pageExists("/invoice/lookup"));
        assertTrue(registry.pageExists("/wishlist"));
        assertTrue(registry.pageExists("/compare"));
        assertTrue(registry.pageExists("/info?page=contact"));
        assertTrue(registry.pageExists("/admin/dashboard"));

        PageInfo checkoutPage = registry.getPage("/checkout");
        assertNotNull(checkoutPage);
        assertEquals("Thanh Toán Đơn Hàng", checkoutPage.getName());
        assertTrue(checkoutPage.getFeatures().contains("Chọn Tỉnh/Thành phố"));
    }

    @Test
    @DisplayName("Kiểm tra ActionRegistry - Danh sách trắng và phòng vệ an ninh")
    public void testActionRegistrySecurity() {
        ActionRegistry registry = ActionRegistry.getInstance();

        // Whitelisted actions
        assertTrue(registry.isWhitelisted(ActionRegistry.ACTION_NAVIGATE));
        assertTrue(registry.isWhitelisted(ActionRegistry.ACTION_SEARCH_PRODUCTS));
        assertTrue(registry.isWhitelisted(ActionRegistry.ACTION_OPEN_PRODUCT));
        assertTrue(registry.isWhitelisted(ActionRegistry.ACTION_GUIDE_WORKFLOW));

        // Non-whitelisted
        assertFalse(registry.isWhitelisted("DROP_TABLE"));
        assertFalse(registry.isWhitelisted("EXEC_SCRIPT"));

        NguoiDung normalUser = new NguoiDung();
        normalUser.setVaiTro("Customer");

        // Chặn URL độc hại
        assertFalse(registry.canExecute(ActionRegistry.ACTION_NAVIGATE, normalUser, "javascript:alert(1)"));
        assertFalse(registry.canExecute(ActionRegistry.ACTION_NAVIGATE, normalUser, "//evil.com"));

        // Chặn người dùng thường vào trang admin qua AI
        assertFalse(registry.canExecute(ActionRegistry.ACTION_NAVIGATE, normalUser, "/shop/admin/dashboard"));

        // Admin được phép
        NguoiDung admin = new NguoiDung();
        admin.setVaiTro("Admin");
        assertTrue(registry.canExecute(ActionRegistry.ACTION_NAVIGATE, admin, "/shop/admin/dashboard"));
    }

    @Test
    @DisplayName("Kiểm tra AI hiểu ngữ cảnh trang hiện tại ('Trang này làm gì?')")
    public void testExplainCurrentPageContext() {
        AICopilotService copilot = AICopilotService.getInstance();
        ConversationContext ctx = new ConversationContext();
        ctx.setCurrentPage("/checkout");
        ctx.setPageTitle("Thanh Toán - SMASH Badminton");

        AICopilotResponse resp = copilot.processQuery("Trang này làm gì vậy?", null, "/shop", ctx);
        assertNotNull(resp);
        assertTrue(resp.getReply().contains("Thanh Toán Đơn Hàng"));
        assertTrue(resp.getReply().contains("Tỉnh/Thành phố"));
        assertEquals(ActionRegistry.ACTION_EXPLAIN_PAGE, resp.getActionType());
    }

    @Test
    @DisplayName("Kiểm tra Interactive Guide Mode - Hướng dẫn quy trình đặt hàng 8 bước thật")
    public void testInteractiveOrderGuide() {
        AICopilotService copilot = AICopilotService.getInstance();
        AICopilotResponse resp = copilot.processQuery("Chỉ tôi cách đặt hàng với", null, "/shop");
        assertNotNull(resp);
        assertTrue(resp.getReply().contains("Quy Trình Đặt Hàng"));
        assertTrue(resp.getReply().contains("Thêm vào giỏ hàng"));
        assertTrue(resp.getReply().contains("Tỉnh/Thành phố"));
        assertTrue(resp.getReply().contains("Xác nhận đặt hàng"));
        assertEquals(ActionRegistry.ACTION_GUIDE_WORKFLOW, resp.getActionType());
        assertNotNull(resp.getActionUrl());
    }

    @Test
    @DisplayName("Kiểm tra phân giải đại từ và thứ tự tìm kiếm ('Cái thứ 2')")
    public void testDeicticOrdinalResolution() {
        AICopilotService copilot = AICopilotService.getInstance();
        ConversationContext ctx = new ConversationContext();

        List<SanPham> fakeList = new ArrayList<>();
        SanPham sp1 = new SanPham();
        sp1.setMaSanPham(101);
        sp1.setTenSanPham("Yonex Astrox 88D Pro");
        sp1.setGia(BigDecimal.valueOf(4200000));
        sp1.setSoLuongTon(15);
        fakeList.add(sp1);

        SanPham sp2 = new SanPham();
        sp2.setMaSanPham(102);
        sp2.setTenSanPham("Victor Thruster Ryuga II");
        sp2.setGia(BigDecimal.valueOf(3900000));
        sp2.setSoLuongTon(8);
        fakeList.add(sp2);

        ctx.setLastSearchResults(fakeList);

        // Hỏi "Cho tôi xem cái thứ 2"
        AICopilotResponse resp = copilot.processQuery("Cho tôi xem cái thứ 2", null, "/shop", ctx);
        assertNotNull(resp);
        assertTrue(resp.getReply().contains("Victor Thruster Ryuga II"));
        assertEquals(ActionRegistry.ACTION_OPEN_PRODUCT, resp.getActionType());
        assertEquals("/shop/product/detail?id=102", resp.getActionUrl());
        assertEquals(sp2, ctx.getLastSelectedProduct());
    }

    @Test
    @DisplayName("Kiểm tra AI Self-Verification - Tuyệt đối không đoán mò tính năng không có thật")
    public void testAISelfVerification() {
        AICopilotService copilot = AICopilotService.getInstance();
        AICopilotResponse resp = copilot.processQuery("Tôi muốn đặt vé máy bay đi Hà Nội", null, "/shop");
        assertNotNull(resp);
        assertTrue(resp.getReply().contains("Website hiện tại chưa cung cấp"));
        assertNull(resp.getActionUrl());
    }

    @Test
    @DisplayName("Kiểm tra Action Agent điều hướng mở giỏ hàng")
    public void testActionAgentNavigation() {
        AICopilotService copilot = AICopilotService.getInstance();
        AICopilotResponse resp = copilot.processQuery("Mở giỏ hàng giúp tôi", null, "/shop");
        assertNotNull(resp);
        assertEquals(ActionRegistry.ACTION_NAVIGATE, resp.getActionType());
        assertEquals("/shop/cart", resp.getActionUrl());
    }

    @Test
    @DisplayName("Kiểm tra hướng dẫn đăng nhập, đăng ký và lấy lại mật khẩu")
    public void testLoginAndAccountGuidance() {
        AICopilotService copilot = AICopilotService.getInstance();

        // 1. Guest user asking for login guide
        AICopilotResponse respGuest = copilot.processQuery("chỉ cho tôi đăng nhập", null, "/shop");
        assertNotNull(respGuest);
        assertEquals(ActionRegistry.ACTION_NAVIGATE, respGuest.getActionType());
        assertEquals("/shop/login", respGuest.getActionUrl());
        assertTrue(respGuest.getReply().contains("Đăng Nhập Tài Khoản"));

        // 2. Logged in user asking for login
        NguoiDung user = new NguoiDung();
        user.setHoTen("Nguyễn Văn A");
        user.setEmail("nguyenvana@gmail.com");
        user.setVaiTro("KhachHang");
        AICopilotResponse respUser = copilot.processQuery("đăng nhập", user, "/shop");
        assertNotNull(respUser);
        assertEquals(ActionRegistry.ACTION_NAVIGATE, respUser.getActionType());
        assertEquals("/shop/profile", respUser.getActionUrl());
        assertTrue(respUser.getReply().contains("Nguyễn Văn A"));

        // 3. User asking for register
        AICopilotResponse respRegister = copilot.processQuery("chỉ tôi cách đăng ký", null, "/shop");
        assertNotNull(respRegister);
        assertEquals(ActionRegistry.ACTION_NAVIGATE, respRegister.getActionType());
        assertEquals("/shop/register", respRegister.getActionUrl());

        // 4. User asking for forgot password
        AICopilotResponse respForgot = copilot.processQuery("quên mật khẩu", null, "/shop");
        assertNotNull(respForgot);
        assertEquals(ActionRegistry.ACTION_NAVIGATE, respForgot.getActionType());
        assertEquals("/shop/forgot-password", respForgot.getActionUrl());
    }
}
