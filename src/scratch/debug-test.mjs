import NetworkGuardian from '../src/main/webapp/js/network-guardian.js';
import WishlistManager from '../src/main/webapp/js/wishlist-compare.js';
import RacketCustomizer from '../src/main/webapp/js/customizer-racket.js';
import CourtBookingManager from '../src/main/webapp/js/booking-court.js';

console.log('--- Debugging Test 1 ---');
try {
    const guardian = new NetworkGuardian();
    console.log('guardian.isOnline:', guardian.isOnline, typeof guardian.isOnline);
    guardian.offlineQueue = [];
    guardian.enqueueTask({ endpoint: '/cart', method: 'POST', body: 'action=add&id=1' });
    console.log('Test 1 OK');
} catch (e) {
    console.error('Test 1 ERROR:', e);
}

console.log('--- Debugging Test 3 ---');
try {
    const wishlist = new WishlistManager();
    wishlist.items = [];
    const added = wishlist.toggleProduct({ id: 101, name: 'Yonex Nanoflare 1000Z', price: 4300000 });
    console.log('added:', added, 'items len:', wishlist.items.length);
    const removed = wishlist.toggleProduct({ id: 101, name: 'Yonex Nanoflare 1000Z' });
    console.log('removed:', removed, 'items len:', wishlist.items.length);
    console.log('Test 3 OK');
} catch (e) {
    console.error('Test 3 ERROR:', e);
}

console.log('--- Debugging Test 4 ---');
try {
    const customizer = new RacketCustomizer(2000000, 12.0);
    console.log('total:', customizer.calculateTotal());
    customizer.toggleStencil(false);
    console.log('total without stencil:', customizer.calculateTotal());
    console.log('setTension 11.5:', customizer.setTension(11.5));
    console.log('Test 4 OK');
} catch (e) {
    console.error('Test 4 ERROR:', e);
}

console.log('--- Debugging Test 5 ---');
try {
    const booking = new CourtBookingManager();
    booking.selectedSlots = [];
    console.log('isPeakHour 18:00:', booking.isPeakHour('18:00'));
    console.log('price 08:00:', booking.calculateSlotPrice(1, '08:00'));
    booking.toggleSlot(1, '08:00');
    booking.toggleSlot(1, '18:00');
    console.log('selectedSlots len:', booking.selectedSlots.length);
    const receipt = booking.confirmBooking('Nguyễn Tiến Đạt', '0914340309');
    console.log('receipt:', receipt);
    console.log('Test 5 OK');
} catch (e) {
    console.error('Test 5 ERROR:', e);
}

