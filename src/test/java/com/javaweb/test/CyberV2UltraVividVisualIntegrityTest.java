package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;

import static org.junit.jupiter.api.Assertions.assertTrue;

@DisplayName("Kiểm tra Tính Toàn Vẹn Giao Diện V2 Nền Đen Ultra-Vivid High-Contrast 2026")
public class CyberV2UltraVividVisualIntegrityTest {

    private static final String CYBER_CSS_PATH = "src/main/webapp/assets/css/cyber-v2-revolution.css";

    @Test
    @DisplayName("1. Kiểm tra các nút thao tác (Action Icon Buttons) đạt chuẩn tương phản cao và hiệu ứng phát sáng")
    public void testActionButtonsHighContrastRules() throws Exception {
        File cssFile = new File(CYBER_CSS_PATH);
        assertTrue(cssFile.exists(), "cyber-v2-revolution.css phải tồn tại");

        String css = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        // Nút sửa (Warning): màu vàng gold/amber phát sáng
        assertTrue(css.contains(".action-icon-btn.btn-outline-warning"), "Phải có rule định dạng nút sửa warning");
        assertTrue(css.contains("rgba(245, 158, 11"), "Nút sửa phải có màu hổ phách amber neon");

        // Nút khóa/ngừng bán (Danger): màu đỏ san hô phát sáng
        assertTrue(css.contains(".action-icon-btn.btn-outline-danger"), "Phải có rule định dạng nút khóa/ngừng bán danger");
        assertTrue(css.contains("rgba(239, 68, 68"), "Nút khóa phải có màu đỏ neon tương phản cao");

        // Nút kích hoạt/mở bán (Success): màu ngọc lục bảo
        assertTrue(css.contains(".action-icon-btn.btn-outline-success"), "Phải có rule định dạng nút kích hoạt success");
        assertTrue(css.contains("rgba(16, 185, 129"), "Nút kích hoạt phải có màu emerald neon");
    }

    @Test
    @DisplayName("2. Kiểm tra thẻ thống kê KPI (Mini-Stat Cards) và Bong bóng Icon phát sáng đa sắc")
    public void testKpiStatCardsAndIconBubbles() throws Exception {
        File cssFile = new File(CYBER_CSS_PATH);
        String css = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        assertTrue(css.contains(".mini-stat-card"), "Phải có rule định dạng .mini-stat-card");
        assertTrue(css.contains(".mini-stat-emerald .kpi-icon-bubble"), "Phải có bong bóng icon màu xanh ngọc");
        assertTrue(css.contains(".mini-stat-gold .kpi-icon-bubble"), "Phải có bong bóng icon màu vàng hổ phách");
        assertTrue(css.contains(".mini-stat-cyan .kpi-icon-bubble"), "Phải có bong bóng icon màu xanh cyan");
        assertTrue(css.contains(".mini-stat-indigo .kpi-icon-bubble"), "Phải có bong bóng icon màu chàm indigo");
    }

    @Test
    @DisplayName("3. Kiểm tra các nút tiện ích Apex Header (Xuất Excel & Dashboard)")
    public void testApexHeaderButtons() throws Exception {
        File cssFile = new File(CYBER_CSS_PATH);
        String css = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        assertTrue(css.contains(".btn-apex-outline"), "Phải có rule định dạng .btn-apex-outline");
        assertTrue(css.contains(".btn-apex-primary"), "Phải có rule định dạng .btn-apex-primary");
        assertTrue(css.contains("exportOrderTable") || css.contains("exportExcel") || css.contains("bi-file-earmark-excel"),
                "Phải hỗ trợ nút xuất Excel");
    }

    @Test
    @DisplayName("4. Kiểm tra nút Lưu trạng thái đơn hàng và hộp chọn trạng thái trong bảng")
    public void testOrderStatusAndSaveButton() throws Exception {
        File cssFile = new File(CYBER_CSS_PATH);
        String css = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        assertTrue(css.contains("select[name=\"status\"]"), "Phải có định dạng hộp chọn select status trong bảng");
        assertTrue(css.contains("button[type=\"submit\"]:has(.bi-check2)"), "Phải có định dạng nút Lưu trạng thái đơn hàng");
    }

    @Test
    @DisplayName("5. Kiểm tra huy hiệu trạng thái (Badges) và Nút AI Copilot phát sáng")
    public void testStatusBadgesAndAiCopilot() throws Exception {
        File cssFile = new File(CYBER_CSS_PATH);
        String css = Files.readString(cssFile.toPath(), StandardCharsets.UTF_8);

        assertTrue(css.contains(".badge-custom-active"), "Phải có định dạng huy hiệu Đang Bán");
        assertTrue(css.contains(".badge-custom-inactive"), "Phải có định dạng huy hiệu Ngừng Bán");
        assertTrue(css.contains("#aiCopilotBtn") || css.contains("btn:has(.bi-robot)"), "Phải có nút Hỏi AI Copilot");
    }
}
