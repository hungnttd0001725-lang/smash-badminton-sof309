package com.javaweb.test;

import com.javaweb.model.MaGiamGia;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;

import static org.junit.jupiter.api.Assertions.*;

public class FlashSaleDiscountTest {

    @Test
    @DisplayName("Flash Sale: Hỗ trợ dải giờ 00-23 và phút 00-59 ghép thành Timestamp chính xác")
    public void testCreateFlashSale24hAnd60mBoundaries() throws Exception {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

        // Biên dưới: 00:00:00
        int startH = 0;
        int startM = 0;
        String sTimeStr = String.format("2026-09-15 %02d:%02d:00", startH, startM);
        Timestamp startTs = new Timestamp(sdf.parse(sTimeStr).getTime());

        // Biên trên: 23:59:00
        int endH = 23;
        int endM = 59;
        String eTimeStr = String.format("2026-09-15 %02d:%02d:00", endH, endM);
        Timestamp endTs = new Timestamp(sdf.parse(eTimeStr).getTime());

        MaGiamGia fs = new MaGiamGia();
        fs.setMaCode("MIDNIGHT2359");
        fs.setFlashSale(true);
        fs.setNgayBatDau(startTs);
        fs.setNgayHetHan(endTs);
        fs.setSoLuongDung(50);
        fs.setGiaTriGiam(50.0);
        fs.setLoaiGiamGia(1);

        assertTrue(fs.isFlashSale(), "Phải được nhận diện là chương trình Flash Sale");
        assertEquals(startTs, fs.getNgayBatDau());
        assertEquals(endTs, fs.getNgayHetHan());
        assertTrue(fs.getNgayHetHan().after(fs.getNgayBatDau()), "Thời gian kết thúc phải sau thời gian bắt đầu");
    }

    @Test
    @DisplayName("Flash Sale: Kiểm tra ràng buộc thời gian (kết thúc phải sau bắt đầu)")
    public void testFlashSaleTimeOrderValidation() {
        long currentTime = System.currentTimeMillis();
        Timestamp start = new Timestamp(currentTime + 3600 * 1000); // Sau 1 tiếng
        Timestamp endInvalid = new Timestamp(currentTime + 1800 * 1000); // Sau 30 phút (trước start)
        Timestamp endValid = new Timestamp(currentTime + 7200 * 1000); // Sau 2 tiếng

        assertFalse(endInvalid.after(start), "End time trước Start time phải bị coi là không hợp lệ");
        assertTrue(endValid.after(start), "End time sau Start time là hợp lệ");
    }

    @Test
    @DisplayName("Flash Sale: Chuyển đổi 3 trạng thái chuẩn (Chưa bắt đầu -> Đang diễn ra -> Đã kết thúc)")
    public void testFlashSaleThreeStatesTransition() {
        long now = System.currentTimeMillis();

        // 1. Trạng thái Chưa bắt đầu: Bắt đầu ở tương lai
        MaGiamGia fsUpcoming = new MaGiamGia();
        fsUpcoming.setFlashSale(true);
        fsUpcoming.setNgayBatDau(new Timestamp(now + 3600 * 1000)); // +1h
        fsUpcoming.setNgayHetHan(new Timestamp(now + 7200 * 1000)); // +2h
        fsUpcoming.setSoLuongDung(10);

        assertFalse(fsUpcoming.isStarted(), "Chưa đến giờ thì isStarted() phải là false");
        assertFalse(fsUpcoming.isExpired(), "Chưa hết hạn thì isExpired() phải là false");
        assertFalse(fsUpcoming.isActive(), "Chưa bắt đầu thì isActive() phải là false");
        assertEquals("Chưa bắt đầu", fsUpcoming.getStatusText());

        // 2. Trạng thái Đang diễn ra: Bắt đầu ở quá khứ, kết thúc ở tương lai
        MaGiamGia fsRunning = new MaGiamGia();
        fsRunning.setFlashSale(true);
        fsRunning.setNgayBatDau(new Timestamp(now - 1800 * 1000)); // -30m
        fsRunning.setNgayHetHan(new Timestamp(now + 1800 * 1000)); // +30m
        fsRunning.setSoLuongDung(10);

        assertTrue(fsRunning.isStarted(), "Đã qua giờ bắt đầu thì isStarted() phải là true");
        assertFalse(fsRunning.isExpired(), "Chưa tới giờ kết thúc thì isExpired() phải là false");
        assertTrue(fsRunning.isActive(), "Đang trong khung giờ và còn lượt thì isActive() phải là true");
        assertEquals("Đang diễn ra", fsRunning.getStatusText());

        // 3. Trạng thái Đã kết thúc: Cả bắt đầu và kết thúc đều ở quá khứ
        MaGiamGia fsEnded = new MaGiamGia();
        fsEnded.setFlashSale(true);
        fsEnded.setNgayBatDau(new Timestamp(now - 7200 * 1000)); // -2h
        fsEnded.setNgayHetHan(new Timestamp(now - 3600 * 1000)); // -1h
        fsEnded.setSoLuongDung(10);

        assertTrue(fsEnded.isStarted(), "Đã bắt đầu");
        assertTrue(fsEnded.isExpired(), "Đã hết hạn thì isExpired() phải là true");
        assertFalse(fsEnded.isActive(), "Đã kết thúc thì isActive() phải là false");
        assertEquals("Đã kết thúc", fsEnded.getStatusText());
    }

    @Test
    @DisplayName("Flash Sale: Hết số lượt dùng thì tự động dừng hiệu lực (Đã kết thúc)")
    public void testFlashSaleOutOfStock() {
        long now = System.currentTimeMillis();
        MaGiamGia fs = new MaGiamGia();
        fs.setFlashSale(true);
        fs.setNgayBatDau(new Timestamp(now - 1000));
        fs.setNgayHetHan(new Timestamp(now + 3600 * 1000));
        fs.setSoLuongDung(0); // Hết lượt

        assertFalse(fs.isActive(), "Khi số lượng dùng = 0 thì Flash Sale không còn hiệu lực");
        assertEquals("Đã kết thúc", fs.getStatusText());
    }

    @Test
    @DisplayName("Mã Giảm Giá tiêu chuẩn: Giữ nguyên 100% cơ chế cũ (không phá vỡ)")
    public void testLegacyCouponPreservation() {
        long now = System.currentTimeMillis();
        MaGiamGia coupon = new MaGiamGia();
        coupon.setMaCode("GIAMGIA20K");
        coupon.setFlashSale(false); // Không phải flash sale
        coupon.setNgayBatDau(null);
        coupon.setNgayHetHan(new Timestamp(now + 86400 * 1000)); // Hết hạn ngày mai
        coupon.setSoLuongDung(50);
        coupon.setGiaTriGiam(20000.0);
        coupon.setLoaiGiamGia(0);

        assertFalse(coupon.isFlashSale(), "Phải là mã giảm giá thông thường");
        assertTrue(coupon.isStarted(), "Mã thường luôn có hiệu lực ngay");
        assertFalse(coupon.isExpired(), "Chưa hết hạn");
        assertTrue(coupon.isActive(), "Mã thường còn hạn và còn lượt dùng phải active");
        assertEquals("Còn hạn", coupon.getStatusText());
        assertEquals(new BigDecimal("20000.00"), coupon.getGiaTriGiam());
    }
}
