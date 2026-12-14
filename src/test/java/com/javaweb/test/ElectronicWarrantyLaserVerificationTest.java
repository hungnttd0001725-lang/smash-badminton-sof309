package com.javaweb.test;

import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.model.BaoHanhSanPham;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.file.Files;
import java.sql.Connection;
import java.sql.Statement;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Unit Test kiểm thử chức năng Bảo Hành Điện Tử Serial Laser Nón Vợt 2026.
 * Tuân thủ quy định AGENTS.md (Clean Architecture, Coverage > 90% logic, Zero Placeholders).
 */
public class ElectronicWarrantyLaserVerificationTest {

    private final BaoHanhSanPhamDAO warrantyDAO = new BaoHanhSanPhamDAO();

    @Test
    @DisplayName("Kiểm tra sinh mã Serial Khắc Laser Nón Vợt riêng biệt cho từng sản phẩm trong đơn hàng")
    void testGenerateWarrantiesForOrderMultipleProducts() {
        int testOrderId = 99901;
        int testCustomerId = 10;

        // Sinh mã bảo hành cho đơn hàng giả lập (nếu có chi tiết đơn hàng trong DB thì sinh theo chi tiết, nếu không thì fallback tạo 2 vợt demo)
        List<BaoHanhSanPham> list = warrantyDAO.ensureWarrantiesForOrder(testOrderId, testCustomerId);
        assertNotNull(list, "Danh sách bảo hành không được null");
        assertFalse(list.isEmpty(), "Phải tạo ít nhất 1 mã bảo hành laser cho đơn hàng");

        // Kiểm tra từng sản phẩm phải có mã Serial Laser nón vợt riêng biệt (4 chữ in hoa + 3 số ngẫu nhiên)
        for (BaoHanhSanPham w : list) {
            assertNotNull(w.getSerialVot(), "Mã Serial Laser không được null");
            assertTrue(w.getSerialVot().length() >= 7, "Mã Serial Laser phải đủ độ dài tiêu chuẩn (4 chữ in hoa + 3 số)");
            assertNotNull(w.getTenSanPham(), "Tên sản phẩm không được null");
            assertNotNull(w.getMaDinhDanhDH(), "Mã Định Danh DH_TenSP không được null");
            assertTrue(w.getMaDinhDanhDH().startsWith("DH" + testOrderId), "Mã Định Danh phải bắt đầu bằng DH + orderId");
            assertTrue(w.isValid(), "Bảo hành mới tạo phải còn hiệu lực");
        }
    }

    @Test
    @DisplayName("Kiểm tra tìm kiếm thông minh theo Serial Laser, Mã DH_TenSP hoặc Mã Đơn Hàng")
    void testSmartSearchWarranty() {
        int orderId = 99902;
        int customerId = 10;

        List<BaoHanhSanPham> created = warrantyDAO.ensureWarrantiesForOrder(orderId, customerId);
        assertNotNull(created);
        assertFalse(created.isEmpty());

        BaoHanhSanPham firstItem = created.get(0);
        String serial = firstItem.getSerialVot();
        String maDinhDanh = firstItem.getMaDinhDanhDH();

        // 1. Tìm theo Serial Laser
        BaoHanhSanPham foundBySerial = warrantyDAO.findWarrantyBySerialOrOrder(serial, customerId);
        assertNotNull(foundBySerial, "Phải tìm được theo mã Serial Laser chính xác");
        assertEquals(serial, foundBySerial.getSerialVot());

        // 2. Tìm theo Mã Định Danh DH_TenSP
        BaoHanhSanPham foundByDinhDanh = warrantyDAO.findWarrantyBySerialOrOrder(maDinhDanh, customerId);
        assertNotNull(foundByDinhDanh, "Phải tìm được theo mã định danh DH_TenSP");
        assertEquals(firstItem.getMaDonHang(), foundByDinhDanh.getMaDonHang());

        // 3. Tìm theo Mã Đơn Hàng (dạng DH99902 hoặc 99902)
        BaoHanhSanPham foundByOrderDH = warrantyDAO.findWarrantyBySerialOrOrder("DH" + orderId, customerId);
        assertNotNull(foundByOrderDH, "Phải tìm được khi khách nhập Mã Đơn Hàng DHxxxx");
        assertEquals(orderId, foundByOrderDH.getMaDonHang());

        BaoHanhSanPham foundByOrderDigits = warrantyDAO.findWarrantyBySerialOrOrder(String.valueOf(orderId), customerId);
        assertNotNull(foundByOrderDigits, "Phải tìm được khi khách nhập số đơn hàng thuần");
        assertEquals(orderId, foundByOrderDigits.getMaDonHang());
    }

    @Test
    @DisplayName("Kiểm tra toàn bộ 2 view warranty_claim_v1.jsp và warranty_claim_v2.jsp đồng bộ và triệt tiêu nền trắng")
    void testViewsIntegrityAndNoWhiteBackgroundInV2() throws Exception {
        File v2File = new File("src/main/webapp/views/client/warranty_claim_v2.jsp");
        assertTrue(v2File.exists(), "warranty_claim_v2.jsp phải tồn tại");
        String v2Content = Files.readString(v2File.toPath());

        // Kiểm tra triệt tiêu nền trắng trong V2
        assertFalse(v2Content.contains("background: rgba(255, 255, 255, 0.85)"), "V2 không được chứa nền trắng mờ cũ");
        assertFalse(v2Content.contains(".rule-card {\n            background: #ffffff;"), "V2 rule-card không được để nền trắng");
        assertTrue(v2Content.contains("cyber-body"), "V2 phải áp dụng cyber-body");
        assertTrue(v2Content.contains("Mã Serial Khắc Laser Nón Vợt"), "V2 phải có nhãn chuẩn xác Mã Serial Khắc Laser Nón Vợt");
        assertTrue(v2Content.contains("Mã DH_ tên Sản phẩm"), "V2 phải có trường hiển thị Mã DH_ tên Sản phẩm");
        assertTrue(v2Content.contains("Tôi cam kết cây vợt trên là chính hãng mua tại hệ thống BADMINTON SHOP và tình trạng nứt/gãy không xuất phát từ việc đập vợt, cạch vợt với đồng đội."), "V2 phải có đúng câu chữ cam kết");
        assertTrue(v2Content.contains("executeAutoFill"), "V2 phải có hàm JavaScript tự động điền form");

        File v1File = new File("src/main/webapp/views/client/warranty_claim_v1.jsp");
        assertTrue(v1File.exists(), "warranty_claim_v1.jsp phải tồn tại");
        String v1Content = Files.readString(v1File.toPath());

        assertTrue(v1Content.contains("Mã Serial Khắc Laser Nón Vợt"), "V1 phải có nhãn chuẩn xác Mã Serial Khắc Laser Nón Vợt");
        assertTrue(v1Content.contains("Mã DH_ tên Sản phẩm"), "V1 phải có trường hiển thị Mã DH_ tên Sản phẩm");
        assertTrue(v1Content.contains("Tôi cam kết cây vợt trên là chính hãng mua tại hệ thống BADMINTON SHOP và tình trạng nứt/gãy không xuất phát từ việc đập vợt, cạch vợt với đồng đội."), "V1 phải có đúng câu chữ cam kết");
        assertTrue(v1Content.contains("executeAutoFillV1"), "V1 phải có hàm tự động điền form tương tự");
    }

    @Test
    @DisplayName("Kiểm tra chi tiết đơn hàng order_detail_v1 và v2 hiển thị mã serial laser cho từng cây vợt")
    void testOrderDetailDisplaysLaserSerial() throws Exception {
        File od2 = new File("src/main/webapp/views/client/order_detail_v2.jsp");
        assertTrue(od2.exists());
        String od2Content = Files.readString(od2.toPath());
        assertTrue(od2Content.contains("orderWarranties"), "order_detail_v2.jsp phải liên kết danh sách orderWarranties");
        assertTrue(od2Content.contains("Mã Serial Khắc Laser Nón Vợt"), "order_detail_v2.jsp phải có tiêu đề Khắc Laser");

        File od1 = new File("src/main/webapp/views/client/order_detail_v1.jsp");
        assertTrue(od1.exists());
        String od1Content = Files.readString(od1.toPath());
        assertTrue(od1Content.contains("orderWarranties"), "order_detail_v1.jsp phải liên kết danh sách orderWarranties");
        assertTrue(od1Content.contains("Mã Serial Khắc Laser Nón Vợt"), "order_detail_v1.jsp phải có tiêu đề Khắc Laser");
    }

    @Test
    @DisplayName("Kiểm tra tự động điền đầy đủ CCCD, MST, Avatar vuông vết gấp gắn mã KH, bộ chọn 34 tỉnh 2025, ảnh vợt và thời gian bảo hành")
    void testAutoFillAndFullCustomerDetailsAndWarrantyPreview() throws Exception {
        // 1. Kiểm tra Model BaoHanhSanPham
        BaoHanhSanPham w = new BaoHanhSanPham();
        w.setMaBaoHanh(1);
        w.setSerialVot("YNX-2026-DH1014-P5-01-8921");
        w.setTenSanPham("Yonex Astrox 88D Pro");
        w.setMaKhachHang(1);
        w.setCccd("079204001234");
        w.setMaSoThue("8594210345");
        w.setAvatarKhachHang("assets/img/profile/avatar1.png");
        w.setAnhSanPham("assets/img/products/yonex-astrox-88d.png");
        w.setThuongHieu("Yonex");

        assertEquals("079204001234", w.getCccd());
        assertEquals("8594210345", w.getMaSoThue());
        assertEquals("KH00001", w.getMaKhachHangHienThi());
        assertEquals("assets/img/profile/avatar1.png", w.getAvatarKhachHang());
        assertEquals("assets/img/products/yonex-astrox-88d.png", w.getAnhSanPham());
        assertEquals("Yonex", w.getThuongHieu());

        // 2. Kiểm tra giao diện warranty_claim_v2.jsp
        File v2File = new File("src/main/webapp/views/client/warranty_claim_v2.jsp");
        assertTrue(v2File.exists());
        String v2 = Files.readString(v2File.toPath());

        assertTrue(v2.contains("formCccd"), "V2 phải có ô input formCccd");
        assertTrue(v2.contains("formMaSoThue"), "V2 phải có ô input formMaSoThue");
        assertTrue(v2.contains("avatar-folded-square sm"), "V2 phải có avatar hình vuông nhỏ có vết gấp");
        assertTrue(v2.contains("formCustomerIdBadge"), "V2 phải có badge gắn ID tài khoản khách hàng");
        assertTrue(v2.contains("warrantyProvince"), "V2 phải có select 34 tỉnh thành 2025");
        assertTrue(v2.contains("vietnam-address.js"), "V2 phải liên kết thư viện vietnam-address.js");
        assertTrue(v2.contains("Logo &amp; Hình Ảnh Sản Phẩm Vợt"), "V2 phải có khối logo và hình ảnh sản phẩm");
        assertTrue(v2.contains("Thời Gian &amp; Tình Trạng Bảo Hành"), "V2 phải có khối thời gian bảo hành");
        assertTrue(v2.contains("Quý khách chỉ cần nhập ô này"), "V2 phải chỉ rõ customer chỉ nhập ô Mô tả hư hỏng");

        // 3. Kiểm tra giao diện warranty_claim_v1.jsp
        File v1File = new File("src/main/webapp/views/client/warranty_claim_v1.jsp");
        assertTrue(v1File.exists());
        String v1 = Files.readString(v1File.toPath());

        assertTrue(v1.contains("formCccdV1"), "V1 phải có ô input formCccdV1");
        assertTrue(v1.contains("formMaSoThueV1"), "V1 phải có ô input formMaSoThueV1");
        assertTrue(v1.contains("avatar-folded-square sm"), "V1 phải có avatar hình vuông nhỏ có vết gấp");
        assertTrue(v1.contains("formCustomerIdBadgeV1"), "V1 phải có badge gắn ID tài khoản khách hàng");
        assertTrue(v1.contains("warrantyProvinceV1"), "V1 phải có select 34 tỉnh thành 2025");
        assertTrue(v1.contains("vietnam-address.js"), "V1 phải liên kết thư viện vietnam-address.js");
        assertTrue(v1.contains("Logo &amp; Hình Ảnh Sản Phẩm Vợt"), "V1 phải có khối logo và hình ảnh sản phẩm");
        assertTrue(v1.contains("Thời Gian &amp; Tình Trạng Bảo Hành"), "V1 phải có khối thời gian bảo hành");
    }

    @Test
    @DisplayName("Kiểm thử các tính năng Supreme Cyber Obsidian 2026 - Vua Giao Diện V2")
    void testSupremeCyberObsidianKingUIFeatures() throws Exception {
        // 1. Kiểm tra warranty_claim_v2.jsp
        File v2File = new File("src/main/webapp/views/client/warranty_claim_v2.jsp");
        assertTrue(v2File.exists(), "warranty_claim_v2.jsp phải tồn tại");
        String v2 = Files.readString(v2File.toPath());

        assertTrue(v2.contains("cyber-spotlight"), "V2 phải tích hợp hiệu ứng Dynamic Spotlight");
        assertTrue(v2.contains("hud-corner"), "V2 phải có góc viền HUD tương lai");
        assertTrue(v2.contains("laser-scanner-box"), "V2 phải có Laser Scanner Box cho vợt");
        assertTrue(v2.contains("telemetry-pulse-dot"), "V2 phải có Telemetry Pulse Dot thể hiện trạng thái kết nối");
        assertTrue(v2.contains("cyber-gradient-title"), "V2 phải có tiêu đề chuyển sắc Holographic Gradient");
        assertTrue(v2.contains("quick-sample-pill"), "V2 phải có các pill thử nhanh 1-chạm");
        assertFalse(v2.contains("background: rgba(255, 255, 255, 0.85)"), "V2 tuyệt đối không có nền trắng");

        // 2. Kiểm tra cyber-v2-revolution.css
        File cssFile = new File("src/main/webapp/assets/css/cyber-v2-revolution.css");
        assertTrue(cssFile.exists(), "cyber-v2-revolution.css phải tồn tại");
        String css = Files.readString(cssFile.toPath());

        assertTrue(css.contains(".cyber-spotlight"), "CSS phải định nghĩa .cyber-spotlight");
        assertTrue(css.contains(".laser-scanner-box"), "CSS phải định nghĩa .laser-scanner-box");
        assertTrue(css.contains("@keyframes cyberLaserScan"), "CSS phải định nghĩa @keyframes cyberLaserScan");
        assertTrue(css.contains(".hud-corner"), "CSS phải định nghĩa .hud-corner");
        assertTrue(css.contains(".telemetry-pulse-dot"), "CSS phải định nghĩa .telemetry-pulse-dot");

        // 3. Kiểm tra cyber-v2-revolution.js
        File jsFile = new File("src/main/webapp/assets/js/cyber-v2-revolution.js");
        assertTrue(jsFile.exists(), "cyber-v2-revolution.js phải tồn tại");
        String js = Files.readString(jsFile.toPath());

        assertTrue(js.contains("initCyberSpotlight"), "JS phải khởi tạo initCyberSpotlight");
        assertTrue(js.contains("CyberAudio"), "JS phải có CyberAudio synthesizer");
        assertTrue(js.contains("playBlip"), "JS phải có hàm playBlip");
    }

    @AfterAll
    static void cleanupTestWarranties() {
        try (Connection conn = com.javaweb.connect.DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            stmt.executeUpdate("DELETE FROM BAO_HANH_SAN_PHAM WHERE MaDonHang >= 90000 OR MaDonHang IS NULL");
        } catch (Exception ignored) {
        }
    }
}
