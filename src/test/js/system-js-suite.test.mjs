import test from 'node:test';
import assert from 'node:assert/strict';
import { Product, CartItem, Cart, Customer, Order, WarrantyRecord, FilterCriteria } from '../../main/webapp/js/models.js';
import { FormValidator } from '../../main/webapp/js/validator.js';
import CartManager from '../../main/webapp/js/cart.js';
import { AppError, ErrorHandler } from '../../main/webapp/assets/js/app-error.js';

test('Kiểm thử Bộ JavaScript Toàn Hệ Thống - Web1044 & Antigravity Pro', async (suite) => {

    await suite.test('1. Thao tác Mảng: push(), unshift(), pop(), shift()', () => {
        const cart = new Cart();
        assert.equal(cart.items.length, 0);

        // a. push() thêm cuối mảng
        const p1 = new Product({ id: 1, name: 'Yonex Astrox 100ZZ', price: 4200000, stock: 10 });
        cart.addProduct(p1, 1);
        assert.equal(cart.items.length, 1);
        assert.equal(cart.items[0].product.name, 'Yonex Astrox 100ZZ');

        // push tăng số lượng nếu đã có
        cart.addProduct(p1, 2);
        assert.equal(cart.items.length, 1);
        assert.equal(cart.items[0].quantity, 3);

        // b. unshift() thêm đầu mảng
        const p2 = new Product({ id: 2, name: 'Victor Ryuga D', price: 3500000, stock: 5 });
        cart.unshiftProduct(p2, 1);
        assert.equal(cart.items.length, 2);
        assert.equal(cart.items[0].product.name, 'Victor Ryuga D');

        // c. pop() xóa và trả về phần tử cuối
        const popped = cart.popProduct();
        assert.equal(popped.product.name, 'Yonex Astrox 100ZZ');
        assert.equal(cart.items.length, 1);

        // d. shift() xóa và trả về phần tử đầu
        const shifted = cart.shiftProduct();
        assert.equal(shifted.product.name, 'Victor Ryuga D');
        assert.equal(cart.items.length, 0);
    });

    await suite.test('2. Tìm kiếm & Lọc: find(), filter(), some(), every()', () => {
        const cart = new Cart();
        cart.addProduct(new Product({ id: 10, name: 'Li-Ning Aeronaut 9000C', price: 2070000, stock: 20 }), 2);
        cart.addProduct(new Product({ id: 20, name: 'Mizuno Fortius 11 Power', price: 4100000, stock: 5 }), 1);

        // a. find()
        const found = cart.findProductByName('Li-Ning Aeronaut 9000C');
        assert.ok(found);
        assert.equal(found.quantity, 2);

        // b. filter()
        const removed = cart.removeProduct('Li-Ning Aeronaut 9000C');
        assert.equal(removed, true);
        assert.equal(cart.items.length, 1);
        assert.equal(cart.items[0].product.name, 'Mizuno Fortius 11 Power');

        // Thêm lại để test tiếp
        cart.addProduct(new Product({ id: 30, name: 'Apacs Z-Ziggler', price: 850000, stock: 50 }), 3);

        // c. some() - kiểm tra có sản phẩm vượt 4 triệu không
        assert.equal(cart.hasOverpricedItems(4000000), true);
        assert.equal(cart.hasOverpricedItems(10000000), false);

        // d. every() - kiểm tra tất cả còn hàng
        assert.equal(cart.checkAllInStock(), true);
    });

    await suite.test('3. Duyệt, Chuyển đổi & Tính toán: forEach(), map(), reduce(), sort()', () => {
        const cart = new Cart();
        cart.addProduct(new Product({ id: 1, name: 'Yonex Arcsaber 11 Pro', price: 4000000 }), 1);
        cart.addProduct(new Product({ id: 2, name: 'Victor Brave Sword 12', price: 2500000 }), 2);

        // a. reduce() tính tổng tiền: 4.000.000 * 1 + 2.500.000 * 2 = 9.000.000
        const total = cart.getTotal();
        assert.equal(total, 9000000);

        // b. map() trả về danh sách mảng chuỗi format
        const list = cart.getProductList();
        assert.equal(list.length, 2);
        assert.ok(list[0].includes('Yonex Arcsaber 11 Pro'));
        assert.ok(list[1].includes('Victor Brave Sword 12'));

        // c. sort() sắp xếp theo giá
        cart.sortByPrice(true); // Tăng dần
        assert.equal(cart.items[0].product.price, 2500000);
        assert.equal(cart.items[1].product.price, 4000000);

        cart.sortByPrice(false); // Giảm dần
        assert.equal(cart.items[0].product.price, 4000000);
        assert.equal(cart.items[1].product.price, 2500000);

        // d. forEach() giảm giá 10%
        cart.applyDiscountToAll(10);
        assert.equal(cart.items[0].product.price, 3600000);
        assert.equal(cart.items[1].product.price, 2250000);
    });

    await suite.test('4. FormValidator: CCCD, MST, SĐT, Email, Tuổi >= 18, Mật khẩu', () => {
        // CCCD 12 số
        assert.equal(FormValidator.isValidCCCD('012345678901'), true);
        assert.equal(FormValidator.isValidCCCD('12345'), false);
        assert.equal(FormValidator.isValidCCCD('01234567890a'), false);

        // MST cá nhân/doanh nghiệp
        assert.equal(FormValidator.isValidTaxCode('012345678901'), true);
        assert.equal(FormValidator.isValidTaxCode('0312345678'), true);

        // SĐT Việt Nam
        assert.equal(FormValidator.isValidPhone('0914340309'), true);
        assert.equal(FormValidator.isValidPhone('+84914340309'), true);
        assert.equal(FormValidator.isValidPhone('0123456'), false);

        // Email
        assert.equal(FormValidator.isValidEmail('dat.nguyen@badminton.vn'), true);
        assert.equal(FormValidator.isValidEmail('sai-dinh-dang'), false);

        // Tuổi >= 18
        const adultDob = '2000-01-01';
        const minorDob = '2015-05-15';
        assert.equal(FormValidator.checkAge18Plus(adultDob).isValid, true);
        assert.equal(FormValidator.checkAge18Plus(minorDob).isValid, false);

        // Độ mạnh mật khẩu
        const strongPass = FormValidator.checkPasswordStrength('VotCauLong@2026');
        assert.equal(strongPass.isValid, true);
        assert.ok(strongPass.score >= 75);

        const weakPass = FormValidator.checkPasswordStrength('123');
        assert.equal(weakPass.isValid, false);
    });

    await suite.test('5. CartManager: Tích hợp đầy đủ Voucher Regex & AppError', () => {
        const manager = new CartManager();
        manager.clearCart();

        manager.addProduct({ name: 'Li-Ning Axforce 90 Max', price: 4000000 }, 1);
        assert.equal(manager.getTotal(), 4000000);

        // Áp voucher FLASH50 (50%)
        const applied50 = manager.applyCoupon('FLASH50');
        assert.equal(applied50, true);
        assert.equal(manager.cart.discountAmount, 2000000);
        assert.equal(manager.getTotalAmount(), 2000000);

        // Áp mã VIP2026 (100.000đ)
        manager.applyCoupon('VIP2026');
        assert.equal(manager.cart.discountAmount, 100000);
        assert.equal(manager.getTotalAmount(), 3900000);

        // Mã không hợp lệ
        const invalid = manager.applyCoupon('SAIMAMA');
        assert.equal(invalid, false);
    });

    await suite.test('6. WarrantyRecord: Tính hạn bảo hành Laser FRS', () => {
        const purchase = new Date();
        const warranty = new WarrantyRecord({
            serialNumber: 'LSR-2026-9999',
            productName: 'Yonex Astrox 88D Pro',
            purchaseDate: purchase,
            warrantyMonths: 12
        });

        assert.equal(warranty.isValid(), true);
        assert.ok(warranty.getRemainingDays() > 300);
    });

    await suite.test('7. AppError & ErrorHandler: Chuẩn hóa envelope Antigravity Pro', () => {
        const appErr = new AppError('Không tìm thấy sản phẩm yêu cầu.', 404, 'PRODUCT_NOT_FOUND', [{ field: 'id', value: -1 }]);
        assert.equal(appErr.statusCode, 404);
        assert.equal(appErr.errorCode, 'PRODUCT_NOT_FOUND');

        const envelope = ErrorHandler.handle(appErr, 'ProductController');
        assert.equal(envelope.success, false);
        assert.equal(envelope.error.code, 'PRODUCT_NOT_FOUND');

        const successEnvelope = ErrorHandler.formatSuccess({ orderId: 888 });
        assert.equal(successEnvelope.success, true);
        assert.equal(successEnvelope.data.orderId, 888);
    });
});

