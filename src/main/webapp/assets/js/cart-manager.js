/**
 * Quản lý giỏ hàng chuẩn giáo trình Web1044 (8 bài học thực tế, cực kỳ đơn giản)
 * Áp dụng triệt để: Xử lý lỗi toàn hệ thống, không nuốt lỗi, xử lý biên an toàn.
 */

class CartManager {
    constructor() {
        this.items = this.loadFromStorage();
        this.discountRate = 0;
        this.appliedVoucherCode = '';
    }

    // ========================================================================
    // BÀI 1 & BÀI 3: THÊM & XÓA PHẦN TỬ (push, unshift, pop, shift)
    // ========================================================================

    addProduct(product, qty = 1) {
        if (!product || !product.name) {
            this.handleError("Thông tin sản phẩm không hợp lệ.", 400, "INVALID_PRODUCT");
            return false;
        }

        const quantity = Number(qty);
        if (isNaN(quantity) || quantity <= 0) {
            this.handleError("Số lượng thêm vào phải lớn hơn 0.", 400, "INVALID_QUANTITY");
            return false;
        }

        const found = this.items.find(item => item.product.name.trim().toLowerCase() === product.name.trim().toLowerCase());
        if (found) {
            found.qty += quantity;
        } else {
            this.items.push({
                product: {
                    id: product.id || Date.now(),
                    name: product.name.trim(),
                    price: Number(product.price) || 0,
                    image: product.image || 'assets/img/products/badminton-default.png',
                    brand: product.brand || 'LI-NING',
                    category: product.category || 'Vợt Cầu Lông',
                    balance: product.balance || 'Cân bằng',
                    weight: product.weight || '3U (85-89g)',
                    stiffness: product.stiffness || 'Trung bình',
                    inStock: product.inStock !== undefined ? Number(product.inStock) : 90
                },
                qty: quantity
            });
        }

        this.saveToStorage();
        return true;
    }

    addProductToTop(product, qty = 1) {
        if (!product || !product.name || qty <= 0) return false;
        const found = this.items.find(item => item.product.name.trim().toLowerCase() === product.name.trim().toLowerCase());
        if (found) {
            found.qty += Number(qty);
        } else {
            this.items.unshift({
                product: { ...product, price: Number(product.price) || 0 },
                qty: Number(qty)
            });
        }
        this.saveToStorage();
        return true;
    }

    removeLastProduct() {
        if (this.items.length === 0) return null;
        const removed = this.items.pop();
        this.saveToStorage();
        return removed;
    }

    removeFirstProduct() {
        if (this.items.length === 0) return null;
        const removed = this.items.shift();
        this.saveToStorage();
        return removed;
    }

    // ========================================================================
    // BÀI 2 & BÀI 4: TÌM KIẾM, LỌC & ĐỐI TƯỢNG (find, filter, some, every)
    // ========================================================================

    findProductByName(productName) {
        if (!productName) return undefined;
        return this.items.find(item => item.product.name.trim().toLowerCase() === productName.trim().toLowerCase());
    }

    removeProduct(productName) {
        if (!productName) return false;
        const initialCount = this.items.length;
        this.items = this.items.filter(item => item.product.name.trim().toLowerCase() !== productName.trim().toLowerCase());
        const isRemoved = this.items.length < initialCount;
        if (isRemoved) this.saveToStorage();
        return isRemoved;
    }

    hasProduct(keyword) {
        if (!keyword) return false;
        return this.items.some(item => item.product.name.toLowerCase().includes(keyword.trim().toLowerCase()));
    }

    isAllAvailable() {
        if (this.items.length === 0) return true;
        return this.items.every(item => item.product.inStock >= item.qty);
    }

    // ========================================================================
    // BÀI 5: DUYỆT, CHUYỂN ĐỔI & TÍNH TOÁN (forEach, map, reduce, sort)
    // ========================================================================

    printCartDetails() {
        this.items.forEach((item, index) => {
            console.log(`${index + 1}. ${item.product.name} x ${item.qty} = ${(item.product.price * item.qty).toLocaleString('vi-VN')} đồng`);
        });
    }

    updateProductQuantity(productName, qty) {
        const found = this.findProductByName(productName);
        if (!found) {
            this.handleError(`Không tìm thấy sản phẩm: ${productName}`, 404, "PRODUCT_NOT_FOUND");
            return false;
        }

        const quantity = Number(qty);
        if (quantity <= 0) {
            return this.removeProduct(productName);
        }

        found.qty = quantity;
        this.saveToStorage();
        return true;
    }

    getCartInfo() {
        return this.items.map(item => `${item.product.name} x ${item.qty} = ${(item.product.price * item.qty).toLocaleString('vi-VN')} đồng`);
    }

    getSubTotal() {
        return this.items.reduce((totalAmount, item) => totalAmount + (item.product.price * item.qty), 0);
    }

    getTotalQuantity() {
        return this.items.reduce((totalQuantity, item) => totalQuantity + item.qty, 0);
    }

    // ========================================================================
    // BÀI 8: KIỂM THỰC DỮ LIỆU & REGEX (Voucher validation)
    // ========================================================================

    applyVoucher(code) {
        const clean = (code || '').trim().toUpperCase();
        
        // Regex kiểm tra định dạng mã voucher (chỉ gồm chữ hoa và số, dài 4-15 ký tự)
        const voucherRegex = /^[A-Z0-9]{4,15}$/;
        if (!voucherRegex.test(clean)) {
            this.discountRate = 0;
            this.appliedVoucherCode = '';
            return { success: false, message: 'Định dạng mã ưu đãi không hợp lệ.' };
        }

        if (clean === 'FLASH50') {
            this.discountRate = 0.5;
            this.appliedVoucherCode = 'FLASH50';
            return { success: true, message: 'Áp dụng mã FLASH50: Giảm 50%!' };
        } else if (clean === 'SALE30') {
            this.discountRate = 0.3;
            this.appliedVoucherCode = 'SALE30';
            return { success: true, message: 'Áp dụng mã SALE30: Giảm 30%!' };
        } else if (clean === 'VOTCAULONG10') {
            this.discountRate = 0.1;
            this.appliedVoucherCode = 'VOTCAULONG10';
            return { success: true, message: 'Áp dụng mã VOTCAULONG10: Giảm 10%!' };
        }

        this.discountRate = 0;
        this.appliedVoucherCode = '';
        return { success: false, message: 'Mã ưu đãi không tồn tại hoặc đã hết hạn.' };
    }

    getDiscountAmount() {
        return Math.round(this.getSubTotal() * this.discountRate);
    }

    getTotal() {
        return Math.max(0, this.getSubTotal() - this.getDiscountAmount());
    }

    sortItemsByPrice(ascending = true) {
        this.items.sort((a, b) => ascending ? a.product.price - b.product.price : b.product.price - a.product.price);
        this.saveToStorage();
        return this.items;
    }

    clearCart() {
        this.items = [];
        this.discountRate = 0;
        this.appliedVoucherCode = '';
        this.saveToStorage();
    }

    // ========================================================================
    // BÀI 7: BẤT ĐỒNG BỘ & LƯU TRỮ AN TOÀN (Async/Await & Centralized Error)
    // ========================================================================

    async syncCartWithServer(apiEndpoint = '/cart/sync') {
        try {
            const payload = {
                items: this.items.map(item => ({ id: item.product.id, qty: item.qty })),
                voucher: this.appliedVoucherCode
            };

            if (typeof fetch === 'function') {
                const response = await fetch(apiEndpoint, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(payload)
                });
                if (!response.ok) {
                    throw new Error(`Đồng bộ máy chủ thất bại: HTTP ${response.status}`);
                }
                return await response.json();
            }
            return { success: true, localOnly: true };
        } catch (error) {
            return this.handleError(error.message, 500, "SYNC_FAILED");
        }
    }

    saveToStorage() {
        try {
            if (typeof window !== 'undefined' && window.localStorage) {
                localStorage.setItem('BADMINTON_SHOP_CART', JSON.stringify(this.items));
                window.dispatchEvent(new Event('cartUpdated'));
            }
        } catch (e) {
            this.handleError("Không thể lưu giỏ hàng vào trình duyệt.", 500, "STORAGE_WRITE_ERROR");
        }
    }

    loadFromStorage() {
        try {
            if (typeof window !== 'undefined' && window.localStorage) {
                const raw = localStorage.getItem('BADMINTON_SHOP_CART');
                if (raw) {
                    const parsed = JSON.parse(raw);
                    if (Array.isArray(parsed)) return parsed;
                }
            }
        } catch (e) {
            this.handleError("Không thể đọc dữ liệu giỏ hàng đã lưu.", 500, "STORAGE_READ_ERROR");
        }

        return [
            {
                product: {
                    id: 101,
                    name: 'Li-Ning Aeronaut 9000C',
                    brand: 'LI-NING',
                    category: 'Vợt Cầu Lông Li-Ning',
                    price: 2070000,
                    image: 'assets/img/products/lining-aeronaut-9000c.png',
                    balance: 'Cân bằng',
                    weight: '5U (75-79g)',
                    stiffness: 'Trung bình',
                    inStock: 90
                },
                qty: 1
            }
        ];
    }

    handleError(message, statusCode, errorCode) {
        if (typeof window !== 'undefined' && window.ErrorHandler) {
            return window.ErrorHandler.handle({ message, statusCode, errorCode }, 'CartManager');
        }
        console.warn(`[CartManager] [${errorCode} - ${statusCode}]: ${message}`);
        return { success: false, error: { code: errorCode, message } };
    }
}

if (typeof module !== 'undefined' && module.exports) {
    module.exports = CartManager;
} else if (typeof window !== 'undefined') {
    window.CartManager = CartManager;
    window.cartManager = new CartManager();
}
