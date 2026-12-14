package com.javaweb.test;

import com.javaweb.service.ProvinceService;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

import static org.junit.jupiter.api.Assertions.*;

/**
 * BỘ KIỂM THỬ ĐỐI CHIẾU 100% DỮ LIỆU ĐỊA GIỚI HÀNH CHÍNH VIỆT NAM (HIỆU LỰC 01/07/2025)
 * Căn cứ:
 * - Nghị quyết số 202/2025/QH15 của Quốc hội.
 * - Quyết định số 19/2025/QĐ-TTg của Thủ tướng Chính phủ.
 * - Nghị quyết số 1659/NQ-UBTVQH15 của Ủy ban Thường vụ Quốc hội.
 */
public class VietnamAdministrativeUnits2025Test {

    private static ProvinceService provinceService;

    @BeforeAll
    public static void setUp() {
        provinceService = ProvinceService.getInstance();
    }

    @Test
    @DisplayName("TC-01: Kiểm tra đủ 34 Đơn vị hành chính cấp Tỉnh (28 Tỉnh + 6 Thành phố)")
    public void test34ProvincesCountAndMajorCities() {
        List<ProvinceService.Province> provinces = provinceService.getAllProvincesList();
        assertEquals(34, provinces.size(), "Cả nước phải có chính xác 34 đơn vị hành chính cấp tỉnh!");

        Set<String> provinceNames = provinces.stream()
                .map(ProvinceService.Province::getName)
                .collect(Collectors.toSet());

        // 6 Thành phố trực thuộc Trung ương
        assertTrue(provinceNames.contains("Thành phố Hà Nội"), "Phải có Thành phố Hà Nội");
        assertTrue(provinceNames.contains("Thành phố Hồ Chí Minh"), "Phải có Thành phố Hồ Chí Minh");
        assertTrue(provinceNames.contains("Thành phố Hải Phòng"), "Phải có Thành phố Hải Phòng");
        assertTrue(provinceNames.contains("Thành phố Đà Nẵng"), "Phải có Thành phố Đà Nẵng");
        assertTrue(provinceNames.contains("Thành phố Cần Thơ"), "Phải có Thành phố Cần Thơ");
        assertTrue(provinceNames.contains("Thành phố Huế"), "Phải có Thành phố Huế");

        // 9 Tỉnh không sáp nhập
        assertTrue(provinceNames.contains("Tỉnh Cao Bằng"), "Phải có Tỉnh Cao Bằng");
        assertTrue(provinceNames.contains("Tỉnh Điện Biên"), "Phải có Tỉnh Điện Biên");
        assertTrue(provinceNames.contains("Tỉnh Lai Châu"), "Phải có Tỉnh Lai Châu");
        assertTrue(provinceNames.contains("Tỉnh Lạng Sơn"), "Phải có Tỉnh Lạng Sơn");
        assertTrue(provinceNames.contains("Tỉnh Sơn La"), "Phải có Tỉnh Sơn La");
        assertTrue(provinceNames.contains("Tỉnh Quảng Ninh"), "Phải có Tỉnh Quảng Ninh");
        assertTrue(provinceNames.contains("Tỉnh Thanh Hóa"), "Phải có Tỉnh Thanh Hóa");
        assertTrue(provinceNames.contains("Tỉnh Nghệ An"), "Phải có Tỉnh Nghệ An");
        assertTrue(provinceNames.contains("Tỉnh Hà Tĩnh"), "Phải có Tỉnh Hà Tĩnh");

        // 19 Tỉnh hình thành sau sáp nhập
        assertTrue(provinceNames.contains("Tỉnh Tuyên Quang"), "Phải có Tỉnh Tuyên Quang");
        assertTrue(provinceNames.contains("Tỉnh Lào Cai"), "Phải có Tỉnh Lào Cai");
        assertTrue(provinceNames.contains("Tỉnh Thái Nguyên"), "Phải có Tỉnh Thái Nguyên");
        assertTrue(provinceNames.contains("Tỉnh Phú Thọ"), "Phải có Tỉnh Phú Thọ");
        assertTrue(provinceNames.contains("Tỉnh Bắc Ninh"), "Phải có Tỉnh Bắc Ninh");
        assertTrue(provinceNames.contains("Tỉnh Hưng Yên"), "Phải có Tỉnh Hưng Yên");
        assertTrue(provinceNames.contains("Tỉnh Ninh Bình"), "Phải có Tỉnh Ninh Bình");
        assertTrue(provinceNames.contains("Tỉnh Quảng Trị"), "Phải có Tỉnh Quảng Trị");
        assertTrue(provinceNames.contains("Tỉnh Quảng Ngãi"), "Phải có Tỉnh Quảng Ngãi");
        assertTrue(provinceNames.contains("Tỉnh Gia Lai"), "Phải có Tỉnh Gia Lai");
        assertTrue(provinceNames.contains("Tỉnh Đắk Lắk"), "Phải có Tỉnh Đắk Lắk");
        assertTrue(provinceNames.contains("Tỉnh Khánh Hòa"), "Phải có Tỉnh Khánh Hòa");
        assertTrue(provinceNames.contains("Tỉnh Lâm Đồng"), "Phải có Tỉnh Lâm Đồng");
        assertTrue(provinceNames.contains("Tỉnh Đồng Nai"), "Phải có Tỉnh Đồng Nai");
        assertTrue(provinceNames.contains("Tỉnh Tây Ninh"), "Phải có Tỉnh Tây Ninh");
        assertTrue(provinceNames.contains("Tỉnh Đồng Tháp"), "Phải có Tỉnh Đồng Tháp");
        assertTrue(provinceNames.contains("Tỉnh Vĩnh Long"), "Phải có Tỉnh Vĩnh Long");
        assertTrue(provinceNames.contains("Tỉnh An Giang"), "Phải có Tỉnh An Giang");
        assertTrue(provinceNames.contains("Tỉnh Cà Mau"), "Phải có Tỉnh Cà Mau");
    }

    @Test
    @DisplayName("TC-02: Kiểm tra đầy đủ 3.321 đơn vị hành chính cấp xã (687 phường, 2.621 xã, 13 đặc khu)")
    public void test3321WardsCountAndBreakdown() {
        int totalWards = provinceService.getTotalWards();
        assertEquals(3321, totalWards, "Tổng số đơn vị hành chính cấp xã phải là chính xác 3.321!");

        int phuongCount = 0;
        int xaCount = 0;
        int dacKhuCount = 0;

        for (ProvinceService.Province p : provinceService.getAllProvincesList()) {
            for (ProvinceService.Ward w : p.getWards()) {
                String name = w.getName().toLowerCase();
                if (name.startsWith("phường")) {
                    phuongCount++;
                } else if (name.startsWith("xã")) {
                    xaCount++;
                } else if (name.contains("đặc khu") || name.contains("hoàng sa") || name.contains("trường sa")) {
                    dacKhuCount++;
                }
            }
        }

        assertEquals(687, phuongCount, "Số phường toàn quốc phải là 687!");
        assertEquals(2621, xaCount, "Số xã toàn quốc phải là 2.621!");
        assertEquals(13, dacKhuCount, "Số đặc khu toàn quốc phải là 13!");
        assertEquals(3321, phuongCount + xaCount + dacKhuCount, "Tổng số 3 loại hình phải đúng 3.321 đơn vị!");
    }

    @Test
    @DisplayName("TC-03: Kiểm tra riêng TP. Đà Nẵng: Đúng 94 đơn vị cấp xã (23 phường, 70 xã, 1 đặc khu Hoàng Sa)")
    public void testDaNang94UnitsExactMatch() {
        ProvinceService.Province daNang = provinceService.findProvince("48");
        assertNotNull(daNang, "Phải tìm thấy Đà Nẵng với mã 48");
        assertEquals("Thành phố Đà Nẵng", daNang.getName());

        List<ProvinceService.Ward> dnWards = daNang.getWards();
        assertEquals(94, dnWards.size(), "TP. Đà Nẵng mới phải có chính xác 94 đơn vị cấp xã!");

        long phuongCount = dnWards.stream().filter(w -> w.getName().startsWith("Phường")).count();
        long xaCount = dnWards.stream().filter(w -> w.getName().startsWith("Xã")).count();
        long dacKhuCount = dnWards.stream().filter(w -> w.getName().contains("Đặc khu") || w.getName().contains("Hoàng Sa")).count();

        assertEquals(23, phuongCount, "Đà Nẵng phải có chính xác 23 phường!");
        assertEquals(70, xaCount, "Đà Nẵng phải có chính xác 70 xã!");
        assertEquals(1, dacKhuCount, "Đà Nẵng phải có chính xác 1 đặc khu Hoàng Sa!");

        Set<String> dnWardNames = dnWards.stream().map(ProvinceService.Ward::getName).collect(Collectors.toSet());

        // Kiểm tra 23 phường hình thành sau sắp xếp
        String[] expectedPhuong = {
            "Phường Hải Châu", "Phường Hòa Cường", "Phường Thanh Khê", "Phường An Khê", "Phường An Hải",
            "Phường Sơn Trà", "Phường Ngũ Hành Sơn", "Phường Hòa Khánh", "Phường Hải Vân", "Phường Liên Chiểu",
            "Phường Cẩm Lệ", "Phường Hòa Xuân", "Phường Tam Kỳ", "Phường Quảng Phú", "Phường Hương Trà",
            "Phường Bàn Thạch", "Phường Điện Bàn", "Phường Điện Bàn Đông", "Phường An Thắng", "Phường Điện Bàn Bắc",
            "Phường Hội An", "Phường Hội An Đông", "Phường Hội An Tây"
        };
        for (String p : expectedPhuong) {
            assertTrue(dnWardNames.contains(p), "Đà Nẵng phải có " + p);
        }

        // Kiểm tra 2 xã không thực hiện sắp xếp
        assertTrue(dnWardNames.contains("Xã Tam Hải"), "Đà Nẵng phải có Xã Tam Hải (giữ nguyên)");
        assertTrue(dnWardNames.contains("Xã Tân Hiệp"), "Đà Nẵng phải có Xã Tân Hiệp (giữ nguyên)");

        // Kiểm tra đặc khu Hoàng Sa
        assertTrue(dnWardNames.stream().anyMatch(n -> n.contains("Hoàng Sa")), "Đà Nẵng phải có Đặc khu Hoàng Sa");
    }

    @Test
    @DisplayName("TC-04: Server-side validation - Kiểm tra tính hợp lệ của Tỉnh và Xã/Phường")
    public void testServerSideValidation() {
        // Hợp lệ
        assertTrue(provinceService.isValidProvince("Thành phố Hà Nội"));
        assertTrue(provinceService.isValidProvince("Thành phố Đà Nẵng"));
        assertTrue(provinceService.isValidProvince("Tỉnh Quảng Ninh"));
        assertTrue(provinceService.isValidProvince("48")); // tra theo mã
        assertTrue(provinceService.isValidProvince("01"));

        // Hợp lệ phường trực thuộc tỉnh
        assertTrue(provinceService.isValidWard("Thành phố Đà Nẵng", "Phường Hải Châu"));
        assertTrue(provinceService.isValidWard("48", "Phường Hải Vân"));
        assertTrue(provinceService.isValidWard("48", "Xã Tam Hải"));
        assertTrue(provinceService.isValidWard("Thành phố Hà Nội", "Phường Ba Đình"));

        // Không hợp lệ: Tỉnh không tồn tại
        assertFalse(provinceService.isValidProvince("Tỉnh Cũ Đã Sáp Nhập 123"));
        assertFalse(provinceService.isValidProvince(""));
        assertFalse(provinceService.isValidProvince(null));

        // Không hợp lệ: Phường không thuộc tỉnh đó
        assertFalse(provinceService.isValidWard("Thành phố Hà Nội", "Phường Hải Châu")); // Hải Châu ở Đà Nẵng
        assertFalse(provinceService.isValidWard("Thành phố Đà Nẵng", "Phường Hàng Buồm")); // Hàng Buồm ở Hà Nội
        assertFalse(provinceService.isValidWard("Thành phố Đà Nẵng", "Phường Ảo Không Tồn Tại"));
    }

    @Test
    @DisplayName("TC-05: Chuẩn hóa địa chỉ 2 cấp hiện hành và bảo toàn snapshot lịch sử")
    public void testStandardizeAddressAndHistoricalSnapshot() {
        // 1. Chuẩn hóa địa chỉ 2 cấp mới (Số nhà, Phường/Xã/Đặc khu, Tỉnh/Thành phố)
        String standardized = provinceService.standardizeAddress(
                "498/6 Nguyễn Tri Phương",
                "Phường Hải Châu",
                "Thành phố Đà Nẵng"
        );
        assertEquals("498/6 Nguyễn Tri Phương, Phường Hải Châu, Thành phố Đà Nẵng", standardized);

        // 2. Bảo toàn chuỗi snapshot lịch sử có Quận/Huyện cũ
        String historicalWithDistrict = provinceService.formatAddressWithHistoricalSupport(
                "123 Lê Lợi",
                "Phường Thạch Thang",
                "Quận Hải Châu",
                "Thành phố Đà Nẵng"
        );
        assertEquals("123 Lê Lợi, Phường Thạch Thang, Quận Hải Châu, Thành phố Đà Nẵng", historicalWithDistrict);

        // 3. Xử lý boundary: thiếu số nhà
        String noStreet = provinceService.standardizeAddress(
                "",
                "Phường Hội An",
                "Thành phố Đà Nẵng"
        );
        assertEquals("Phường Hội An, Thành phố Đà Nẵng", noStreet);
    }
}
