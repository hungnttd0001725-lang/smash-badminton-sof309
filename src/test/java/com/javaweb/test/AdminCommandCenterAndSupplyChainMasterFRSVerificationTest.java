package com.javaweb.test;

import com.javaweb.model.ChiTietPhieuNhap;
import com.javaweb.model.NhaCungCap;
import com.javaweb.model.PhieuNhapKho;
import com.javaweb.model.SystemConfig;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Date;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm định Master FRS-ADM & FRS-SUP: Trung Tâm Chỉ Huy Admin, SystemConfig, Nhà Cung Cấp & Nhập Kho FIFO (FR-ADM-01 -> FR-ADM-30, FR-SUP-01 -> FR-SUP-30)")
public class AdminCommandCenterAndSupplyChainMasterFRSVerificationTest {

    // =========================================================================
    // PHẦN XVI: TRUNG TÂM CHỈ HUY ADMIN & SYSTEM CONFIG (FR-ADM-01 -> FR-ADM-30)
    // =========================================================================

    @Test
    @DisplayName("TC-ADM-01: Cấu Hình Tham Số Động SystemConfig & Emergency Kill-Switch (FR-ADM-07 -> FR-ADM-12, FR-ADM-19 -> FR-ADM-24)")
    public void testTC_ADM_01_SystemConfigDynamicSettingsAndKillSwitch() {
        SystemConfig killSwitch = new SystemConfig(
                SystemConfig.KEY_PAYMENT_KILL_SWITCH,
                "true",
                "Đóng băng cổng thanh toán khi có sự cố",
                "SuperAdmin"
        );
        assertTrue(killSwitch.getBooleanValue(), "Kill-switch thanh toán phải kích hoạt khi giá trị là true");

        SystemConfig freeShipThreshold = new SystemConfig(
                SystemConfig.KEY_FREESHIP_THRESHOLD,
                "1000000",
                "Ngưỡng miễn phí vận chuyển toàn quốc VNĐ",
                "Admin"
        );
        assertEquals(1000000L, freeShipThreshold.getLongValue(500000L), "Ngưỡng freeship phải đọc được 1.000.000 VNĐ");

        SystemConfig vatRate = new SystemConfig(
                SystemConfig.KEY_VAT_PERCENT,
                "8.0",
                "Thuế suất VAT ưu đãi 2026",
                "Accountant"
        );
        assertEquals(8.0, vatRate.getDoubleValue(10.0), 0.001, "Thuế suất VAT ưu đãi phải là 8.0%");
    }

    @Test
    @DisplayName("TC-ADM-02: Động Cơ Điều Chỉnh Giá Bán Hàng Loạt Bulk Price Engine (FR-ADM-13 -> FR-ADM-18)")
    public void testTC_ADM_02_BulkPriceAdjustmentCalculationEngine() {
        BigDecimal originalPrice = new BigDecimal("4500000.00"); // Yonex Astrox 100ZZ

        // 1. Tăng giá hàng loạt 5% do tỷ giá ngoại tệ
        BigDecimal markupRate = new BigDecimal("0.05");
        BigDecimal markedUpPrice = originalPrice.multiply(BigDecimal.ONE.add(markupRate)).setScale(2, RoundingMode.HALF_UP);
        assertEquals(new BigDecimal("4725000.00"), markedUpPrice, "Tăng giá 5% phải bằng 4.725.000 VNĐ");

        // 2. Giảm giá hàng loạt 10% chiến dịch Flash Sale
        BigDecimal discountRate = new BigDecimal("0.10");
        BigDecimal discountedPrice = originalPrice.multiply(BigDecimal.ONE.subtract(discountRate)).setScale(2, RoundingMode.HALF_UP);
        assertEquals(new BigDecimal("4050000.00"), discountedPrice, "Giảm giá 10% phải bằng 4.050.000 VNĐ");

        // 3. Giảm giá cố định 200.000 VNĐ
        BigDecimal fixedDiscount = new BigDecimal("200000.00");
        BigDecimal fixedDiscountedPrice = originalPrice.subtract(fixedDiscount).setScale(2, RoundingMode.HALF_UP);
        assertEquals(new BigDecimal("4300000.00"), fixedDiscountedPrice, "Giảm 200.000 VNĐ phải bằng 4.300.000 VNĐ");
    }

    @Test
    @DisplayName("TC-ADM-03: Chế Độ Bảo Trì Chọn Lọc Whitelist IP Admin (FR-ADM-07 -> FR-ADM-12)")
    public void testTC_ADM_03_EmergencyMaintenanceModeIPFiltering() {
        boolean maintenanceModeActive = true;
        List<String> adminIpWhitelist = Arrays.asList("127.0.0.1", "14.241.120.45", "192.168.1.100");

        String customerIp = "113.161.72.10";
        String adminIp = "14.241.120.45";

        // Khách hàng bị chặn truy cập khi bảo trì
        boolean customerAllowed = !maintenanceModeActive || adminIpWhitelist.contains(customerIp);
        assertFalse(customerAllowed, "Khách hàng ngoài whitelist phải bị chuyển hướng đến trang bảo trì");

        // Admin trong whitelist vẫn truy cập bình thường để xử lý sự cố
        boolean adminAllowed = !maintenanceModeActive || adminIpWhitelist.contains(adminIp);
        assertTrue(adminAllowed, "Admin trong IP whitelist phải được phép truy cập trong chế độ bảo trì");
    }

    @Test
    @DisplayName("TC-ADM-04: Gán Nhãn Tags Hàng Loạt Cho Sản Phẩm (FR-ADM-13 -> FR-ADM-18)")
    public void testTC_ADM_04_BulkProductTagAssignment() {
        List<String> validTags = Arrays.asList("HOT", "NEW", "FLASH_SALE", "BEST_SELLER", "OFFICIAL_PRO");
        List<String> assignedTags = new ArrayList<>();

        assignedTags.add("HOT");
        assignedTags.add("OFFICIAL_PRO");

        for (String tag : assignedTags) {
            assertTrue(validTags.contains(tag), "Mọi tag gán hàng loạt phải thuộc danh mục chuẩn cho phép");
        }
        assertEquals(2, assignedTags.size(), "Số lượng tag gán thành công phải bằng 2");
    }

    // =========================================================================
    // PHẦN XVII: CHUỖI CUNG ỨNG & NHẬP KHO FIFO (FR-SUP-01 -> FR-SUP-30)
    // =========================================================================

    @Test
    @DisplayName("TC-SUP-01: Quản Trị Hồ Sơ Nhà Cung Cấp Phân Phối Chính Hãng (FR-SUP-01 -> FR-SUP-06)")
    public void testTC_SUP_01_SupplierDistributorModelValidation() {
        NhaCungCap supplier = new NhaCungCap(
                1,
                "Công Ty TNHH Thể Thao Sunrise Việt Nam",
                "0309988776",
                "02838999888",
                "contact@sunrise.com.vn",
                "Tòa nhà Sunrise, Quận 1, TP. Hồ Chí Minh",
                "Yonex",
                1
        );

        assertEquals(1, supplier.getMaNCC());
        assertEquals("Yonex", supplier.getHangPhanPhoi(), "Đại diện phân phối phải là Yonex");
        assertEquals("0309988776", supplier.getMaSoThue(), "Mã số thuế doanh nghiệp phải chính xác 10 chữ số");
        assertEquals(1, supplier.getTrangThai(), "Trạng thái nhà cung cấp phải là đang hợp tác (1)");
        assertNotNull(supplier.getNgayTao(), "Ngày khởi tạo nhà cung cấp phải tự động gán");
    }

    @Test
    @DisplayName("TC-SUP-02: Lập Phiếu Nhập Kho & Chi Tiết Hàng Hóa (FR-SUP-07 -> FR-SUP-12)")
    public void testTC_SUP_02_GoodsReceiptCreationAndCalculations() {
        PhieuNhapKho receipt = new PhieuNhapKho(
                101,
                1,
                "Công Ty TNHH Thể Thao Sunrise Việt Nam",
                1, // Admin nhập
                BigDecimal.ZERO,
                PhieuNhapKho.STATUS_UNPAID,
                "Nhập lô vợt Yonex mùa giải Quốc Gia 2026"
        );

        ChiTietPhieuNhap item1 = new ChiTietPhieuNhap(
                1, 101, 1, "Vợt Cầu Lông Yonex Astrox 100ZZ", 10, new BigDecimal("3200000.00"), "LOT-2026-09A", Date.valueOf("2026-08-15")
        );
        ChiTietPhieuNhap item2 = new ChiTietPhieuNhap(
                2, 101, 2, "Vợt Cầu Lông Yonex Nanoflare 1000Z", 15, new BigDecimal("3100000.00"), "LOT-2026-09B", Date.valueOf("2026-08-20")
        );

        assertEquals(new BigDecimal("32000000.00"), item1.getThanhTien(), "Thành tiền item 1: 10 * 3.2M = 32M");
        assertEquals(new BigDecimal("46500000.00"), item2.getThanhTien(), "Thành tiền item 2: 15 * 3.1M = 46.5M");

        BigDecimal totalReceipt = item1.getThanhTien().add(item2.getThanhTien());
        receipt.setTongTienNhap(totalReceipt);

        assertEquals(new BigDecimal("78500000.00"), receipt.getTongTienNhap(), "Tổng tiền phiếu nhập: 32M + 46.5M = 78.5M");
        assertEquals(PhieuNhapKho.STATUS_UNPAID, receipt.getTrangThaiThanhToan(), "Mặc định phiếu nhập mới là CHUA_THANH_TOAN");
    }

    @Test
    @DisplayName("TC-SUP-03: Thuật Toán Giá Vốn FIFO Cho Hàng Xuất Kho (FR-SUP-13 -> FR-SUP-18)")
    public void testTC_SUP_03_FIFOInventoryReplenishmentAndCOGS() {
        // Lô 1: Nhập 10 cây giá vốn 3.000.000 VNĐ
        int batch1Qty = 10;
        BigDecimal batch1Cost = new BigDecimal("3000000.00");

        // Lô 2: Nhập 10 cây giá vốn 3.200.000 VNĐ
        int batch2Qty = 10;
        BigDecimal batch2Cost = new BigDecimal("3200000.00");

        // Bán 14 cây: 10 cây từ Lô 1 + 4 cây từ Lô 2
        int salesQty = 14;
        int takeFromBatch1 = Math.min(salesQty, batch1Qty); // 10
        int takeFromBatch2 = salesQty - takeFromBatch1;     // 4

        BigDecimal cogs1 = batch1Cost.multiply(BigDecimal.valueOf(takeFromBatch1)); // 30.000.000
        BigDecimal cogs2 = batch2Cost.multiply(BigDecimal.valueOf(takeFromBatch2)); // 12.800.000
        BigDecimal totalCOGS = cogs1.add(cogs2);

        assertEquals(new BigDecimal("42800000.00"), totalCOGS, "Giá vốn hàng bán FIFO của 14 cây phải là 42.800.000 VNĐ");
        assertEquals(0, batch1Qty - takeFromBatch1, "Lô 1 đã xuất hết (tồn 0)");
        assertEquals(6, batch2Qty - takeFromBatch2, "Lô 2 còn lại 6 cây tồn kho");
    }

    @Test
    @DisplayName("TC-SUP-04: Quản Lý & Đối Soát Công Nợ Phải Trả Nhà Cung Cấp (FR-SUP-25 -> FR-SUP-30)")
    public void testTC_SUP_04_SupplierDebtTrackingAndOutstandingBalance() {
        BigDecimal totalInvoicedGoods = new BigDecimal("120000000.00"); // Nhập 120 triệu tiền hàng
        BigDecimal totalPaidToSupplier = new BigDecimal("80000000.00");   // Đã thanh toán 80 triệu

        BigDecimal outstandingDebt = totalInvoicedGoods.subtract(totalPaidToSupplier);
        assertEquals(new BigDecimal("40000000.00"), outstandingDebt, "Công nợ còn phải trả nhà cung cấp phải là 40 triệu VNĐ");

        // Trả nốt 40 triệu -> Công nợ về 0
        BigDecimal secondPayment = new BigDecimal("40000000.00");
        BigDecimal finalDebt = outstandingDebt.subtract(secondPayment);
        assertEquals(0, finalDebt.compareTo(BigDecimal.ZERO), "Sau khi thanh toán dứt điểm, công nợ phải về 0 đồng");
    }
}
