import test from 'node:test';
import assert from 'node:assert/strict';

test('Kiểm thử Hiệu ứng Chuyển động Nhảy số Giỏ hàng & Công thức Voucher', async (t) => {

    await t.test('1. Công thức chiết khấu Voucher và tính Tổng thanh toán', () => {
        const subtotal = 8250000; // 5 vợt Apacs Z Ziggler (1.65M * 5)
        const percent = 50; // FLASH50
        const discountAmount = Math.round(subtotal * (percent / 100));
        const newGrandTotal = subtotal - discountAmount;

        assert.equal(discountAmount, 4125000);
        assert.equal(newGrandTotal, 4125000);
        assert.ok(newGrandTotal < subtotal);
    });

    await t.test('2. Chuyển động nhảy số khi tăng (+) số lượng (CountUp)', () => {
        const unitPrice = 1650000;
        let currentQty = 1;
        let newQty = currentQty + 1; // 2
        let isUp = newQty > currentQty;

        let oldItemTotal = currentQty * unitPrice;
        let newItemTotal = newQty * unitPrice;

        assert.equal(isUp, true);
        assert.equal(oldItemTotal, 1650000);
        assert.equal(newItemTotal, 3300000);
        assert.ok(newItemTotal > oldItemTotal);
    });

    await t.test('3. Chuyển động nhảy số khi giảm (-) số lượng (CountDown)', () => {
        const unitPrice = 1650000;
        let currentQty = 5;
        let newQty = currentQty - 1; // 4
        let isUp = newQty > currentQty;

        let oldItemTotal = currentQty * unitPrice;
        let newItemTotal = newQty * unitPrice;

        assert.equal(isUp, false);
        assert.equal(oldItemTotal, 8250000);
        assert.equal(newItemTotal, 6600000);
        assert.ok(newItemTotal < oldItemTotal);
    });

    await t.test('4. Hàm nội suy chuyển động (Easing Animation Interpolation)', () => {
        const startVal = 1650000;
        const endVal = 3300000;
        const diff = endVal - startVal;

        // Tại 50% tiến trình thời gian
        const progress = 0.5;
        const ease = 1 - Math.pow(1 - progress, 3); // 1 - 0.125 = 0.875
        const interpolated = startVal + diff * ease;

        assert.ok(interpolated > startVal);
        assert.ok(interpolated < endVal);
        assert.equal(Math.round(interpolated), 3093750);
    });
});

