import test from 'node:test';
import assert from 'node:assert/strict';
import CartManager from '../../main/webapp/assets/js/cart-manager.js';
import { AppError, ErrorHandler } from '../../main/webapp/assets/js/app-error.js';

test('Tập kiểm thử CartManager chuẩn 8 bài học Web1044 & Antigravity Pro', async (t) => {

    await t.test('Bài 1 & 3: Thao tác push(), unshift(), pop(), shift()', () => {
        const cart = new CartManager();
        cart.clearCart();

        // push() thêm vào cuối
        const added = cart.addProduct({ id: 1, name: 'Yonex Astrox 88D Pro', price: 3800000, inStock: 10 }, 1);
        assert.equal(added, true);
        assert.equal(cart.items.length, 1);
        assert.equal(cart.items[0].product.name, 'Yonex Astrox 88D Pro');

        // Thêm trùng -> tăng số lượng
        cart.addProduct({ id: 1, name: 'Yonex Astrox 88D Pro', price: 3800000 }, 2);
        assert.equal(cart.items[0].qty, 3);

        // unshift() thêm vào đầu
        const addedTop = cart.addProductToTop({ id: 2, name: 'Victor Thruster Ryuga II', price: 3200000, inStock: 5 }, 1);
        assert.equal(addedTop, true);
        assert.equal(cart.items.length, 2);
        assert.equal(cart.items[0].product.name, 'Victor Thruster Ryuga II');

        // pop() xóa phần tử cuối
        const popped = cart.removeLastProduct();
        assert.equal(popped.product.name, 'Yonex Astrox 88D Pro');
        assert.equal(cart.items.length, 1);

        // shift() xóa phần tử đầu
        const shifted = cart.removeFirstProduct();
        assert.equal(shifted.product.name, 'Victor Thruster Ryuga II');
        assert.equal(cart.items.length, 0);

        // Validate lỗi đầu vào (Zero Placeholders & Error Handling)
        assert.equal(cart.addProduct(null, 1), false);
        assert.equal(cart.addProduct({ name: 'Hỏng' }, 0), false);
        assert.equal(cart.addProduct({ name: 'Hỏng' }, -5), false);
    });

    await t.test('Bài 2 & 4: Tìm kiếm & lọc mảng (find, filter, some, every)', () => {
        const cart = new CartManager();
        cart.clearCart();
        cart.addProduct({ name: 'Li-Ning Aeronaut 9000C', price: 2070000, inStock: 50 }, 2);
        cart.addProduct({ name: 'Mizuno Fortius 11 Quick', price: 4100000, inStock: 5 }, 1);

        // find()
        const found = cart.findProductByName('Li-Ning Aeronaut 9000C');
        assert.ok(found);
        assert.equal(found.product.price, 2070000);
        assert.equal(cart.findProductByName('Không có'), undefined);

        // some()
        assert.equal(cart.hasProduct('Mizuno'), true);
        assert.equal(cart.hasProduct('Adidas'), false);

        // every()
        assert.equal(cart.isAllAvailable(), true);

        // filter() xóa sản phẩm
        const removed = cart.removeProduct('Li-Ning Aeronaut 9000C');
        assert.equal(removed, true);
        assert.equal(cart.items.length, 1);
        assert.equal(cart.items[0].product.name, 'Mizuno Fortius 11 Quick');
    });

    await t.test('Bài 5: Duyệt, chuyển đổi & tính toán (forEach, map, reduce, sort)', () => {
        const cart = new CartManager();
        cart.clearCart();
        cart.addProduct({ name: 'Vợt Đắt', price: 5000000 }, 2); // 10.000.000 đ
        cart.addProduct({ name: 'Vợt Rẻ', price: 1000000 }, 3);  // 3.000.000 đ

        // reduce() tính tổng tiền & số lượng
        assert.equal(cart.getSubTotal(), 13000000);
        assert.equal(cart.getTotalQuantity(), 5);

        // map() danh sách chuỗi
        const info = cart.getCartInfo();
        assert.equal(info.length, 2);
        assert.match(info[0], /Vợt Đắt x 2/);

        // updateProductQuantity()
        cart.updateProductQuantity('Vợt Đắt', 1);
        assert.equal(cart.getSubTotal(), 8000000);

        // sort() theo giá
        cart.sortItemsByPrice(true);
        assert.equal(cart.items[0].product.name, 'Vợt Rẻ');
        cart.sortItemsByPrice(false);
        assert.equal(cart.items[0].product.name, 'Vợt Đắt');
    });

    await t.test('Bài 7 & 8: Bất đồng bộ, AppError & Regex kiểm thực Voucher', async () => {
        const cart = new CartManager();
        cart.clearCart();
        cart.addProduct({ name: 'Aeronaut 9000C', price: 2000000 }, 1);

        // Regex Voucher: hợp lệ
        const res50 = cart.applyVoucher('FLASH50');
        assert.equal(res50.success, true);
        assert.equal(cart.getTotal(), 1000000);

        // Regex Voucher: ký tự đặc biệt không hợp lệ
        const resInvalidRegex = cart.applyVoucher('SALE@#$');
        assert.equal(resInvalidRegex.success, false);

        // Async syncCartWithServer
        const syncResult = await cart.syncCartWithServer();
        assert.ok(syncResult);

        // Centralized AppError
        const appErr = new AppError('Lỗi kiểm thử', 400, 'TEST_ERROR', ['Chi tiết 1']);
        assert.equal(appErr.statusCode, 400);
        const errResp = ErrorHandler.handle(appErr, 'Unit-Test');
        assert.equal(errResp.success, false);
        assert.equal(errResp.error.code, 'TEST_ERROR');
    });
});
