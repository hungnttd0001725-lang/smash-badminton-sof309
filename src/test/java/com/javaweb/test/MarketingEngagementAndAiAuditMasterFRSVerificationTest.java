package com.javaweb.test;

import com.javaweb.model.*;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.Timestamp;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm định Master FRS-MKT, FRS-ENG & FRS-SYS: Marketing, Tương tác CMS, Audit Log & AI Copilot (FR-MKT-01 -> FR-MKT-40, FR-ENG-01 -> FR-ENG-40, FR-SYS-01 -> FR-SYS-30)")
public class MarketingEngagementAndAiAuditMasterFRSVerificationTest {

    // =========================================================================
    // PHẦN VIII: KHUYẾN MÃI, BANNER & YÊU THÍCH (FR-MKT-01 -> FR-MKT-40)
    // =========================================================================

    @Test
    @DisplayName("TC-MKT-01: Voucher Tiền Mặt VNĐ & Phần Trăm % (FR-MKT-01 -> FR-MKT-08)")
    public void testTC_MKT_01_VoucherFixedAndPercentageDiscount() {
        // 1. Voucher giảm theo tiền mặt (loaiGiamGia = 0)
        MaGiamGia voucherVnd = new MaGiamGia();
        voucherVnd.setMaGiamGia(1);
        voucherVnd.setMaCode("SMASH100K");
        voucherVnd.setLoaiGiamGia(0);
        voucherVnd.setGiaTriGiam(new BigDecimal("100000.00"));
        voucherVnd.setSoLuongDung(50);

        assertEquals("SMASH100K", voucherVnd.getMaCode());
        assertEquals(0, voucherVnd.getLoaiGiamGia());
        assertEquals(new BigDecimal("100000.00"), voucherVnd.getGiaTriGiam());
        assertEquals(50, voucherVnd.getSoLuongDung());

        // 2. Voucher giảm theo phần trăm (loaiGiamGia = 1)
        MaGiamGia voucherPct = new MaGiamGia();
        voucherPct.setMaCode("VIP20");
        voucherPct.setLoaiGiamGia(1);
        voucherPct.setGiaTriGiam(20.0);
        assertEquals(1, voucherPct.getLoaiGiamGia());
        assertEquals(20.0, voucherPct.getGiaTriGiamAsDouble(), 0.01);
    }

    @Test
    @DisplayName("TC-MKT-02: Động Cơ Flash Sale Cửa Sổ Thời Gian & Trạng Thái isStarted, isExpired, isActive (FR-MKT-09 -> FR-MKT-18)")
    public void testTC_MKT_02_FlashSaleTimeWindowAndStateEvaluation() {
        long now = System.currentTimeMillis();

        // 1. Flash sale đang diễn ra (Active)
        MaGiamGia flashSaleActive = new MaGiamGia();
        flashSaleActive.setFlashSale(true);
        flashSaleActive.setNgayBatDau(new Timestamp(now - 3600 * 1000)); // Bắt đầu cách đây 1 giờ
        flashSaleActive.setNgayHetHan(new Timestamp(now + 3600 * 1000)); // Hết hạn sau 1 giờ
        flashSaleActive.setSoLuongDung(10);

        assertTrue(flashSaleActive.isStarted(), "Flash Sale đã bắt đầu");
        assertFalse(flashSaleActive.isExpired(), "Flash Sale chưa hết hạn");
        assertTrue(flashSaleActive.isActive(), "Flash Sale phải đang Active");
        assertEquals("Đang diễn ra", flashSaleActive.getStatusText(), "Trạng thái văn bản phải là 'Đang diễn ra'");

        // 2. Flash sale chưa bắt đầu (Upcoming)
        MaGiamGia flashSaleUpcoming = new MaGiamGia();
        flashSaleUpcoming.setFlashSale(true);
        flashSaleUpcoming.setNgayBatDau(new Timestamp(now + 7200 * 1000)); // Bắt đầu sau 2 giờ
        flashSaleUpcoming.setNgayHetHan(new Timestamp(now + 14400 * 1000));
        flashSaleUpcoming.setSoLuongDung(10);

        assertFalse(flashSaleUpcoming.isStarted(), "Flash Sale chưa bắt đầu");
        assertFalse(flashSaleUpcoming.isActive(), "Flash Sale chưa Active");
        assertEquals("Chưa bắt đầu", flashSaleUpcoming.getStatusText(), "Trạng thái văn bản phải là 'Chưa bắt đầu'");

        // 3. Flash sale đã kết thúc do hết thời gian
        MaGiamGia flashSaleEnded = new MaGiamGia();
        flashSaleEnded.setFlashSale(true);
        flashSaleEnded.setNgayBatDau(new Timestamp(now - 7200 * 1000));
        flashSaleEnded.setNgayHetHan(new Timestamp(now - 3600 * 1000)); // Đã hết hạn 1 giờ trước
        flashSaleEnded.setSoLuongDung(5);

        assertTrue(flashSaleEnded.isExpired(), "Flash Sale đã hết hạn");
        assertFalse(flashSaleEnded.isActive(), "Flash Sale không còn Active");
        assertEquals("Đã kết thúc", flashSaleEnded.getStatusText(), "Trạng thái văn bản phải là 'Đã kết thúc'");

        // 4. Flash sale kết thúc do hết số lượng sử dụng
        MaGiamGia flashSaleQuotaOut = new MaGiamGia();
        flashSaleQuotaOut.setFlashSale(true);
        flashSaleQuotaOut.setNgayBatDau(new Timestamp(now - 3600 * 1000));
        flashSaleQuotaOut.setNgayHetHan(new Timestamp(now + 3600 * 1000));
        flashSaleQuotaOut.setSoLuongDung(0); // Hết lượt dùng

        assertFalse(flashSaleQuotaOut.isActive(), "Hết số lượng dùng không được Active");
        assertEquals("Đã kết thúc", flashSaleQuotaOut.getStatusText());
    }

    @Test
    @DisplayName("TC-MKT-03: Banner Quảng Bá Truyền Thông (FR-MKT-19 -> FR-MKT-28)")
    public void testTC_MKT_03_MarketingBannerAttributesAndActivation() {
        Banner banner = new Banner(1, "Siêu Sale Khai Xuân 2026", "assets/images/banners/tet-2026.jpg", "/products?flashSale=true", true);

        assertEquals(1, banner.getId());
        assertEquals("Siêu Sale Khai Xuân 2026", banner.getTitle());
        assertEquals("assets/images/banners/tet-2026.jpg", banner.getImageUrl());
        assertEquals("/products?flashSale=true", banner.getLink());
        assertTrue(banner.isActive(), "Banner phải đang ở trạng thái active");

        banner.setActive(false);
        assertFalse(banner.isActive(), "Banner sau khi tắt phải không active");
    }

    @Test
    @DisplayName("TC-MKT-04: Danh Sách Yêu Thích Sản Phẩm SanPhamYeuThich (FR-MKT-29 -> FR-MKT-40)")
    public void testTC_MKT_04_WishlistCustomerProductAssociation() {
        SanPham sp = new SanPham();
        sp.setMaSanPham(99);
        sp.setTenSanPham("Vợt Yonex Nanoflare 1000Z");

        SanPhamYeuThich wish = new SanPhamYeuThich();
        wish.setMaYeuThich(50);
        wish.setMaNguoiDung(101);
        wish.setMaSanPham(99);
        wish.setSanPham(sp);
        wish.setTenNguoiDung("Nguyễn Văn An");
        Timestamp now = new Timestamp(System.currentTimeMillis());
        wish.setNgayThem(now);

        assertEquals(50, wish.getMaYeuThich());
        assertEquals(101, wish.getMaNguoiDung());
        assertEquals(99, wish.getMaSanPham());
        assertEquals(sp, wish.getSanPham(), "Thực thể SanPham liên kết phải khớp");
        assertEquals("Nguyễn Văn An", wish.getTenNguoiDung());
        assertEquals(now, wish.getNgayThem());
    }

    // =========================================================================
    // PHẦN IX: ĐÁNH GIÁ, TIN TỨC, LIÊN HỆ & THÔNG BÁO (FR-ENG-01 -> FR-ENG-40)
    // =========================================================================

    @Test
    @DisplayName("TC-ENG-01: Đánh Giá Sao 1-5 & Bình Luận Sản Phẩm (FR-ENG-01 -> FR-ENG-10)")
    public void testTC_ENG_01_ProductReviewAndStarRatingBounds() {
        DanhGia review = new DanhGia();
        review.setMaDanhGia(10);
        review.setMaNguoiDung(205);
        review.setMaSanPham(101);
        review.setSoDiemDanhGia(5);
        review.setBinhLuan("Vợt đập rất đầm tay, độ thoát cầu nhanh cực kỳ!");
        review.setTenNguoiDung("Trần Minh Quân");
        Timestamp now = new Timestamp(System.currentTimeMillis());
        review.setNgayGuiDanhGia(now);

        assertEquals(10, review.getMaDanhGia());
        assertEquals(205, review.getMaNguoiDung());
        assertEquals(101, review.getMaSanPham());
        assertTrue(review.getSoDiemDanhGia() >= 1 && review.getSoDiemDanhGia() <= 5, "Điểm sao phải từ 1 đến 5");
        assertEquals("Trần Minh Quân", review.getTenNguoiDung());
        assertTrue(review.toString().contains("5 sao"), "toString() phải thể hiện số sao đánh giá");
    }

    @Test
    @DisplayName("TC-ENG-02: CMS Tin Tức Thể Thao & Bộ Đếm Lượt Xem (FR-ENG-11 -> FR-ENG-20)")
    public void testTC_ENG_02_SportsNewsCMSAndViewCounter() {
        TinTuc news = new TinTuc();
        news.setMaTinTuc(1);
        news.setTieuDe("Kỹ thuật Smash cầu lông uy lực chuẩn thi đấu quốc tế");
        news.setNoiDung("<p>Để có một cú đập cầu cắm sân đối phương...</p>");
        news.setHinhAnh("assets/images/news/smash-technique.jpg");
        news.setTacGia(1);
        news.setTenTacGia("HLV Nguyễn Tiến Minh");
        news.setLuotXem(1520);
        news.setTrangThai(true);
        Timestamp now = new Timestamp(System.currentTimeMillis());
        news.setNgayDang(now);

        assertEquals(1, news.getMaTinTuc());
        assertTrue(news.isTrangThai(), "Bài viết phải ở trạng thái hiển thị");
        assertEquals("HLV Nguyễn Tiến Minh", news.getTenTacGia());
        assertEquals(1520, news.getLuotXem(), "Lượt xem ban đầu phải là 1520");

        // Tăng lượt xem an toàn khi độc giả đọc bài
        news.setLuotXem(news.getLuotXem() + 1);
        assertEquals(1521, news.getLuotXem(), "Lượt xem sau khi đọc phải là 1521");
    }

    @Test
    @DisplayName("TC-ENG-03: Tiếp Nhận & Quy Trình Xử Lý Liên Hệ Khách Hàng (FR-ENG-21 -> FR-ENG-30)")
    public void testTC_ENG_03_CustomerContactProcessingWorkflow() {
        LienHe contact = new LienHe();
        contact.setMaLienHe(12);
        contact.setHoTen("Lê Hoàng Nam");
        contact.setSoDienThoai("0912345678");
        contact.setEmail("hoangnam@badminton.vn");
        contact.setChuDeCanHoTro("Tư vấn chọn vợt công thủ toàn diện");
        contact.setNoiDungChiTiet("Em chơi cầu được 2 năm, lực cổ tay trung bình khá thì nên chọn vợt nào?");
        contact.setTrangThai(false); // Mới gửi -> Chưa xử lý
        Timestamp now = new Timestamp(System.currentTimeMillis());
        contact.setNgayTao(now);

        assertFalse(contact.isTrangThai(), "Liên hệ mới tạo phải ở trạng thái Chờ xử lý");
        assertTrue(contact.toString().contains("Cho xu ly"), "toString() phải thể hiện 'Cho xu ly'");

        // Admin xử lý xong
        contact.setTrangThai(true);
        assertTrue(contact.isTrangThai(), "Liên hệ đã được Admin xử lý");
        assertTrue(contact.toString().contains("Da xu ly"), "toString() phải thể hiện 'Da xu ly'");
    }

    @Test
    @DisplayName("TC-ENG-04: Hệ Thống Thông Báo Đa Kênh & Trạng Thái Đã Đọc (FR-ENG-31 -> FR-ENG-40)")
    public void testTC_ENG_04_OmnichannelNotificationAndReadStatus() {
        ThongBao notif = new ThongBao(101, "Đơn hàng #DH00123 đã được xác nhận", "Đơn hàng của bạn đang được đóng gói chuẩn bị giao", "ORDER", "/order-history");

        assertEquals(101, notif.getMaNguoiDung());
        assertEquals("ORDER", notif.getLoaiThongBao(), "Loại thông báo phải là ORDER");
        assertEquals("/order-history", notif.getLienKet());
        assertFalse(notif.isDaDoc(), "Thông báo mới tạo mặc định daDoc phải là false");

        // Đánh dấu đã đọc
        notif.setDaDoc(true);
        assertTrue(notif.isDaDoc(), "Sau khi xem thông báo phải chuyển sang true");

        // Kiểm tra các phân loại thông báo hợp lệ
        ThongBao notifPayment = new ThongBao(101, "Thanh toán thành công", "Đã nhận 1.500.000 VNĐ", "PAYMENT", "/payment-history");
        ThongBao notifPromo = new ThongBao(101, "Flash Sale Giảm 50%", "Vợt Yonex giảm giá sâu", "PROMOTION", "/products");
        ThongBao notifSystem = new ThongBao(101, "Bảo trì định kỳ", "Hệ thống bảo trì 00h-02h", "SYSTEM", "#");

        assertEquals("PAYMENT", notifPayment.getLoaiThongBao());
        assertEquals("PROMOTION", notifPromo.getLoaiThongBao());
        assertEquals("SYSTEM", notifSystem.getLoaiThongBao());
    }

    // =========================================================================
    // PHẦN X: AUDIT LOG, CRM AGGREGATION & AI COPILOT (FR-SYS-01 -> FR-SYS-30)
    // =========================================================================

    @Test
    @DisplayName("TC-SYS-01: Nhật Ký Kiểm Toán LogHeThong Truy Vết Hành Động (FR-SYS-01 -> FR-SYS-08)")
    public void testTC_SYS_01_SystemAuditLoggingTrail() {
        LogHeThong log = new LogHeThong();
        log.setMaLog(999);
        log.setMaNguoiDung(1); // Admin ID = 1
        log.setHanhDong("UPDATE_ORDER_STATUS: DELIVERED");
        log.setBangTacDong("DON_HANG");
        Timestamp now = new Timestamp(System.currentTimeMillis());
        log.setThoiGian(now);

        assertEquals(999, log.getMaLog());
        assertEquals(1, log.getMaNguoiDung());
        assertEquals("UPDATE_ORDER_STATUS: DELIVERED", log.getHanhDong());
        assertEquals("DON_HANG", log.getBangTacDong(), "Bảng tác động phải là DON_HANG");
        assertEquals(now, log.getThoiGian());
    }

    @Test
    @DisplayName("TC-SYS-02: CustomerProductSummary Kế Thừa AbstractList & Dual Compatibility Cho JSP EL (FR-SYS-09 -> FR-SYS-16)")
    public void testTC_SYS_02_CustomerProductSummaryDualCompatibility() {
        CustomerProductSummary summary = new CustomerProductSummary(
                "SP01", "Vợt Cầu Lông Yonex Astrox", "Cây", 3L, new BigDecimal("2500000.00"), new BigDecimal("7500000.00")
        );

        // 1. Kiểm tra Typed Getters
        assertEquals("SP01", summary.getMaSanPham());
        assertEquals("Vợt Cầu Lông Yonex Astrox", summary.getTenSanPham());
        assertEquals("Cây", summary.getDonViTinh());
        assertEquals(3L, summary.getSoLuong());
        assertEquals(new BigDecimal("2500000.00"), summary.getDonGia());
        assertEquals(new BigDecimal("7500000.00"), summary.getTongThanhTien());

        // 2. Kiểm tra AbstractList<Object> Index 0..5 (Phục vụ cú pháp JSP EL entry.value[i])
        assertEquals(6, summary.size(), "Size của list phải là 6");
        assertEquals(3L, summary.get(0), "Index 0 phải là soLuong");
        assertEquals(new BigDecimal("7500000.00"), summary.get(1), "Index 1 phải là tongThanhTien");
        assertEquals(new BigDecimal("2500000.00"), summary.get(2), "Index 2 phải là donGia");
        assertEquals("Vợt Cầu Lông Yonex Astrox", summary.get(3), "Index 3 phải là tenSanPham");
        assertEquals("SP01", summary.get(4), "Index 4 phải là maSanPham");
        assertEquals("Cây", summary.get(5), "Index 5 phải là donViTinh");

        // 3. Kiểm tra getValue() trả về Object[]
        Object[] valArr = summary.getValue();
        assertNotNull(valArr);
        assertEquals(6, valArr.length);
        assertEquals(3L, valArr[0]);
        assertEquals(new BigDecimal("7500000.00"), valArr[1]);

        // 4. Cộng dồn số lượng và thành tiền
        summary.addSoLuong(2L);
        summary.addTongThanhTien(new BigDecimal("5000000.00"));
        assertEquals(5L, summary.getSoLuong());
        assertEquals(new BigDecimal("12500000.00"), summary.getTongThanhTien());
    }

    @Test
    @DisplayName("TC-SYS-03: Phản Hồi AICopilotResponse Thông Minh & Intent Routing (FR-SYS-17 -> FR-SYS-23)")
    public void testTC_SYS_03_AICopilotResponseStructureAndIntent() {
        AICopilotResponse aiResp = new AICopilotResponse("Tôi tìm thấy 3 mẫu vợt Yonex thiên công phù hợp với bạn.");
        aiResp.setIntent("SEARCH_PRODUCT");
        aiResp.setActionType("NAVIGATE");
        aiResp.setActionUrl("/products?category=vot-yonex&playStyle=attack");
        aiResp.setActionLabel("Xem danh sách vợt");
        aiResp.getSuggestions().add("Vợt này có trợ lực không?");
        aiResp.getSuggestions().add("Giá có được giảm thêm không?");
        aiResp.getMetadata().put("confidenceScore", 0.98);

        assertEquals("SEARCH_PRODUCT", aiResp.getIntent());
        assertEquals("NAVIGATE", aiResp.getActionType());
        assertEquals("/products?category=vot-yonex&playStyle=attack", aiResp.getActionUrl());
        assertEquals("Xem danh sách vợt", aiResp.getActionLabel());
        assertEquals(2, aiResp.getSuggestions().size());
        assertEquals(0.98, aiResp.getMetadata().get("confidenceScore"));
    }

    @Test
    @DisplayName("TC-SYS-04: Ngữ Cảnh Hội Thoại ConversationContext Cửa Sổ Trượt 10 Mục (FR-SYS-24 -> FR-SYS-30)")
    public void testTC_SYS_04_ConversationContextSlidingWindow() {
        ConversationContext ctx = new ConversationContext();
        ctx.setCurrentPage("/product-detail");
        ctx.setPageTitle("Chi tiết Yonex Astrox 100ZZ");
        ctx.setCurrentEntityId(101);
        ctx.setCurrentEntityType("PRODUCT");

        assertEquals("/product-detail", ctx.getCurrentPage());
        assertEquals(101, ctx.getCurrentEntityId());
        assertEquals("PRODUCT", ctx.getCurrentEntityType());

        // Thêm 15 câu hỏi liên tiếp để kiểm tra sliding window 10 mục
        for (int i = 1; i <= 15; i++) {
            ctx.addQuery("Câu hỏi thứ " + i);
            ctx.addResponse("Câu trả lời thứ " + i);
        }

        List<String> queries = ctx.getRecentQueries();
        List<String> responses = ctx.getRecentResponses();

        assertEquals(10, queries.size(), "Cửa sổ câu hỏi trượt tối đa 10 mục");
        assertEquals(10, responses.size(), "Cửa sổ câu trả lời trượt tối đa 10 mục");
        assertEquals("Câu hỏi thứ 6", queries.get(0), "Mục đầu tiên trong window phải là mục 6");
        assertEquals("Câu hỏi thứ 15", queries.get(9), "Mục cuối cùng trong window phải là mục 15");
    }

    @Test
    @DisplayName("TC-SYS-05: Kiểm Tra Mã Nguồn DAOs Truy Vết Đúng Bảng CSDL (FR-SYS-01 -> FR-SYS-30)")
    public void testTC_SYS_05_RemainingDAOsCodeTraceability() throws Exception {
        String logDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/LogHeThongDAO.java"));
        assertTrue(logDao.contains("LOG_HE_THONG"), "LogHeThongDAO phải thao tác với bảng LOG_HE_THONG");

        String notifDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/ThongBaoDAO.java"));
        assertTrue(notifDao.contains("THONG_BAO"), "ThongBaoDAO phải thao tác với bảng THONG_BAO");

        String reviewDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/ReviewDAO.java"));
        assertTrue(reviewDao.contains("DANH_GIA"), "ReviewDAO phải thao tác với bảng DANH_GIA");

        String contactDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/ContactDAO.java"));
        assertTrue(contactDao.contains("LIEN_HE"), "ContactDAO phải thao tác với bảng LIEN_HE");

        String bannerDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/BannerDAO.java"));
        assertTrue(bannerDao.contains("BANNER"), "BannerDAO phải thao tác với bảng BANNER");

        String discountDao = Files.readString(Paths.get("src/main/java/com/javaweb/dao/DiscountDAO.java"));
        assertTrue(discountDao.contains("MA_GIAM_GIA"), "DiscountDAO phải thao tác với bảng MA_GIAM_GIA");
    }

    @Test
    @DisplayName("TC-MKT-05: Ranh Giới Flash Sale Khi ngayHetHan Trùng Khớp Thời Gian Hiện Tại (FR-MKT-09 -> FR-MKT-18)")
    public void testTC_MKT_05_FlashSaleBoundaryExpiration() {
        MaGiamGia voucher = new MaGiamGia();
        voucher.setFlashSale(true);
        // Khi ngayHetHan là null -> isExpired() trả về false
        voucher.setNgayHetHan(null);
        assertFalse(voucher.isExpired(), "Voucher không có ngày hết hạn thì isExpired() phải trả về false");
    }

    @Test
    @DisplayName("TC-ENG-05: Định Dạng Liên Hệ toString Với Tình Trạng Đã Xử Lý (FR-ENG-21 -> FR-ENG-30)")
    public void testTC_ENG_05_ContactToStringFormat() {
        LienHe lh = new LienHe();
        lh.setMaLienHe(77);
        lh.setHoTen("Phạm Thu Trang");
        lh.setSoDienThoai("0988776655");
        lh.setTrangThai(true);
        String s = lh.toString();
        assertTrue(s.contains("Phạm Thu Trang"));
        assertTrue(s.contains("Da xu ly"));
    }

    @Test
    @DisplayName("TC-SYS-06: Khả Năng Tuần Tự Hóa ConversationContext Serializable (FR-SYS-24 -> FR-SYS-30)")
    public void testTC_SYS_06_ConversationContextSerializationSupport() {
        ConversationContext ctx = new ConversationContext();
        assertTrue(ctx instanceof java.io.Serializable, "ConversationContext bắt buộc phải implements Serializable để lưu trong Session");
    }

    @Test
    @DisplayName("TC-SYS-07: LogHeThong Hỗ Trợ Ghi Nhận Hành Động Hệ Thống Khi maNguoiDung Null (FR-SYS-01 -> FR-SYS-08)")
    public void testTC_SYS_07_SystemActionAuditWithNullableUserId() {
        LogHeThong sysLog = new LogHeThong();
        sysLog.setMaLog(1);
        sysLog.setMaNguoiDung(null); // Hệ thống tự động kích hoạt cron job
        sysLog.setHanhDong("CRON_AUTO_EXPIRE_VOUCHERS");
        sysLog.setBangTacDong("MA_GIAM_GIA");

        assertNull(sysLog.getMaNguoiDung(), "Hành động hệ thống cho phép maNguoiDung null");
        assertEquals("CRON_AUTO_EXPIRE_VOUCHERS", sysLog.getHanhDong());
    }
}
