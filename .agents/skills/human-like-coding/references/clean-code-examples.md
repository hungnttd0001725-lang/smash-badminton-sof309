# TÀI LIỆU THAM CHIẾU: CÁC MẪU CODE "CHUẨN NGƯỜI VIẾT" (CLEAN CODE)

> Agent bắt buộc học theo pattern, cách ngắt dòng, mức độ viết comment và phong cách xử lý logic từ các file mẫu này trong toàn bộ phiên làm việc.

---

### Mẫu 1: Domain Model Java (OOP Clean Architecture)
**File**: `src/main/java/com/javaweb/model/CartItem.java`
- Đặt tên thuộc tính rõ ràng (`product`, `quantity`).
- Không comment thừa thãi, getters/setters tinh gọn.
- Xử lý tính toán giá trị phụ thuộc (`getTotalPrice`) ngay trong domain model:

```java
package com.javaweb.model;

import java.io.Serializable;

public class CartItem implements Serializable {
    private static final long serialVersionUID = 1L;

    private SanPham product;
    private int quantity;

    public CartItem() {
    }

    public CartItem(SanPham product, int quantity) {
        this.product = product;
        this.quantity = quantity;
    }

    public SanPham getProduct() {
        return product;
    }

    public void setProduct(SanPham product) {
        this.product = product;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = Math.max(0, quantity);
    }

    public double getTotalPrice() {
        if (product == null) return 0.0;
        return product.getGiaBan() * quantity;
    }
}
```

---

### Mẫu 2: Logic Client JavaScript (ES6 Array Methods)
**File**: `src/main/webapp/assets/js/cart-manager.js`
- Sử dụng đúng phương thức mảng ES6: `.find()`, `.filter()`, `.reduce()`, `.map()`.
- Comment CHỈ nhằm giải thích nghiệp vụ hoặc bài toán, không viết comment mô tả lại cú pháp hiển nhiên.
- Validate đầu vào ngắn gọn, xử lý biên (edge cases) chắc chắn:

```javascript
class CartManager {
    constructor() {
        this.items = this.loadFromStorage();
        this.discountRate = 0;
        this.appliedVoucherCode = '';
    }

    addProduct(product, qty = 1) {
        if (!product || !product.name || qty <= 0) return false;

        const found = this.items.find(item => item.product.name.trim().toLowerCase() === product.name.trim().toLowerCase());
        if (found) {
            found.qty += qty;
        } else {
            this.items.push({
                product: { ...product, price: Number(product.price) || 0 },
                qty
            });
        }
        this.saveToStorage();
        return true;
    }

    removeProduct(productName) {
        const initialCount = this.items.length;
        this.items = this.items.filter(item => item.product.name.trim().toLowerCase() !== (productName || '').trim().toLowerCase());
        const isRemoved = this.items.length < initialCount;
        if (isRemoved) this.saveToStorage();
        return isRemoved;
    }

    getSubTotal() {
        return this.items.reduce((sum, item) => sum + (item.product.price * item.qty), 0);
    }

    getTotal() {
        const discountAmount = Math.round(this.getSubTotal() * this.discountRate);
        return Math.max(0, this.getSubTotal() - discountAmount);
    }
}
```

---

### Mẫu 3: Automated Unit Test (Node.js Native Test Runner)
**File**: `tests/cart-manager.test.mjs`
- Test case rõ ràng theo từng kịch bản nghiệp vụ.
- Dùng `assert.equal()` và `assert.ok()` kiểm tra chính xác giá trị mong đợi.
- Không code lặp, dọn dẹp trạng thái trước mỗi bài test:

```javascript
import test from 'node:test';
import assert from 'node:assert/strict';
import CartManager from '../src/main/webapp/assets/js/cart-manager.js';

test('Kiểm thử CartManager', async (t) => {
    await t.test('Thêm sản phẩm và tính tổng tiền', () => {
        const cart = new CartManager();
        cart.clearCart();

        cart.addProduct({ name: 'Vợt Cầu Lông', price: 1000000 }, 2);
        assert.equal(cart.items.length, 1);
        assert.equal(cart.getSubTotal(), 2000000);

        cart.applyVoucher('FLASH50');
        assert.equal(cart.getTotal(), 1000000);
    });
});
```

