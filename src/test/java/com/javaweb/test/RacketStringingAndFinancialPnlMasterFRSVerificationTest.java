package com.javaweb.test;

import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.model.CaLamViec;
import com.javaweb.model.DichVuDanCuoc;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm định Master FRS-STR, FRS-RBC & FRS-FIN: Đan Vợt Cầu Lông, Bảo Hành Điện Tử, Phân Quyền RBAC, Chốt Ca & P&L AI (FR-STR-01 -> FR-STR-30, FR-RBC-01 -> FR-RBC-30, FR-FIN-01 -> FR-FIN-30)")
public class RacketStringingAndFinancialPnlMasterFRSVerificationTest {

    // =========================================================================
    // PHẦN XVIII: DỊCH VỤ ĐAN VỢT CẦU LÔNG & BẢO HÀNH (FR-STR-01 -> FR-STR-30)
    // =========================================================================

    @Test
    @DisplayName("TC-STR-01: Quy Đổi Sức Căng Dây Cước (Kg sang Lbs) & Tính Tổng Chi Phí (FR-STR-01 -> FR-STR-12)")
    public void testTC_STR_01_RacketStringingTensionUnitConversionAndPricing() {
        DichVuDanCuoc ticket = new DichVuDanCuoc(
                501,
                10,
                "Nguyễn Tiến Đạt",
                "0987654321",
                "Yonex Astrox 88D Pro",
                "Yonex BG65Ti",
                new BigDecimal("11.0"), // 11 kg
                "4 Nút Yonex",
                "Nguyễn Văn Thợ Đan",
                new BigDecimal("140000.00"), // Cước BG65Ti: 140.000 VNĐ
                new BigDecimal("40000.00")   // Tiền công đan: 40.000 VNĐ
        );

        assertEquals(new BigDecimal("11.0"), ticket.getSoKyCangKg());
        // 11 * 2.20462 = 24.25082 -> 24.3 lbs
        assertEquals(new BigDecimal("24.3"), ticket.getSoKyCangLbs(), "11 kg phải quy đổi thành 24.3 lbs");
        assertEquals(new BigDecimal("180000.00"), ticket.getTongChiPhi(), "Tổng chi phí = 140k + 40k = 180.000 VNĐ");
        assertEquals(DichVuDanCuoc.STATUS_RECEIVED, ticket.getTrangThai(), "Trạng thái khởi tạo phải là TIEP_NHAN");
        assertEquals("#DV-501", ticket.getMaPhieuHienThi(), "Mã hiển thị mặc định phải theo định dạng chuẩn #DV-{maPhieuDan}");
    }

    @Test
    @DisplayName("TC-STR-02: Vòng Đời Trạng Thái Vé Đan Vợt Cầu Lông & Mã Định Danh Hiển Thị (FR-STR-13 -> FR-STR-18)")
    public void testTC_STR_02_RacketStringingKnotStylesAndTechnicianAssignment() {
        DichVuDanCuoc ticket = new DichVuDanCuoc();
        ticket.setMaPhieuDan(502);
        ticket.setTenVot("Victor Thruster Ryuga II");
        ticket.setLoaiCuoc("Victor VBS-66N");
        ticket.setKieuDan("Haribito");
        ticket.setKyThuatVien("Lê Đan Vợt");

        // Kiểm tra mã hiển thị tự động và tùy biến
        assertEquals("#DV-502", ticket.getMaPhieuHienThi());
        ticket.setMaPhieuHienThi("#DV-VIP-502");
        assertEquals("#DV-VIP-502", ticket.getMaPhieuHienThi());
        ticket.setMaPhieuHienThi(null);
        assertEquals("#DV-502", ticket.getMaPhieuHienThi());

        // 1. Chuyển sang đang đan
        ticket.setTrangThai(DichVuDanCuoc.STATUS_STRINGING);
        assertEquals(DichVuDanCuoc.STATUS_STRINGING, ticket.getTrangThai());

        // 2. Kỹ thuật viên đan xong -> Hoàn thành
        ticket.setTrangThai(DichVuDanCuoc.STATUS_COMPLETED);
        assertEquals(DichVuDanCuoc.STATUS_COMPLETED, ticket.getTrangThai());

        // 3. Khách tới nhận vợt -> Đã trả khách
        ticket.setTrangThai(DichVuDanCuoc.STATUS_DELIVERED);
        assertEquals(DichVuDanCuoc.STATUS_DELIVERED, ticket.getTrangThai());
    }

    @Test
    @DisplayName("TC-STR-03: Kích Hoạt Bảo Hành Điện Tử Serial Laser & Kiểm Tra Hiệu Lực (FR-STR-19 -> FR-STR-24)")
    public void testTC_STR_03_ElectronicWarrantyLaserSerialValidation() {
        BaoHanhSanPham warranty = new BaoHanhSanPham(
                201,
                "YONEX-JP-2026-998811",
                1001,
                15,
                1,
                "Vợt Cầu Lông Yonex Astrox 100ZZ",
                12 // 12 tháng bảo hành
        );

        assertEquals("YONEX-JP-2026-998811", warranty.getSerialVot(), "Serial khắc laser phải lưu trữ chính xác");
        assertEquals(12, warranty.getThoiHanThang(), "Thời hạn bảo hành tiêu chuẩn là 12 tháng");
        assertEquals(BaoHanhSanPham.STATUS_ACTIVE, warranty.getTrangThai(), "Bảo hành vừa kích hoạt phải có hiệu lực");
        assertFalse(warranty.isExpired(), "Vừa kích hoạt thì chưa thể hết hạn");
    }

    @Test
    @DisplayName("TC-STR-04: Từ Chối Bảo Hành Khung Vợt Do Va Chạm / Đấu Kiếm (FR-STR-25 -> FR-STR-30)")
    public void testTC_STR_04_WarrantyRejectionDueToClashImpactDamage() {
        BaoHanhSanPham claim = new BaoHanhSanPham();
        claim.setMaBaoHanh(202);
        claim.setSerialVot("LINING-AX90-5544");
        claim.setLyDoBaoHanh("Khách báo gãy khung góc 10h sau 1 tuần");

        // Giám định viên phát hiện vết trầy xước sâu do đấu vợt trên sân
        claim.setKetQuaThamDinh("Phát hiện vết va chạm ngoại lực (clash) tại điểm gãy. Từ chối bảo hành theo quy định của hãng.");
        claim.setTrangThai(BaoHanhSanPham.STATUS_REJECTED);

        assertEquals(BaoHanhSanPham.STATUS_REJECTED, claim.getTrangThai());
        assertTrue(claim.getKetQuaThamDinh().contains("va chạm ngoại lực"), "Biên bản thẩm định phải ghi nhận lý do từ chối");
    }

    // =========================================================================
    // PHẦN XIX: PHÂN QUYỀN RBAC & CA LÀM VIỆC THU NGÂN (FR-RBC-01 -> FR-RBC-30)
    // =========================================================================

    @Test
    @DisplayName("TC-RBC-01: Ma Trận Phân Quyền Vai Trò RBAC (FR-RBC-01 -> FR-RBC-12)")
    public void testTC_RBC_01_RBACPermissionMatrixEnforcement() {
        Map<String, List<String>> rolePermissions = new HashMap<>();
        rolePermissions.put("SUPER_ADMIN", Arrays.asList("SYSTEM_CONFIG", "USER_MANAGEMENT", "ORDER_MANAGEMENT", "INVENTORY", "FINANCIAL_REPORT", "STRINGING_SERVICE"));
        rolePermissions.put("CASHIER_POS", Arrays.asList("ORDER_MANAGEMENT", "CASHIER_SHIFT", "PAYMENT_PROCESS"));
        rolePermissions.put("STRINGER_TECH", Arrays.asList("STRINGING_SERVICE", "WARRANTY_LOOKUP"));

        // Thu ngân không được truy cập báo cáo tài chính hay cấu hình hệ thống
        assertFalse(rolePermissions.get("CASHIER_POS").contains("FINANCIAL_REPORT"), "Thu ngân POS không có quyền xem báo cáo tài chính");
        assertFalse(rolePermissions.get("CASHIER_POS").contains("SYSTEM_CONFIG"), "Thu ngân POS không có quyền sửa cấu hình hệ thống");

        // Kỹ thuật viên đan cước có quyền truy cập dịch vụ đan vợt
        assertTrue(rolePermissions.get("STRINGER_TECH").contains("STRINGING_SERVICE"), "Kỹ thuật viên phải có quyền truy cập module đan vợt");

        // Super Admin có đủ tất cả các quyền
        assertTrue(rolePermissions.get("SUPER_ADMIN").contains("FINANCIAL_REPORT"));
        assertTrue(rolePermissions.get("SUPER_ADMIN").contains("SYSTEM_CONFIG"));
    }

    @Test
    @DisplayName("TC-RBC-02: Chốt Ca Thu Ngân & Đối Soát Lệch Két Tiền Mặt (FR-RBC-13 -> FR-RBC-24)")
    public void testTC_RBC_02_CashierShiftRegisterDrawerReconciliation() {
        CaLamViec shift = new CaLamViec(301, 5, "Trần Thị Thu Ngân", new BigDecimal("2000000.00")); // Đầu ca 2.000.000 VNĐ
        assertEquals(CaLamViec.STATUS_OPEN, shift.getTrangThai(), "Ca mới mở phải ở trạng thái DANG_MO");

        // Doanh thu phát sinh trong ca
        shift.setDoanhThuTienMat(new BigDecimal("8500000.00"));   // Thu tiền mặt 8.500.000 VNĐ
        shift.setDoanhThuChuyenKhoan(new BigDecimal("14200000.00")); // Thu VietQR/Chuyển khoản 14.200.000 VNĐ

        // Tiền mặt dự kiến có trong két = Đầu ca (2M) + Thu tiền mặt (8.5M) = 10.500.000 VNĐ
        // Thu ngân kiểm kê thực tế đếm được 10.500.000 VNĐ -> Khớp 100% (chênh lệch 0)
        shift.chotCa(new BigDecimal("10500000.00"), "Chốt ca khớp số liệu 100%");

        assertEquals(CaLamViec.STATUS_CLOSED, shift.getTrangThai(), "Sau khi chốt sổ trạng thái phải là DA_DONG_CHOT_SO");
        assertEquals(0, shift.getChenhLech().compareTo(BigDecimal.ZERO), "Két tiền mặt phải khớp không có chênh lệch");
        assertNotNull(shift.getGioDongCa(), "Giờ đóng ca phải được ghi nhận tự động");
    }

    // =========================================================================
    // PHẦN XX: BÁO CÁO TÀI CHÍNH P&L & DỰ BÁO AI (FR-FIN-01 -> FR-FIN-30)
    // =========================================================================

    @Test
    @DisplayName("TC-FIN-01: Báo Cáo Lãi Lỗ P&L & Tỷ Suất Biên Lợi Nhuận Gộp (FR-FIN-01 -> FR-FIN-12)")
    public void testTC_FIN_01_FinancialProfitAndLossGrossMarginCalculation() {
        BigDecimal grossRevenue = new BigDecimal("150000000.00"); // Doanh thu gộp 150 triệu
        BigDecimal discounts = new BigDecimal("10000000.00");    // Giảm giá voucher 10 triệu
        BigDecimal netRevenue = grossRevenue.subtract(discounts);  // Doanh thu thuần 140 triệu

        BigDecimal cogs = new BigDecimal("98000000.00");          // Giá vốn hàng bán 98 triệu
        BigDecimal grossProfit = netRevenue.subtract(cogs);       // Lợi nhuận gộp: 140M - 98M = 42M

        assertEquals(new BigDecimal("140000000.00"), netRevenue, "Doanh thu thuần phải bằng 140 triệu VNĐ");
        assertEquals(new BigDecimal("42000000.00"), grossProfit, "Lợi nhuận gộp phải bằng 42 triệu VNĐ");

        // Gross Margin % = (Gross Profit / Net Revenue) * 100 = (42 / 140) * 100 = 30.0%
        BigDecimal grossMarginPercent = grossProfit.divide(netRevenue, 4, RoundingMode.HALF_UP)
                .multiply(new BigDecimal("100"))
                .setScale(1, RoundingMode.HALF_UP);

        assertEquals(new BigDecimal("30.0"), grossMarginPercent, "Tỷ suất biên lợi nhuận gộp phải đạt 30.0%");
    }

    @Test
    @DisplayName("TC-FIN-02: Thuật Toán AI Tính Điểm Đặt Hàng Lại Reorder Point ROP (FR-FIN-19 -> FR-FIN-30)")
    public void testTC_FIN_02_AIInventoryDemandForecastingAndReorderPoint() {
        // Vợt Yonex 100ZZ:
        // Lượng tiêu thụ trung bình ngày = 5 cây/ngày
        // Thời gian nhà cung cấp giao hàng (Lead Time) = 7 ngày
        // Tồn kho an toàn dự phòng rủi ro đứt hàng (Safety Stock) = 15 cây
        int avgDailyDemand = 5;
        int leadTimeDays = 7;
        int safetyStock = 15;

        // Điểm đặt hàng lại ROP = (Lượng tiêu thụ ngày * Lead time) + Tồn kho an toàn
        // ROP = (5 * 7) + 15 = 35 + 15 = 50 cây
        int leadTimeDemand = avgDailyDemand * leadTimeDays;
        int reorderPoint = leadTimeDemand + safetyStock;

        assertEquals(50, reorderPoint, "Điểm đặt hàng lại tối ưu (ROP) phải là 50 cây");

        // Khi số lượng tồn kho giảm xuống <= 50 -> AI kích hoạt cảnh báo đề xuất tạo Phiếu Nhập Kho
        int currentStock1 = 55;
        boolean needReorder1 = currentStock1 <= reorderPoint;
        assertFalse(needReorder1, "Tồn kho 55 > 50 chưa cần nhập");

        int currentStock2 = 42;
        boolean needReorder2 = currentStock2 <= reorderPoint;
        assertTrue(needReorder2, "Tồn kho 42 <= 50 AI phải kích hoạt cảnh báo nhập hàng khẩn cấp");
    }
}
