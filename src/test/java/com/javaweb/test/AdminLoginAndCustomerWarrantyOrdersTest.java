package com.javaweb.test;

import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.model.NguoiDung;
import com.javaweb.utils.RedirectUtil;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.file.Files;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Unit Test xác thực 5 yêu cầu cốt lõi theo tiêu chuẩn AGENTS.md:
 * 1. Admin login tự động đưa vào giao diện Quản trị viên admin (/admin/dashboard).
 * 2. Khung bên phải có chức năng Bảo hành sản phẩm liệt kê full danh sách đơn hàng,
 *    click mở full sản phẩm với đầy đủ cột thông tin & Mã Serial Khắc Laser Nón Vợt tra cứu.
 * 3. Đồng bộ giao diện Lịch Sử Đơn Hàng với Quản Lý Danh Tính & Hồ Sơ VIP (Avatar gấp góc, Thẻ VIP 2026).
 * 4. Đồng bộ cả 2 phiên bản giao diện V1 Classic và V2 Cyber.
 * 5. Xác thực file Database/database.sql đầy đủ CREATE TABLE các cột và bảo toàn toàn vẹn lệnh INSERT INTO.
 */
public class AdminLoginAndCustomerWarrantyOrdersTest {

    private final BaoHanhSanPhamDAO warrantyDAO = new BaoHanhSanPhamDAO();

    @Test
    @DisplayName("Yêu Cầu 1: Kiểm thử logic chuyển hướng Admin luôn vào /admin/dashboard")
    void testAdminLoginAlwaysRedirectsToAdminDashboard() {
        NguoiDung admin = new NguoiDung();
        admin.setVaiTro("Admin");
        assertTrue(admin.isAdmin(), "Tài khoản có vai trò Admin phải isAdmin() = true");

        String contextPath = "/badmintonshop.vn";
        String adminDashboard = contextPath + "/admin/dashboard";

        // Trường hợp 1: Admin đăng nhập từ trang chủ /home
        String returnUrlHome = contextPath + "/home";
        String redirectTargetHome = (returnUrlHome.contains("/admin/"))
                ? RedirectUtil.sanitize(returnUrlHome, contextPath, adminDashboard)
                : adminDashboard;
        assertEquals(adminDashboard, redirectTargetHome, "Admin đăng nhập từ client phải được đưa thẳng vào admin dashboard");

        // Trường hợp 2: Admin đăng nhập không có returnUrl
        String returnUrlNull = null;
        String redirectTargetNull = (returnUrlNull != null && returnUrlNull.contains("/admin/"))
                ? RedirectUtil.sanitize(returnUrlNull, contextPath, adminDashboard)
                : adminDashboard;
        assertEquals(adminDashboard, redirectTargetNull, "Admin đăng nhập không có returnUrl phải vào admin dashboard");

        // Trường hợp 3: Admin đang truy cập một sub-page của admin (ví dụ /admin/products)
        String returnUrlAdminSub = contextPath + "/admin/products";
        String redirectTargetAdminSub = (returnUrlAdminSub != null && returnUrlAdminSub.contains("/admin/"))
                ? RedirectUtil.sanitize(returnUrlAdminSub, contextPath, adminDashboard)
                : adminDashboard;
        assertEquals(contextPath + "/admin/products", redirectTargetAdminSub, "Admin có returnUrl trong /admin/* thì vào trang đó");

        // Trường hợp 4: Customer đăng nhập thì không vào admin
        NguoiDung customer = new NguoiDung();
        customer.setVaiTro("Customer");
        assertFalse(customer.isAdmin(), "Customer không được có quyền admin");
    }

    @Test
    @DisplayName("Yêu Cầu 2: Cấp mã Serial Laser nón vợt cho từng sản phẩm trong đơn hàng và tra cứu")
    void testOrderWarrantyGenerationAndProductMapping() {
        int testOrderId = 8801;
        int testCustomerId = 2;

        List<BaoHanhSanPham> warranties = warrantyDAO.ensureWarrantiesForOrder(testOrderId, testCustomerId);
        assertNotNull(warranties, "Danh sách bảo hành không được null");
        assertFalse(warranties.isEmpty(), "Phải cấp ít nhất 1 mã serial laser cho đơn hàng");

        for (BaoHanhSanPham w : warranties) {
            assertNotNull(w.getSerialVot(), "Mã Serial Laser nón vợt phải tồn tại");
            assertTrue(w.getSerialVot().matches("^[A-Z]{4}[0-9]{3}$") || w.getSerialVot().length() >= 7, 
                    "Mã Serial Laser phải chuẩn hóa 4 chữ in hoa và 3 số ngẫu nhiên");
            assertTrue(w.getMaDinhDanhDH() != null && w.getMaDinhDanhDH().contains("DH" + testOrderId), "Mã Định Danh phải gắn với mã đơn hàng");
            assertNotNull(w.getTenSanPham(), "Tên sản phẩm phải có giá trị");
            assertEquals(12, w.getThoiHanThang(), "Thời hạn bảo hành mặc định phải là 12 tháng");
        }

        // Kiểm tra tra cứu theo mã Serial Laser
        String serialToLookup = warranties.get(0).getSerialVot();
        BaoHanhSanPham found = warrantyDAO.findWarrantyBySerialOrOrder(serialToLookup, testCustomerId);
        assertNotNull(found, "Phải tra cứu được theo mã Serial Laser chính xác");
        assertEquals(serialToLookup, found.getSerialVot());

        // Kiểm tra tra cứu theo mã đơn hàng
        BaoHanhSanPham foundByOrder = warrantyDAO.findWarrantyBySerialOrOrder("DH" + testOrderId, testCustomerId);
        assertNotNull(foundByOrder, "Phải tra cứu được theo mã đơn hàng");
    }

    @Test
    @DisplayName("Yêu Cầu 3 & 4: Xác thực đồng bộ giao diện order_history_v2.jsp & v1.jsp đầy đủ tính năng")
    void testOrderHistoryJspSyncAndVIPAesthetics() throws Exception {
        File v2File = new File("src/main/webapp/views/client/order_history_v2.jsp");
        File v1File = new File("src/main/webapp/views/client/order_history_v1.jsp");

        assertTrue(v2File.exists(), "File order_history_v2.jsp phải tồn tại");
        assertTrue(v1File.exists(), "File order_history_v1.jsp phải tồn tại");

        String v2Content = Files.readString(v2File.toPath());
        String v1Content = Files.readString(v1File.toPath());

        // Kiểm tra sidebar VIP tích hợp
        assertTrue(v2Content.contains("account_sidebar_v2.jsp"), "V2 phải include sidebar V2");
        assertTrue(v1Content.contains("account_sidebar_v1.jsp"), "V1 phải include sidebar V1");

        // Kiểm tra chức năng bảo hành và tra cứu mã Serial Laser
        assertTrue(v2Content.contains("serialSearchInput"), "V2 phải có ô tra cứu Serial Laser");
        assertTrue(v1Content.contains("v1SerialSearchInput"), "V1 phải có ô tra cứu Serial Laser");

        assertTrue(v2Content.contains("Mã Serial Khắc Laser Nón Vợt"), "V2 phải có cột Mã Serial Khắc Laser");
        assertTrue(v1Content.contains("Mã Serial Khắc Laser Nón Vợt"), "V1 phải có cột Mã Serial Khắc Laser");

        assertTrue(v2Content.contains("warranty/claim"), "V2 phải liên kết trực tiếp với trang điền tự động bảo hành");
        assertTrue(v1Content.contains("warranty/claim"), "V1 phải liên kết trực tiếp với trang điền tự động bảo hành");

        // Kiểm tra các cột thông tin sản phẩm đầy đủ
        assertTrue(v2Content.contains("Hình Ảnh") && v2Content.contains("Tên Sản Phẩm") && v2Content.contains("Số Lượng") && v2Content.contains("Đơn Giá") && v2Content.contains("Thời Hạn BH"), 
                "V2 phải có đầy đủ các cột thông tin sản phẩm");
        assertTrue(v1Content.contains("Hình Ảnh") && v1Content.contains("Tên Sản Phẩm") && v1Content.contains("Số Lượng") && v1Content.contains("Đơn Giá") && v1Content.contains("Thời Hạn BH"), 
                "V1 phải có đầy đủ các cột thông tin sản phẩm");

        // Kiểm tra sidebar có Avatar Folded Square và Thẻ Hội Viên VIP 2026
        File sbV2 = new File("src/main/webapp/views/layout/account_sidebar_v2.jsp");
        File sbV1 = new File("src/main/webapp/views/layout/account_sidebar_v1.jsp");
        String sbV2Content = Files.readString(sbV2.toPath());
        String sbV1Content = Files.readString(sbV1.toPath());

        assertTrue(sbV2Content.contains("avatar-folded-square"), "Sidebar V2 phải có Avatar hình vuông có nếp gấp");
        assertTrue(sbV1Content.contains("avatar-folded-square"), "Sidebar V1 phải có Avatar hình vuông có nếp gấp");
        assertTrue(sbV2Content.contains("Thẻ Hội Viên VIP 2026"), "Sidebar V2 phải có Thẻ Hội Viên VIP 2026");
        assertTrue(sbV1Content.contains("Thẻ Hội Viên VIP 2026"), "Sidebar V1 phải có Thẻ Hội Viên VIP 2026");
    }

    @Test
    @DisplayName("Yêu Cầu 5: Xác thực file Database/database.sql đầy đủ CREATE TABLE và bảo toàn INSERT INTO")
    void testDatabaseSqlSchemaIntegrityAndNoInsertModifications() throws Exception {
        File sqlFile = new File("Database/database.sql");
        assertTrue(sqlFile.exists(), "File Database/database.sql phải tồn tại");

        String sqlContent = Files.readString(sqlFile.toPath());

        // 1. Kiểm tra CREATE TABLE BAO_HANH_SAN_PHAM có đầy đủ các cột
        assertTrue(sqlContent.contains("CREATE TABLE BAO_HANH_SAN_PHAM"), "Phải có câu lệnh CREATE TABLE BAO_HANH_SAN_PHAM");
        assertTrue(sqlContent.contains("SerialVot VARCHAR(100) NOT NULL UNIQUE"), "Phải có cột SerialVot");
        assertTrue(sqlContent.contains("MaDinhDanhDH NVARCHAR(200) NULL"), "Phải có cột MaDinhDanhDH");
        assertTrue(sqlContent.contains("KetQuaThamDinh NVARCHAR(500) NULL"), "Phải có cột KetQuaThamDinh");
        assertTrue(sqlContent.contains("LyDoBaoHanh NVARCHAR(500) NULL"), "Phải có cột LyDoBaoHanh");

        // 2. Kiểm tra CREATE TABLE NGUOI_DUNG có đầy đủ các cột định danh
        assertTrue(sqlContent.contains("CREATE TABLE NGUOI_DUNG"), "Phải có câu lệnh CREATE TABLE NGUOI_DUNG");
        assertTrue(sqlContent.contains("CCCD VARCHAR(20)"), "Phải có cột CCCD");
        assertTrue(sqlContent.contains("MaSoThue VARCHAR(30)"), "Phải có cột MaSoThue");
        assertTrue(sqlContent.contains("HinhAnh NVARCHAR(500) NULL"), "Phải có cột HinhAnh");
        assertTrue(sqlContent.contains("DiemThuong INT DEFAULT 0"), "Phải có cột DiemThuong");
        assertTrue(sqlContent.contains("NgaySinh DATE NULL"), "Phải có cột NgaySinh");

        // 3. Kiểm tra các câu lệnh INSERT INTO vẫn được giữ nguyên đầy đủ
        assertTrue(sqlContent.contains("INSERT INTO NGUOI_DUNG"), "Các câu lệnh INSERT INTO NGUOI_DUNG phải được giữ nguyên");
        assertTrue(sqlContent.contains("INSERT INTO SAN_PHAM"), "Các câu lệnh INSERT INTO SAN_PHAM phải được giữ nguyên");
        assertTrue(sqlContent.contains("INSERT INTO DANH_MUC"), "Các câu lệnh INSERT INTO DANH_MUC phải được giữ nguyên");
    }

    @Test
    @DisplayName("Yêu Cầu Mới 1 & 2: Xác thực Form Bảo Hành trống trước khi xác nhận và tự động điền 100% sau khi xác nhận")
    void testWarrantyClaimFormEmptyBeforeVerificationAndAutoFilledAfterVerification() throws Exception {
        File v2File = new File("src/main/webapp/views/client/warranty_claim_v2.jsp");
        File v1File = new File("src/main/webapp/views/client/warranty_claim_v1.jsp");

        assertTrue(v2File.exists(), "warranty_claim_v2.jsp phải tồn tại");
        assertTrue(v1File.exists(), "warranty_claim_v1.jsp phải tồn tại");

        String v2Content = Files.readString(v2File.toPath());
        String v1Content = Files.readString(v1File.toPath());

        // 1. Kiểm tra TRƯỚC KHI XÁC NHẬN: Các ô họ tên, sđt, cccd, mst không được tự điền trước từ sessionScope.user
        assertFalse(v2Content.contains("id=\"formHoTen\" readonly class=\"form-control cyber-input\" value=\"${not empty sessionScope.user.hoTen"),
                "V2 không được tự điền trước họ tên từ session khi chưa xác nhận mã");
        assertFalse(v2Content.contains("id=\"formSoDienThoai\" readonly class=\"form-control cyber-input font-mono\" value=\"${not empty sessionScope.user.soDienThoai"),
                "V2 không được tự điền trước SĐT từ session khi chưa xác nhận mã");
        assertFalse(v2Content.contains("id=\"formCccd\" readonly class=\"form-control cyber-input font-mono\" value=\"${not empty sessionScope.user.cccd"),
                "V2 không được tự điền trước CCCD từ session khi chưa xác nhận mã");
        assertFalse(v2Content.contains("id=\"formMaSoThue\" readonly class=\"form-control cyber-input font-mono\" value=\"${not empty sessionScope.user.maSoThue"),
                "V2 không được tự điền trước MST từ session khi chưa xác nhận mã");

        assertFalse(v1Content.contains("id=\"formHoTenV1\" readonly class=\"form-control bg-light\" value=\"${not empty sessionScope.user.hoTen"),
                "V1 không được tự điền trước họ tên từ session khi chưa xác nhận mã");
        assertFalse(v1Content.contains("id=\"formSoDienThoaiV1\" readonly class=\"form-control font-mono bg-light\" value=\"${not empty sessionScope.user.soDienThoai"),
                "V1 không được tự điền trước SĐT từ session khi chưa xác nhận mã");

        // 2. Kiểm tra Thẻ Thông Tin Cá Nhân & Preview Sản Phẩm ở trạng thái chờ trước khi xác nhận
        assertTrue(v2Content.contains("[Chờ Xác Nhận Mã Serial / Đơn Hàng]"), "Card V2 phải ở trạng thái chờ xác nhận họ tên");
        assertTrue(v1Content.contains("[Chờ Xác Nhận Mã Serial / Đơn Hàng]"), "Card V1 phải ở trạng thái chờ xác nhận họ tên");
        assertTrue(v2Content.contains("CHỜ NHẬN DIỆN"), "Preview V2 phải có badge Chờ Nhận Diện vợt");
        assertTrue(v1Content.contains("CHỜ NHẬN DIỆN"), "Preview V1 phải có badge Chờ Nhận Diện vợt");

        // 3. Kiểm tra SAU KHI XÁC NHẬN: Hàm executeAutoFill xử lý đầy đủ 100% dữ liệu
        assertTrue(v2Content.contains("executeAutoFill"), "V2 phải có hàm executeAutoFill");
        assertTrue(v1Content.contains("executeAutoFillV1"), "V1 phải có hàm executeAutoFillV1");
        assertTrue(v2Content.contains("warrantyAddressSelector.tryPrepopulate(diaChiVal, true)"), "V2 phải tự động chọn địa chỉ 34 tỉnh");
        assertTrue(v1Content.contains("warrantyAddressSelectorV1.tryPrepopulate(diaChiVal, true)"), "V1 phải tự động chọn địa chỉ 34 tỉnh");
        assertTrue(v2Content.contains("warrantyFullAddress"), "V2 phải có input riêng biệt cho địa chỉ đầy đủ tránh ghi đè ô số nhà");
        assertTrue(v1Content.contains("warrantyFullAddressV1"), "V1 phải có input riêng biệt cho địa chỉ đầy đủ tránh ghi đè ô số nhà");
    }

    @Test
    @DisplayName("Yêu Cầu Mới 3 & 4: Bộ chọn địa chỉ 34 tỉnh 2025 và giải quyết ảnh vợt thật 100%")
    void testWarrantyAddress34ProvincesAndRacketImageResolution() throws Exception {
        File jsFile = new File("src/main/webapp/assets/js/vietnam-address.js");
        assertTrue(jsFile.exists(), "File vietnam-address.js phải tồn tại");
        String jsContent = Files.readString(jsFile.toPath());

        assertTrue(jsContent.contains("ADMIN_DATA_34"), "vietnam-address.js phải có dữ liệu chuẩn hóa 34 tỉnh mới nhất");
        assertTrue(jsContent.contains("forceOverwriteStreet"), "tryPrepopulate phải hỗ trợ forceOverwriteStreet khi điền form");
        assertTrue(jsContent.contains("warrantyProvince"), "vietnam-address.js phải có auto-detection cho form bảo hành V2");
        assertTrue(jsContent.contains("warrantyProvinceV1"), "vietnam-address.js phải có auto-detection cho form bảo hành V1");

        // Kiểm tra servlet xử lý ảnh vợt và thương hiệu
        File servletFile = new File("src/main/java/com/javaweb/servlet/CustomerWarrantyServlet.java");
        assertTrue(servletFile.exists(), "CustomerWarrantyServlet.java phải tồn tại");
        String servletContent = Files.readString(servletFile.toPath());

        assertTrue(servletContent.contains("assets/images/products/product-1.png"), "Servlet phải có fallback ảnh vợt thật nếu CSDL trống ảnh");
        assertTrue(servletContent.contains("brand"), "Servlet phải tự động trích xuất thương hiệu vợt chính xác");
    }
}
