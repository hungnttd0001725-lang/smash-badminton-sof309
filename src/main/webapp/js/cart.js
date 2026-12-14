/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: CART
 * File: cart.js
 * Quản lý logic giỏ hàng (thêm, sửa, xóa, áp mã giảm giá, đồng bộ server).
 * Tích hợp toàn diện 8 bài học Web1044: Mảng đối tượng, push/unshift/pop/shift,
 * find/filter/some/every, forEach/map/reduce/sort.
 * ==============================================================================
 */

(function () {
'use strict';

const ResolvedModels = (typeof window !== 'undefined' && window.SmashModels) 
    ? window.SmashModels 
    : (typeof require !== 'undefined' ? require('./models.js') : {});
const ResolvedCart = ResolvedModels.Cart || (typeof Cart !== 'undefined' ? Cart : class {});

class CartManager {
    constructor() {
        this.cart = new ResolvedCart();
        this.init();
    }

    get items() {
        return this.cart.items;
    }

    set items(newItems) {
        this.cart.items = newItems;
    }

    init() {
        this.loadFromStorage();
        this.updateHeaderBadges();
    }

    loadFromStorage() {
        if (typeof window === 'undefined') return;
        const storage = window.SmashStorage || window.BadmintonStorage;
        if (!storage) return;

        const saved = storage.get(window.STORAGE_KEYS?.CART_DATA || 'user_cart', []);
        if (Array.isArray(saved)) {
            saved.forEach(itemData => {
                if (itemData && (itemData.product || itemData.name)) {
                    const prod = itemData.product || itemData;
                    this.cart.addItem(prod, itemData.quantity || itemData.qty || 1, itemData.tension, itemData.stringType);
                }
            });
        }
    }

    saveToStorage() {
        if (typeof window === 'undefined') return;
        const storage = window.SmashStorage || window.BadmintonStorage;
        if (storage) {
            storage.set(window.STORAGE_KEYS?.CART_DATA || 'user_cart', this.cart.items);
        }
        this.updateHeaderBadges();

        if (window.SmashEvents) {
            window.SmashEvents.emit(window.SYSTEM_EVENTS?.CART_UPDATED || 'cart:updated', {
                count: this.cart.getTotalCount(),
                total: this.cart.getTotalAmount()
            });
        }
    }

    updateHeaderBadges() {
        if (typeof document === 'undefined') return;
        const count = this.cart.getTotalCount();
        const badges = document.querySelectorAll('.cart-count, #cartBadge, .cart-counter, .cart-total-badge, .header-cart-badge');
        badges.forEach(badgeElement => {
            badgeElement.innerText = count;
            if (count > 0) {
                badgeElement.classList.remove('d-none');
                badgeElement.style.display = 'inline-flex';
            } else {
                badgeElement.classList.add('d-none');
                badgeElement.style.display = 'none';
            }
        });
    }

    /* ── A. Thêm sản phẩm vào giỏ (push) ── */
    addProduct(product, qty = 1) {
        if (!product || !product.name || qty <= 0) return false;
        const success = this.cart.addProduct(product, qty);
        if (success) {
            this.saveToStorage();
            this.notifyUser('Giỏ Hàng', `Đã thêm <strong>${product.name}</strong> vào giỏ hàng!`, 'success');
        }
        return success;
    }

    /* Thêm sản phẩm ưu tiên vào đầu giỏ (unshift) */
    unshiftProduct(product, qty = 1) {
        if (!product || !product.name || qty <= 0) return false;
        const success = this.cart.unshiftProduct(product, qty);
        if (success) {
            this.saveToStorage();
            this.notifyUser('Ưu Tiên', `Đã thêm <strong>${product.name}</strong> lên đầu giỏ hàng!`, 'info');
        }
        return success;
    }

    /* Xóa sản phẩm cuối (pop) */
    removeLastProduct() {
        const item = this.cart.popProduct();
        if (item) {
            this.saveToStorage();
            this.notifyUser('Giỏ Hàng', `Đã xóa sản phẩm cuối: <strong>${item.product.name}</strong>`, 'info');
        }
        return item;
    }

    /* Xóa sản phẩm đầu (shift) */
    removeFirstProduct() {
        const item = this.cart.shiftProduct();
        if (item) {
            this.saveToStorage();
            this.notifyUser('Giỏ Hàng', `Đã xóa sản phẩm đầu: <strong>${item.product.name}</strong>`, 'info');
        }
        return item;
    }

    /* ── B. Xóa sản phẩm khỏi giỏ theo tên hoặc ID (filter) ── */
    removeProduct(productName) {
        if (!productName) return false;
        const removed = this.cart.removeProduct(productName);
        if (removed) {
            this.saveToStorage();
            this.notifyUser('Xóa sản phẩm', `Đã gỡ <strong>${productName}</strong> khỏi giỏ hàng.`, 'warning');
        }
        return removed;
    }

    async removeItem(productId) {
        const pId = Number(productId);
        const target = this.cart.findItemById(pId);
        const name = target ? target.product.name : `#${pId}`;
        const removed = this.cart.removeItem(pId);

        if (removed) {
            this.saveToStorage();
            this.syncWithServer('delete', { id: pId });
            this.notifyUser('Xóa sản phẩm', `Đã xóa sản phẩm ${name} khỏi giỏ hàng.`, 'warning');
        }
        return removed;
    }

    /* ── C. Cập nhật số lượng mua (find) ── */
    updateProductQuantity(productName, qty) {
        const success = this.cart.updateProductQuantity(productName, qty);
        if (success) {
            this.saveToStorage();
            this.notifyUser('Cập nhật giỏ', `Đã cập nhật số lượng ${productName} thành công.`, 'info');
        }
        return success;
    }

    async updateQuantity(productId, newQty) {
        const pId = Number(productId);
        const success = this.cart.updateQuantity(pId, newQty);
        if (success) {
            this.saveToStorage();
            this.syncWithServer('update', { id: pId, quantity: newQty });
            this.notifyUser('Cập nhật giỏ hàng', `Số lượng sản phẩm đã cập nhật (${newQty} chiếc).`, 'info');
        }
        return success;
    }

    /* ── D. Tính tổng tiền giỏ hàng (reduce) ── */
    getTotal() {
        return this.cart.getTotal();
    }

    getSubtotal() {
        return this.cart.getSubtotal();
    }

    getTotalAmount() {
        return this.cart.getTotalAmount();
    }

    getFormattedTotal() {
        return this.cart.getFormattedTotal();
    }

    /* ── E. Trả về danh sách sản phẩm dưới dạng mảng chuỗi (map) ── */
    getProductList() {
        return this.cart.getProductList();
    }

    /* ── F. Kiểm tra toàn bộ còn hàng (every) ── */
    checkStockAvailability() {
        return this.cart.checkAllInStock();
    }

    /* ── G. Kiểm tra có sản phẩm vượt trần giá (some) ── */
    hasOverpricedItems(limit = 5000000) {
        return this.cart.hasOverpricedItems(limit);
    }

    /* ── H. Duyệt áp dụng giảm giá hàng loạt (forEach) ── */
    applyDiscountToAll(percent = 10) {
        this.cart.applyDiscountToAll(percent);
        this.saveToStorage();
    }

    /* ── I. Sắp xếp giỏ hàng theo giá (sort) ── */
    sortByPrice(ascending = true) {
        const sorted = this.cart.sortByPrice(ascending);
        this.saveToStorage();
        return sorted;
    }

    /* ── Thêm sản phẩm chi tiết kèm thông số căng cước & gọi API ── */
    async addItem(productIdOrProduct, quantity = 1, options = {}) {
        let product;
        if (typeof productIdOrProduct === 'object' && productIdOrProduct !== null) {
            product = productIdOrProduct;
        } else {
            const pId = Number(productIdOrProduct);
            if (!pId) return false;
            product = {
                id: pId,
                name: options.name || `Sản phẩm #${pId}`,
                price: Number(options.price) || 1650000,
                stock: 99
            };
        }

        const success = this.cart.addItem(product, quantity, options.tension, options.stringType);
        if (success) {
            this.saveToStorage();
            this.syncWithServer('add', { id: product.id, quantity });

            if (typeof window !== 'undefined' && window.BadmintonSound) {
                window.BadmintonSound.playSuccess();
            }

            this.notifyUser(
                'Giỏ Hàng Badminton',
                `Đã thêm thành công <strong>${product.name || 'sản phẩm'}</strong> vào giỏ hàng! 🏸`,
                'success'
            );
        }
        return success;
    }

    /* ── Áp dụng mã voucher giảm giá (Regex) ── */
    applyCoupon(code) {
        const cleanCode = String(code || '').trim().toUpperCase();
        if (!cleanCode) {
            this.notifyUser('Mã Giảm Giá', 'Vui lòng nhập mã ưu đãi hợp lệ.', 'warning');
            return false;
        }

        let discount = 0;
        const subtotal = this.cart.getSubtotal();

        if (/^FLASH(50|30|20)$/.test(cleanCode)) {
            const percent = Number(cleanCode.replace('FLASH', ''));
            discount = Math.round(subtotal * (percent / 100));
        } else if (cleanCode === 'SMASH2026' || cleanCode === 'VIP2026') {
            discount = 100000;
        } else if (cleanCode === 'FREESHIP') {
            discount = 35000;
        } else {
            this.notifyUser('Mã không hợp lệ', `Mã "${cleanCode}" không tồn tại hoặc đã hết hạn áp dụng.`, 'error');
            return false;
        }

        this.cart.couponCode = cleanCode;
        this.cart.discountAmount = discount;
        this.saveToStorage();

        this.notifyUser(
            'Áp dụng mã thành công 🎉',
            `Bạn được giảm ngay ${new Intl.NumberFormat('vi-VN').format(discount)} đồng trên tổng đơn hàng!`,
            'success'
        );
        return true;
    }

    clearCart() {
        this.cart.clear();
        this.saveToStorage();
        this.notifyUser('Giỏ hàng rỗng', 'Toàn bộ mục trong giỏ đã được làm trống.', 'info');
    }

    /* ── Tiện ích thông báo & đồng bộ ngầm ── */
    notifyUser(title, message, type = 'info') {
        if (typeof window === 'undefined') return;
        if (window.BadmintonToast) {
            if (typeof window.BadmintonToast[type] === 'function') {
                window.BadmintonToast[type](message, title);
            } else {
                window.BadmintonToast.show({ title, message, type });
            }
        } else if (window.SmashRenderer) {
            window.SmashRenderer.showToast({ title, message, type });
        }
    }

    async syncWithServer(action, payload = {}) {
        if (typeof window === 'undefined' || !window.fetch) return;
        try {
            const contextPath = window.location.pathname.startsWith('/badmintonshop.vn') ? '/badmintonshop.vn' : '';
            await fetch(`${contextPath}/cart`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: new URLSearchParams({ action, ...payload })
            });
        } catch (networkError) {
            if (typeof window !== 'undefined' && window.ErrorHandler) {
                window.ErrorHandler.handle(networkError, 'CartSyncServer');
            } else {
                console.warn('[CartSync] Ngoại lệ kết nối máy chủ, kích hoạt chế độ lưu trữ Offline:', networkError.message);
            }
        }
    }
}

if (typeof window !== 'undefined') {
    const defaultManager = new CartManager();
    window.BadmintonCartManager = CartManager;
    window.CartManager = window.CartManager || CartManager;
    window.SmashCart = defaultManager;
    window.BadmintonCart = defaultManager;
}

if (typeof module !== 'undefined' && module.exports) {
    module.exports = CartManager;
}
})();
