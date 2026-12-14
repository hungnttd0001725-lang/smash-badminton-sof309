/**
 * @file tests/booking-engine.test.js
 * @description Bộ kiểm thử tự động toàn diện độc lập cho BookingEngine
 */

async function runTests() {
    console.log('--- BẮT ĐẦU CHẠY UNIT TEST CHO BOOKING ENGINE ---');
    let passed = 0;
    let failed = 0;

    function assert(condition, message) {
        if (condition) {
            console.log(`✅ [PASS]: ${message}`);
            passed++;
        } else {
            console.error(`❌ [FAIL]: ${message}`);
            failed++;
        }
    }

    const { BookingEngine } = await import('../src/booking-engine.js');
    const engine = new BookingEngine();

    // Test 1: Khởi tạo danh sách sân và khung giờ
    const courts = engine.getCourts();
    assert(courts.length === 4, 'Hệ thống khởi tạo đúng 4 sân thi đấu');
    const slots = engine.getTimeSlots();
    assert(slots.length === 12, 'Hệ thống có đúng 12 khung giờ phục vụ');

    // Test 2: Chặn chọn slot đã có khách
    const toggleBooked = engine.toggleSlot('C1', '07:00');
    assert(toggleBooked === false, 'Slot C1:07:00 đã có khách nên không được phép chọn');

    // Test 3: Chọn slot trống
    const toggleFree = engine.toggleSlot('C1', '08:00');
    assert(toggleFree === true, 'Slot C1:08:00 còn trống phải cho phép chọn');
    assert(engine.isSlotSelected('C1', '08:00') === true, 'Slot C1:08:00 ở trạng thái selected');

    // Test 4: Bỏ chọn slot (Toggle off)
    engine.toggleSlot('C1', '08:00');
    assert(engine.isSlotSelected('C1', '08:00') === false, 'Toggle lần 2 gỡ bỏ slot đã chọn');

    // Test 5: Tính giá khung giờ thường
    engine.toggleSlot('C1', '08:00');
    assert(engine.calculateTotal() === 100000, 'Giá C1 khung 08:00 (thường) là 100.000 VNĐ');

    // Test 6: Tính giá khung giờ vàng (+20k)
    engine.toggleSlot('C1', '17:00');
    assert(engine.calculateTotal() === 220000, 'Tổng C1 (08:00 thường + 17:00 giờ vàng) là 220.000 VNĐ');

    // Test 7: Xác nhận đơn đặt và lưu trạng thái
    const receipt = engine.confirmBooking({
        customerName: 'Nguyễn Văn A',
        phone: '0901234567',
        bookingDate: '2026-10-28'
    });

    assert(receipt.bookingId.startsWith('BK-'), 'Mã đặt chỗ có tiền tố BK-');
    assert(receipt.totalAmount === 220000, 'Biên lai khớp chính xác số tiền tạm tính');
    assert(engine.isSlotBooked('C1', '08:00') === true, 'Slot C1:08:00 chuyển sang booked');
    assert(engine.getSelectedSlots().length === 0, 'Selection được reset sau khi confirm');

    // Test 8: Auto-recovery khi dữ liệu không hợp lệ
    try {
        engine.confirmBooking({});
        assert(false, 'Phải ném ngoại lệ khi dữ liệu rỗng');
    } catch (e) {
        assert(e.message === 'Thông tin khách hàng không hợp lệ', 'Validate thông tin khách hàng chính xác');
    }

    console.log(`\n=== TỔNG KẾT: ${passed} PASSED | ${failed} FAILED ===\n`);
    if (failed > 0) process.exit(1);
}

runTests();

