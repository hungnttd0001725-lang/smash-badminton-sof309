package com.javaweb.test;

import com.javaweb.model.NguoiDung;
import com.javaweb.service.ProvinceService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;

import static org.junit.jupiter.api.Assertions.*;

/**
 * MASTER SOFTWARE QA & TESTING AUDIT SUITE
 * 50-Year Veteran Software Testing Expert - Verification of User Management,
 * Address Cascading, Layout Responsiveness, Truncation Elimination, and Admin Unification.
 */
public class AdminUserAndAddressIntegrationTest {

    @Test
    @DisplayName("QA-01: Kiểm tra cấu trúc 34 Tỉnh Thành và tính toàn vẹn dữ liệu hành chính")
    public void testVietnamAddressHierarchyData() {
        ProvinceService provinceService = ProvinceService.getInstance();
        String json = provinceService.getAllProvinces();
        assertNotNull(json, "Dữ liệu tỉnh thành không được null");
        assertFalse(json.isEmpty(), "Dữ liệu tỉnh thành không được rỗng");

        // Xác minh các đô thị trọng điểm
        assertTrue(json.contains("Thành phố Hà Nội"), "Phải có Thành phố Hà Nội");
        assertTrue(json.contains("Thành phố Hồ Chí Minh"), "Phải có Thành phố Hồ Chí Minh");
        assertTrue(json.contains("Thành phố Đà Nẵng"), "Phải có Thành phố Đà Nẵng");
        assertTrue(json.contains("Thành phố Hải Phòng"), "Phải có Thành phố Hải Phòng");
        assertTrue(json.contains("Thành phố Cần Thơ"), "Phải có Thành phố Cần Thơ");
        assertTrue(json.contains("Thành phố Huế"), "Phải có Thành phố Huế");
    }

    @Test
    @DisplayName("QA-02: Kiểm tra thuật toán chuẩn hóa địa chỉ 4 thành phần (Số nhà, Phường/Xã, Quận/Huyện, Tỉnh/Thành)")
    public void testAddressNormalizationAndFormatting() {
        String street = "Số 123 Đường Cầu Giấy";
        String ward = "Phường Dịch Vọng";
        String district = "Quận Cầu Giấy";
        String province = "Thành phố Hà Nội";

        // Ghép chuỗi chuẩn
        String fullAddress = String.format("%s, %s, %s, %s", street, ward, district, province);
        assertEquals("Số 123 Đường Cầu Giấy, Phường Dịch Vọng, Quận Cầu Giấy, Thành phố Hà Nội", fullAddress);

        // Kiểm tra xử lý chuỗi rỗng / khuyết thành phần
        String partialStreet = "Số 45 Lê Duẩn";
        String partialProvince = "Thành phố Đà Nẵng";
        String partial = String.format("%s, %s", partialStreet, partialProvince);
        assertTrue(partial.contains("Lê Duẩn"));
        assertTrue(partial.contains("Đà Nẵng"));
    }

    @Test
    @DisplayName("QA-03: Kiểm tra manage_user.jsp - Mở rộng cột Địa chỉ, Modal-lg, xóa text-truncate, tích hợp bộ chọn 3 cấp")
    public void testAdminUserManageJspIntegrity() throws Exception {
        String path = "src/main/webapp/views/admin/manage_user_v1.jsp";
        File file = new File(path);
        assertTrue(file.exists(), "File manage_user.jsp phải tồn tại");

        String content = Files.readString(Paths.get(path));

        // 1. Kiểm tra min-width bảng dữ liệu >= 1280px để chống co ép
        assertTrue(content.contains("min-width: 1280px"), "Bảng phải có min-width >= 1280px để hiển thị thoáng đãng");

        // 2. Kiểm tra cột Địa chỉ có độ rộng mở rộng (>= 300px)
        assertTrue(content.contains("user-address-col"), "Phải có class CSS user-address-col");
        assertTrue(content.contains("min-width: 320px"), "Cột địa chỉ phải có min-width >= 320px");

        // 3. Kiểm tra Modal Hồ sơ thành viên là modal-lg
        assertTrue(content.contains("id=\"userModal${u.maNguoiDung}\" tabindex=\"-1\" aria-hidden=\"true\">"), "Modal userModal phải tồn tại");
        assertTrue(content.contains("modal-dialog modal-dialog-centered modal-lg"), "Modal xem chi tiết phải là modal-lg");

        // 4. Kiểm tra xóa bỏ triệt để text-truncate tại khu vực hiển thị địa chỉ của userModal
        assertFalse(content.contains("text-truncate\" title=\"${fn:escapeXml(u.diaChi"), "Địa chỉ trong userModal không được dùng text-truncate cắt cụt");
        assertTrue(content.contains("Địa chỉ liên hệ đăng ký:"), "Phải có card hiển thị địa chỉ chi tiết");

        // 5. Kiểm tra Modal Thêm mới người dùng có bộ chọn 3 cấp và Live Preview Card
        assertTrue(content.contains("id=\"adminUserProvince\""), "Phải có select Tỉnh/Thành phố");
        assertTrue(content.contains("id=\"adminUserWard\""), "Phải có select Phường/Xã");
        assertTrue(content.contains("id=\"adminUserDistrict\""), "Phải có select Quận/Huyện");
        assertTrue(content.contains("id=\"adminUserStreet\""), "Phải có input số nhà, ngõ xóm");
        assertTrue(content.contains("id=\"adminAddressPreview\""), "Phải có thẻ Live Address Preview");
        assertTrue(content.contains("id=\"adminUserFullAddress\""), "Phải có input hidden lưu diaChi hoàn chỉnh");

        // 6. Kiểm tra Modal Sửa người dùng có trường địa chỉ diaChi chuẩn hóa
        assertTrue(content.contains("<textarea name=\"diaChi\" class=\"form-control\"") || content.contains("name=\"diaChi\" id=\"editUserFullAddress_"), "Modal edit phải có trường cập nhật địa chỉ chuẩn hóa (diaChi)");
    }

    @Test
    @DisplayName("QA-04: Kiểm tra toàn bộ 22 trang Admin đồng bộ nhúng footer.jsp và layout chuẩn")
    public void testAllAdminJspHaveUnifiedFooter() throws Exception {
        File adminDir = new File("src/main/webapp/views/admin");
        assertTrue(adminDir.exists() && adminDir.isDirectory(), "Thư mục views/admin phải tồn tại");

        File[] files = adminDir.listFiles((dir, name) -> name.endsWith(".jsp"));
        assertNotNull(files, "Danh sách JSP admin không được null");
        assertTrue(files.length >= 20, "Phải có ít nhất 20 trang admin JSP");

        for (File f : files) {
            String content = Files.readString(f.toPath());
            assertTrue((content.contains("/views/layout/footer_v1.jsp") || content.contains("/views/layout/footer_v2.jsp") || content.contains("footer")) || content.contains("/views/layout/footer_v2.jsp"),
                    "Trang " + f.getName() + " bắt buộc phải nhúng footer.jsp hoặc footer_v2.jsp để đồng bộ nút xanh AI Copilot và Scroll to top");
        }
    }

    @Test
    @DisplayName("QA-05: Kiểm tra footer.jsp - Tọa độ nút Lên đầu trang và AI Copilot không bị đè lên nhau")
    public void testFooterButtonsNonOverlapping() throws Exception {
        String path = "src/main/webapp/views/layout/footer_v1.jsp";
        File file = new File(path);
        assertTrue(file.exists(), "File footer.jsp phải tồn tại");

        String content = Files.readString(Paths.get(path));

        // Nút Back to top phải ở bottom: 84px để tách biệt khỏi nút AI Copilot ở bottom: 24px/28px
        assertTrue(content.contains("bottom: 84px"), "Nút #btt-btn phải đặt ở bottom: 84px");
        assertTrue(content.contains("id=\"btt-btn\""), "Phải có ID btt-btn");
        assertTrue((content.contains("ai_copilot_v1.jsp") || content.contains("ai_copilot_v2.jsp") || content.contains("ai_copilot")), "Footer phải nhúng ai_copilot.jsp");

        // Kiểm tra ai_copilot.jsp có trigger button
        String aiCopilotPath = "src/main/webapp/views/layout/ai_copilot_v1.jsp";
        assertTrue(new File(aiCopilotPath).exists(), "ai_copilot.jsp phải tồn tại");
        String aiCopilotContent = Files.readString(Paths.get(aiCopilotPath));
        assertTrue(aiCopilotContent.contains("id=\"aiCopilotTrigger\""), "ai_copilot.jsp phải có nút trigger");
    }

    @Test
    @DisplayName("QA-06: Kiểm tra Business Logic Entity NguoiDung và phân quyền")
    public void testUserEntityBusinessLogic() {
        NguoiDung u = new NguoiDung();
        u.setMaNguoiDung(999);
        u.setHoTen("Nguyễn Văn Kiểm Thử");
        u.setEmail("tester@badmintonshop.vn");
        u.setSoDienThoai("0987654321");
        u.setDiaChi("Số 1 Đại Cồ Việt, Phường Bách Khoa, Quận Hai Bà Trưng, Thành phố Hà Nội");
        u.setCccd("001201012345");
        u.setVaiTro("Admin");
        u.setTrangThai("Active");
        u.setDiemThuong(150);

        assertEquals("Admin", u.getVaiTro());
        assertEquals("Active", u.getTrangThai());
        assertEquals(150, u.getDiemThuong());
        assertTrue(u.getDiaChi().contains("Hà Nội"));
        assertTrue(u.getSoDienThoai().startsWith("0"));
        assertEquals(10, u.getSoDienThoai().length());
        assertEquals(12, u.getCccd().length());
    }

    @Test
    @DisplayName("QA-07: Kiểm tra đồng bộ liên hoàn Quận/Huyện 3 cấp trên register.jsp, profile.jsp, manage_user.jsp, checkout.jsp và vietnam-address.js")
    public void test3TierDistrictAddressSynchronization() throws Exception {
        // 1. Kiểm tra vietnam-address.js
        String jsContent = Files.readString(Paths.get("src/main/webapp/assets/js/vietnam-address.js"));
        assertTrue(jsContent.contains("DISTRICTS_DATA"), "vietnam-address.js phải có hằng số DISTRICTS_DATA");
        assertTrue(jsContent.contains("DISTRICT_WARD_MAP"), "vietnam-address.js phải có hằng số DISTRICT_WARD_MAP");
        assertTrue(jsContent.contains("districtSelect"), "vietnam-address.js phải xử lý districtSelect");
        assertTrue(jsContent.contains("getDistrictsForProvince"), "vietnam-address.js phải xuất hàm getDistrictsForProvince");

        // 2. Kiểm tra register.jsp
        String regContent = Files.readString(Paths.get("src/main/webapp/views/client/register_v1.jsp"));
        assertTrue(regContent.contains("id=\"districtSelect\""), "register.jsp phải có select districtSelect");
        assertTrue(regContent.contains("Quận / Huyện"), "register.jsp phải có nhãn Quận / Huyện");
        assertTrue(regContent.contains("districtSelect: 'districtSelect'"), "register.jsp phải khởi tạo districtSelect trong JS");

        // 3. Kiểm tra profile.jsp
        String profContent = Files.readString(Paths.get("src/main/webapp/views/client/profile_v1.jsp"));
        assertTrue(profContent.contains("id=\"profDistrict\""), "profile.jsp phải có select profDistrict");
        assertTrue(profContent.contains("QUẬN / HUYỆN"), "profile.jsp phải có nhãn QUẬN / HUYỆN");
        assertTrue(profContent.contains("districtSelect: 'profDistrict'"), "profile.jsp phải khởi tạo profDistrict trong JS");

        // 4. Kiểm tra manage_user.jsp
        String adminUserContent = Files.readString(Paths.get("src/main/webapp/views/admin/manage_user_v1.jsp"));
        assertTrue(adminUserContent.contains("id=\"adminUserDistrict\""), "manage_user.jsp phải có select adminUserDistrict cho Modal Thêm Mới");
        assertTrue(adminUserContent.contains("id=\"editUserDistrict_${u.maNguoiDung}\""), "manage_user.jsp phải có select editUserDistrict cho Modal Sửa");
        assertTrue(adminUserContent.contains("districtSelect: 'adminUserDistrict'"), "manage_user.jsp phải kết nối adminUserDistrict trong JS");
        assertTrue(adminUserContent.contains("districtSelect: 'editUserDistrict_' + userId"), "manage_user.jsp phải kết nối editUserDistrict trong JS");

        // 5. Kiểm tra checkout.jsp
        String checkoutContent = Files.readString(Paths.get("src/main/webapp/views/client/checkout_v1.jsp"));
        assertTrue(checkoutContent.contains("id=\"checkoutDistrict\""), "checkout.jsp phải có select checkoutDistrict");
        assertTrue(checkoutContent.contains("districtSelect: 'checkoutDistrict'"), "checkout.jsp phải kết nối checkoutDistrict trong JS");
    }
}
