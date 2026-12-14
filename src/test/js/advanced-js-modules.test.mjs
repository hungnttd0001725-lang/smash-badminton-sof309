import test from 'node:test';
import assert from 'node:assert/strict';
import NetworkGuardian from '../../main/webapp/js/network-guardian.js';
import SmartSearchController from '../../main/webapp/js/smart-search.js';
import WishlistManager from '../../main/webapp/js/wishlist-compare.js';
import RacketCustomizer from '../../main/webapp/js/customizer-racket.js';
import CourtBookingManager from '../../main/webapp/js/booking-court.js';
import AdminAnalyticsEngine from '../../main/webapp/js/admin-analytics.js';
import AdminProductOps from '../../main/webapp/js/admin-product-ops.js';
import AdminOrderOps from '../../main/webapp/js/admin-order-ops.js';

test('Kiểm thử 8 Module JavaScript Nâng Cao & Tích Hợp Hệ Thống', async (suite) => {

    await suite.test('1. NetworkGuardian: Quản lý kết nối & Xếp hàng tác vụ offline', () => {
        const guardian = new NetworkGuardian();
        assert.equal(typeof guardian.isOnline, 'boolean');

        guardian.offlineQueue = [];
        guardian.enqueueTask({ endpoint: '/cart', method: 'POST', body: 'action=add&id=1' });
        assert.equal(guardian.offlineQueue.length, 1);
        assert.equal(guardian.offlineQueue[0].endpoint, '/cart');
    });

    await suite.test('2. SmartSearchController: Debounce, Highlight từ khóa & Lịch sử', () => {
        const search = new SmartSearchController();

        // Highlight từ khóa
        const highlighted = search.highlightKeyword('Vợt Cầu Lông Yonex Astrox 100ZZ', 'Yonex');
        assert.ok(highlighted.includes('class="text-warning fw-bold bg-warning-subtle px-1 rounded"'));

        // Lịch sử tìm kiếm: Không trùng lặp, thêm lên đầu bằng unshift
        search.recentSearches = [];
        search.addRecentQuery('Victor Ryuga II');
        search.addRecentQuery('Li-Ning Aeronaut 9000C');
        search.addRecentQuery('Victor Ryuga II'); // Thêm lại -> phải nhảy lên đầu
        assert.equal(search.recentSearches.length, 2);
        assert.equal(search.recentSearches[0], 'Victor Ryuga II');
        assert.equal(search.recentSearches[1], 'Li-Ning Aeronaut 9000C');
    });

    await suite.test('3. WishlistManager: Lưu danh sách yêu thích & Tránh trùng lặp', () => {
        const wishlist = new WishlistManager();
        wishlist.items = [];

        // Thêm vào wishlist
        const added = wishlist.toggleProduct({ id: 101, name: 'Yonex Nanoflare 1000Z', price: 4300000 });
        assert.equal(added, true);
        assert.equal(wishlist.items.length, 1);

        // Toggle lại -> xóa khỏi wishlist
        const removed = wishlist.toggleProduct({ id: 101, name: 'Yonex Nanoflare 1000Z' });
        assert.equal(removed, false);
        assert.equal(wishlist.items.length, 0);
    });

    await suite.test('4. RacketCustomizer: Tính giá cấu hình vợt & Kiểm soát mức căng an toàn', () => {
        // Giá gốc 2.000.000đ, cước mặc định 120.000đ, quấn cán 35.000đ, logo stencil 20.000đ = 2.175.000đ
        const customizer = new RacketCustomizer(2000000, 12.0);
        assert.equal(customizer.calculateTotal(), 2175000);

        // Bỏ chọn logo stencil (-20.000đ) = 2.155.000đ
        customizer.toggleStencil(false);
        assert.equal(customizer.calculateTotal(), 2155000);

        // Kiểm tra mức căng hợp lệ
        assert.equal(customizer.setTension(11.5), true);
        assert.equal(customizer.selectedTension, 11.5);
        assert.equal(customizer.setTension(5.0), false); // Quá thấp
        assert.equal(customizer.setTension(16.0), false); // Quá cao
    });

    await suite.test('5. CourtBookingManager: Đặt sân, Phân định giờ vàng & Tính tiền', () => {
        const booking = new CourtBookingManager();
        booking.selectedSlots = [];

        // Kiểm tra giờ vàng (17h - 20h)
        assert.equal(booking.isPeakHour('18:00'), true);
        assert.equal(booking.isPeakHour('08:00'), false);

        // Giá sân 1: giờ thường 100.000đ, giờ vàng 150.000đ
        assert.equal(booking.calculateSlotPrice(1, '08:00'), 100000);
        assert.equal(booking.calculateSlotPrice(1, '18:00'), 150000);

        // Đặt slot hợp lệ
        booking.toggleSlot(1, '08:00');
        booking.toggleSlot(1, '18:00');
        assert.equal(booking.selectedSlots.length, 2);
        assert.equal(booking.getTotalAmount(), 250000);

        // Xác nhận đặt sân
        const receipt = booking.confirmBooking('Nguyễn Tiến Đạt', '0914340309');
        assert.ok(receipt);
        assert.ok(receipt.ref.startsWith('BK-'));
        assert.equal(receipt.total, 250000);
        assert.equal(booking.selectedSlots.length, 0); // Đã reset sau khi hoàn tất
    });

    await suite.test('6. AdminAnalyticsEngine: Doanh thu reduce, Phân loại trạng thái & Xuất báo cáo', () => {
        const analytics = new AdminAnalyticsEngine();
        const orders = [
            { id: 1, total: 3000000, status: 'DA_GIAO' },
            { id: 2, total: 2000000, status: 'DA_GIAO' },
            { id: 3, total: 1500000, status: 'DANG_GIAO' },
            { id: 4, total: 1000000, status: 'DA_HUY' }
        ];

        // reduce() tính tổng doanh thu: 3M + 2M + 1.5M + 1M = 7.5M
        assert.equal(analytics.calculateTotalRevenue(orders), 7500000);

        // filter() tính số lượng theo trạng thái
        const breakdown = analytics.calculateStatusBreakdown(orders);
        assert.equal(breakdown.completed, 2);
        assert.equal(breakdown.processing, 1);
        assert.equal(breakdown.cancelled, 1);

        // Giá trị đơn hàng trung bình: 7.5M / 4 = 1.875.000đ
        assert.equal(analytics.calculateAverageOrderValue(orders), 1875000);
    });

    await suite.test('7. AdminProductOps: Định giá tổng kho reduce & Cảnh báo tồn kho thấp', () => {
        const productOps = new AdminProductOps();
        const products = [
            { id: 1, name: 'Yonex Astrox 88D', price: 3800000, stock: 10 },
            { id: 2, name: 'Victor Ryuga II', price: 3200000, stock: 3 },
            { id: 3, name: 'Li-Ning Axforce 80', price: 2900000, stock: 2 }
        ];

        // reduce() tổng giá trị kho: 3.8M * 10 + 3.2M * 3 + 2.9M * 2 = 38M + 9.6M + 5.8M = 53.4M
        const totalValue = productOps.calculateTotalInventoryValue(products);
        assert.equal(totalValue, 53400000);

        // filter() lọc các sản phẩm sắp hết hàng (stock <= 5)
        const lowStock = productOps.filterLowStockProducts(products, 5);
        assert.equal(lowStock.length, 2);
        assert.equal(lowStock[0].name, 'Victor Ryuga II');
        assert.equal(lowStock[1].name, 'Li-Ning Axforce 80');
    });

    await suite.test('8. AdminOrderOps: Lọc đơn hàng theo trạng thái & Khách hàng', () => {
        const orderOps = new AdminOrderOps();
        const orders = [
            { id: 101, customerName: 'Nguyễn Tiến Đạt', phone: '0914340309', status: 'DA_XAC_NHAN' },
            { id: 102, customerName: 'Lê Văn Hùng', phone: '0988776655', status: 'DA_GIAO' },
            { id: 103, customerName: 'Trần Minh Tuấn', phone: '0914340309', status: 'DA_XAC_NHAN' }
        ];

        // Lọc theo trạng thái
        const confirmed = orderOps.filterOrdersByStatus(orders, 'DA_XAC_NHAN');
        assert.equal(confirmed.length, 2);

        // Lọc theo tên / SĐT khách hàng
        const datOrders = orderOps.filterOrdersByCustomer(orders, 'Tiến Đạt');
        assert.equal(datOrders.length, 1);
        assert.equal(datOrders[0].customerName, 'Nguyễn Tiến Đạt');

        const phoneOrders = orderOps.filterOrdersByCustomer(orders, '0914340309');
        assert.equal(phoneOrders.length, 2);
    });
});

