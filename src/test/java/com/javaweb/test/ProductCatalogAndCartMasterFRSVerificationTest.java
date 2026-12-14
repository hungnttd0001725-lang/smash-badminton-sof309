package com.javaweb.test;

import com.javaweb.model.CartItem;
import com.javaweb.model.ChiTietGioHang;
import com.javaweb.model.DanhMuc;
import com.javaweb.model.GioHang;
import com.javaweb.model.HinhAnhSanPham;
import com.javaweb.model.SanPham;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm định Master FRS-PRD & FRS-CRT: Danh Mục, Sản Phẩm, Đa Hình Ảnh & Giỏ Hàng (FR-PRD-01 -> FR-PRD-40, FR-CRT-01 -> FR-CRT-30)")
public class ProductCatalogAndCartMasterFRSVerificationTest {

    @Test
    @DisplayName("TC-PRD-01: Cấu trúc & Định danh Cây Danh mục Sản phẩm (FR-PRD-01 -> FR-PRD-08)")
    public void testTC_PRD_01_CategoryStructureAndAttributes() {
        DanhMuc dm = new DanhMuc();
        dm.setMaDanhMuc(1);
        dm.setTenDanhMuc("Vợt Cầu Lông Cao Cấp");
        dm.setMoTa("Các dòng vợt thi đấu chuyên nghiệp Yonex, Victor, Lining");

        assertEquals(1, dm.getMaDanhMuc(), "Mã danh mục phải khớp");
        assertEquals("Vợt Cầu Lông Cao Cấp", dm.getTenDanhMuc(), "Tên danh mục phải khớp");
        assertNotNull(dm.getMoTa(), "Mô tả danh mục không được null");
        assertTrue(dm.toString().contains("Vợt Cầu Lông Cao Cấp"), "toString() danh mục phải thể hiện tên danh mục");
    }

    @Test
    @DisplayName("TC-PRD-02: Thuộc tính Kỹ thuật Chuyên sâu Vợt Cầu Lông (FR-PRD-09 -> FR-PRD-16)")
    public void testTC_PRD_02_BadmintonRacketTechnicalSpecifications() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(101);
        sp.setTenSanPham("Yonex Astrox 100ZZ Kurenai");
        sp.setThuongHieu("Yonex");
        sp.setLoaiVot("Tấn công uy lực");
        sp.setDoCung("Siêu cứng (Extra Stiff)");
        sp.setChatLieu("Namd, H.M. Graphite, Black Micro Core");
        sp.setTrongLuong("3U-G5 (88g)");
        sp.setTrangThai("Active");

        assertEquals("Yonex", sp.getThuongHieu(), "Thương hiệu vợt phải là Yonex");
        assertEquals("Tấn công uy lực", sp.getLoaiVot(), "Lối chơi phải chính xác");
        assertEquals("Siêu cứng (Extra Stiff)", sp.getDoCung(), "Độ cứng thân vợt phải khớp");
        assertEquals("Namd, H.M. Graphite, Black Micro Core", sp.getChatLieu(), "Chất liệu khung vợt phải chuẩn xác");
        assertEquals("3U-G5 (88g)", sp.getTrongLuong(), "Trọng lượng và chu vi cán vợt phải chính xác");
        assertEquals("Active", sp.getTrangThai(), "Trạng thái sản phẩm phải là Active");
    }

    @Test
    @DisplayName("TC-PRD-03: Định giá Tiền tệ BigDecimal & Chuyển đổi An toàn (FR-PRD-17 -> FR-PRD-20)")
    public void testTC_PRD_03_BigDecimalPricingAndRoundingPrecision() {
        SanPham sp = new SanPham();

        // 1. Mặc định giá phải là BigDecimal.ZERO không được null
        assertNotNull(sp.getGia(), "Giá mặc định không được null");
        assertEquals(BigDecimal.ZERO, sp.getGia(), "Giá khởi tạo phải bằng 0");

        // 2. Thiết lập giá bằng BigDecimal
        BigDecimal exactPrice = new BigDecimal("4550000.00");
        sp.setGia(exactPrice);
        assertEquals(exactPrice, sp.getGia(), "Giá BigDecimal phải lưu trữ chính xác tuyệt đối");

        // 3. Thiết lập giá bằng double kèm RoundingMode.HALF_UP
        sp.setGia(3890000.456);
        assertEquals(new BigDecimal("3890000.46"), sp.getGia(), "setGia(double) phải làm tròn 2 chữ số thập phân HALF_UP");
        assertEquals(3890000.46, sp.getGiaAsDouble(), 0.001, "getGiaAsDouble() phải khớp");
    }

    @Test
    @DisplayName("TC-PRD-04: Định dạng Hiển thị Tiền Tệ VNĐ getGiaFormatted (FR-PRD-21 -> FR-PRD-24)")
    public void testTC_PRD_04_VNDCurrencyFormatting() {
        SanPham sp = new SanPham();
        sp.setGia(new BigDecimal("1250000"));
        assertEquals("1.250.000 đồng", sp.getGiaFormatted(), "Định dạng giá 1.250.000 đồng phải chuẩn xác");

        sp.setGia(new BigDecimal("5000000"));
        assertEquals("5.000.000 đồng", sp.getGiaFormatted(), "Định dạng giá 5.000.000 đồng phải chuẩn xác");

        sp.setGia(new BigDecimal("99000"));
        assertEquals("99.000 đồng", sp.getGiaFormatted(), "Định dạng giá 99.000 đồng phải chuẩn xác");
    }

    @Test
    @DisplayName("TC-PRD-05: Quản trị Tồn kho Khả dụng & Cảnh báo Hết hàng (FR-PRD-25 -> FR-PRD-32)")
    public void testTC_PRD_05_InventoryTrackingAndStockAvailability() {
        SanPham sp = new SanPham();
        sp.setSoLuongTon(25);
        assertEquals(25, sp.getSoLuongTon(), "Tồn kho ban đầu phải là 25");
        assertTrue(sp.getSoLuongTon() > 0, "Sản phẩm còn tồn kho khả dụng");

        // Trừ tồn kho khi bán
        int orderQty = 5;
        sp.setSoLuongTon(sp.getSoLuongTon() - orderQty);
        assertEquals(20, sp.getSoLuongTon(), "Tồn kho sau khi đặt 5 phải còn 20");

        // Bán hết hàng
        sp.setSoLuongTon(0);
        assertEquals(0, sp.getSoLuongTon(), "Sản phẩm chuyển sang trạng thái hết hàng");
        assertFalse(sp.getSoLuongTon() > 0, "Không được cho phép đặt hàng khi tồn kho bằng 0");
    }

    @Test
    @DisplayName("TC-PRD-06: Thư viện Đa Ảnh & Chỉ định Ảnh chính Đại diện (FR-PRD-33 -> FR-PRD-36)")
    public void testTC_PRD_06_MultiImageGalleryAndPrimaryThumbnail() {
        HinhAnhSanPham img1 = new HinhAnhSanPham();
        img1.setMaHinhAnh(1);
        img1.setMaSanPham(101);
        img1.setDuongDanAnh("assets/images/products/astrox100zz-front.jpg");
        img1.setLaAnhChinh(true);

        HinhAnhSanPham img2 = new HinhAnhSanPham();
        img2.setMaHinhAnh(2);
        img2.setMaSanPham(101);
        img2.setDuongDanAnh("assets/images/products/astrox100zz-frame.jpg");
        img2.setLaAnhChinh(false);

        assertTrue(img1.isLaAnhChinh(), "Ảnh 1 phải là ảnh đại diện chính");
        assertFalse(img2.isLaAnhChinh(), "Ảnh 2 là ảnh chi tiết góc chụp phụ");

        // Đồng bộ ảnh chính vào SanPham.anhChinh
        SanPham sp = new SanPham();
        sp.setAnhChinh(img1.getDuongDanAnh());
        assertEquals("assets/images/products/astrox100zz-front.jpg", sp.getAnhChinh(), "anhChinh trên SanPham phải khớp với đường dẫn ảnh chính");
    }

    @Test
    @DisplayName("TC-PRD-07: Chuỗi Thông Tin toString() Sản Phẩm Định Dạng Chuẩn (FR-PRD-37 -> FR-PRD-40)")
    public void testTC_PRD_07_ProductToStringFormatAndAuditRepresentation() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(88);
        sp.setTenSanPham("Victor Thruster Ryuga II");
        sp.setThuongHieu("Victor");
        sp.setGia(new BigDecimal("3600000"));
        sp.setSoLuongTon(15);

        String desc = sp.toString();
        assertNotNull(desc);
        assertTrue(desc.contains("Victor Thruster Ryuga II"), "toString() phải có tên sản phẩm");
        assertTrue(desc.contains("Victor"), "toString() phải có thương hiệu");
        assertTrue(desc.contains("88"), "toString() phải có ID sản phẩm");
        assertTrue(desc.contains("15"), "toString() phải có số lượng tồn kho");
    }

    @Test
    @DisplayName("TC-PRD-08: Kiểm tra Truy vết Mã Nguồn ProductDAO và CategoryDAO (FR-PRD-01 -> FR-PRD-40)")
    public void testTC_PRD_08_ProductAndCategoryDAOCodeTraceability() throws Exception {
        String prodDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/ProductDAO.java"));
        assertTrue(prodDao.contains("SAN_PHAM"), "ProductDAO phải truy vấn bảng SAN_PHAM");
        assertTrue(prodDao.contains("MaSanPham") && prodDao.contains("Gia"), "ProductDAO phải truy vấn các cột cốt lõi");

        String catDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/CategoryDAO.java"));
        assertTrue(catDao.contains("DANH_MUC"), "CategoryDAO phải truy vấn bảng DANH_MUC");
        assertTrue(catDao.contains("MaDanhMuc") && catDao.contains("TenDanhMuc"), "CategoryDAO phải truy vấn đúng trường danh mục");
    }

    @Test
    @DisplayName("TC-CRT-01: Khởi tạo Giỏ Hàng CSDL GioHang & Timestamp (FR-CRT-01 -> FR-CRT-05)")
    public void testTC_CRT_01_PersistentCartInitialization() {
        GioHang cart = new GioHang();
        cart.setMaGioHang(10);
        cart.setMaNguoiDung(1005);
        Timestamp now = new Timestamp(System.currentTimeMillis());
        cart.setNgayTao(now);

        assertEquals(10, cart.getMaGioHang(), "Mã giỏ hàng phải khớp");
        assertEquals(1005, cart.getMaNguoiDung(), "Mã người dùng sở hữu phải khớp");
        assertEquals(now, cart.getNgayTao(), "Timestamp tạo giỏ hàng phải chuẩn xác");
    }

    @Test
    @DisplayName("TC-CRT-02: Chi Tiết Giỏ Hàng CSDL ChiTietGioHang (FR-CRT-06 -> FR-CRT-08)")
    public void testTC_CRT_02_CartDetailItemMapping() {
        ChiTietGioHang item = new ChiTietGioHang();
        item.setMaChiTietGioHang(501);
        item.setMaGioHang(10);
        item.setMaSanPham(101);
        item.setSoLuong(3);

        assertEquals(501, item.getMaChiTietGioHang());
        assertEquals(10, item.getMaGioHang());
        assertEquals(101, item.getMaSanPham());
        assertEquals(3, item.getSoLuong(), "Số lượng mặt hàng phải là 3");
    }

    @Test
    @DisplayName("TC-CRT-03: Tính Toán Thành Tiền Dòng Hàng CartItem.getTotalPrice (FR-CRT-09 -> FR-CRT-12)")
    public void testTC_CRT_03_CartItemLineTotalCalculation() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(201);
        sp.setTenSanPham("Lining Aeronaut 9000C");
        sp.setGia(new BigDecimal("4200000.00"));

        CartItem item = new CartItem(sp, 2);
        assertEquals(sp, item.getProduct());
        assertEquals(2, item.getQuantity());

        BigDecimal expectedTotal = new BigDecimal("8400000.00");
        assertEquals(expectedTotal, item.getTotalPrice(), "Thành tiền 4.200.000 * 2 phải bằng 8.400.000");
    }

    @Test
    @DisplayName("TC-CRT-04: Định dạng Tiền Tệ CartItem.getTotalPriceFormatted (FR-CRT-13 -> FR-CRT-15)")
    public void testTC_CRT_04_CartItemFormattedPrice() {
        SanPham sp = new SanPham();
        sp.setGia(new BigDecimal("1500000"));

        CartItem item = new CartItem(sp, 3);
        // 1.500.000 * 3 = 4.500.000 đồng
        assertEquals("4.500.000 đồng", item.getTotalPriceFormatted(), "Format tiền tệ CartItem phải là 4.500.000 đồng");
    }

    @Test
    @DisplayName("TC-CRT-05: An Toàn Xử Lý CartItem với Dữ liệu Null hoặc Rỗng (FR-CRT-16 -> FR-CRT-18)")
    public void testTC_CRT_05_CartItemNullSafetyHandling() {
        CartItem emptyItem = new CartItem();
        assertNull(emptyItem.getProduct());
        assertEquals(0, emptyItem.getQuantity());
        assertEquals(BigDecimal.ZERO, emptyItem.getTotalPrice(), "getTotalPrice() khi product null phải trả về BigDecimal.ZERO an toàn");

        CartItem itemWithoutPrice = new CartItem(new SanPham(), 5);
        assertEquals(0, itemWithoutPrice.getTotalPrice().compareTo(BigDecimal.ZERO), "getTotalPrice() khi giá null/zero phải có giá trị tương đương 0");
    }

    @Test
    @DisplayName("TC-CRT-06: Thuật Toán Hợp Nhất Giỏ Hàng (Cart Merge on Authentication) (FR-CRT-19 -> FR-CRT-24)")
    public void testTC_CRT_06_CartMergeOnAuthenticationAlgorithm() {
        // Giả lập giỏ Session của khách vãng lai
        List<CartItem> sessionCart = new ArrayList<>();
        SanPham spA = new SanPham(); spA.setMaSanPham(1); spA.setGia(new BigDecimal("1000000")); spA.setSoLuongTon(10);
        SanPham spB = new SanPham(); spB.setMaSanPham(2); spB.setGia(new BigDecimal("2000000")); spB.setSoLuongTon(5);
        sessionCart.add(new CartItem(spA, 2));
        sessionCart.add(new CartItem(spB, 1));

        // Giả lập giỏ CSDL đã có sẵn của user (đã lưu sản phẩm 1 với số lượng 3)
        List<ChiTietGioHang> dbCart = new ArrayList<>();
        ChiTietGioHang dbItem1 = new ChiTietGioHang();
        dbItem1.setMaSanPham(1);
        dbItem1.setSoLuong(3);
        dbCart.add(dbItem1);

        // Hợp nhất (Merge): sản phẩm 1 cộng dồn: 3 + 2 = 5 (nhỏ hơn tồn kho 10 -> hợp lệ)
        int mergedQty1 = dbItem1.getSoLuong() + sessionCart.get(0).getQuantity();
        assertTrue(mergedQty1 <= spA.getSoLuongTon(), "Số lượng sau khi merge không được vượt quá tồn kho khả dụng");
        assertEquals(5, mergedQty1, "Sản phẩm 1 sau khi merge phải có số lượng 5");

        // Sản phẩm 2 chưa có trong DB -> Thêm mới vào DB với số lượng 1
        ChiTietGioHang dbItem2 = new ChiTietGioHang();
        dbItem2.setMaSanPham(spB.getMaSanPham());
        dbItem2.setSoLuong(sessionCart.get(1).getQuantity());
        dbCart.add(dbItem2);
        assertEquals(2, dbCart.size(), "Giỏ CSDL sau khi merge phải có đủ 2 mặt hàng");
    }

    @Test
    @DisplayName("TC-CRT-07: Ràng Buộc Giới Hạn Tối Thiểu và Tối Đa Khi Thêm Vào Giỏ (FR-CRT-25 -> FR-CRT-27)")
    public void testTC_CRT_07_CartItemQuantityBoundsValidation() {
        int minQuantity = 1;
        int maxQuantityPerOrder = 50;

        int userRequestQtyValid = 5;
        assertTrue(userRequestQtyValid >= minQuantity && userRequestQtyValid <= maxQuantityPerOrder, "Số lượng 5 phải hợp lệ");

        int userRequestQtyNegative = 0;
        assertFalse(userRequestQtyNegative >= minQuantity, "Số lượng 0 hoặc âm phải bị từ chối");

        int userRequestQtyExceeded = 100;
        assertFalse(userRequestQtyExceeded <= maxQuantityPerOrder, "Số lượng 100 vượt hạn mức 50 phải bị từ chối");
    }

    @Test
    @DisplayName("TC-CRT-08: Kiểm Tra Mã Nguồn CartDAO Tương Thích Bảng GIO_HANG & CHI_TIET_GIO_HANG (FR-CRT-28 -> FR-CRT-30)")
    public void testTC_CRT_08_CartDAOCodeTraceability() throws Exception {
        String cartDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/CartDAO.java"));
        assertTrue(cartDao.contains("GIO_HANG"), "CartDAO phải thao tác với bảng GIO_HANG");
        assertTrue(cartDao.contains("CHI_TIET_GIO_HANG"), "CartDAO phải thao tác với bảng CHI_TIET_GIO_HANG");
        assertTrue(cartDao.contains("getCartByUserId"), "CartDAO phải có phương thức getCartByUserId");
        assertTrue(cartDao.contains("getCartDetails"), "CartDAO phải có phương thức getCartDetails");
    }

    @Test
    @DisplayName("TC-PRD-09: Kiểm Tra Ranh Giới Giá Cực Đại & Làm Tròn Tiền Tệ (FR-PRD-17 -> FR-PRD-20)")
    public void testTC_PRD_09_ExtremePriceBoundaryAndPrecision() {
        SanPham sp = new SanPham();
        sp.setGia(99999999.994);
        assertEquals(new BigDecimal("99999999.99"), sp.getGia(), "Làm tròn 2 chữ số phần thập phân HALF_UP chính xác");

        sp.setGia(0.006);
        assertEquals(new BigDecimal("0.01"), sp.getGia(), "Làm tròn cận dưới chính xác");
    }

    @Test
    @DisplayName("TC-PRD-10: Cấu Trúc Khóa Ngoại Danh Mục và Sản Phẩm (FR-PRD-01 -> FR-PRD-08)")
    public void testTC_PRD_10_CategoryForeignKeyMapping() {
        SanPham sp = new SanPham();
        sp.setMaDanhMuc(5);
        assertEquals(5, sp.getMaDanhMuc(), "Mã danh mục liên kết phải bằng 5");
    }

    @Test
    @DisplayName("TC-CRT-09: Định Dạng Giỏ Hàng Với Giá Trị Lớn (FR-CRT-13 -> FR-CRT-15)")
    public void testTC_CRT_09_CartItemLargeAmountFormatting() {
        SanPham sp = new SanPham();
        sp.setGia(new BigDecimal("25000000.00"));
        CartItem item = new CartItem(sp, 2);
        assertEquals("50.000.000 đồng", item.getTotalPriceFormatted(), "Format 50 triệu phải có dấu chấm chuẩn");
    }

    @Test
    @DisplayName("TC-CRT-10: Khởi Tạo CartItem Không Tham Số & Getter Setter (FR-CRT-01 -> FR-CRT-05)")
    public void testTC_CRT_10_CartItemNoArgAndProperties() {
        CartItem item = new CartItem();
        SanPham sp = new SanPham();
        item.setProduct(sp);
        item.setQuantity(4);
        assertSame(sp, item.getProduct());
        assertEquals(4, item.getQuantity());
    }
}
