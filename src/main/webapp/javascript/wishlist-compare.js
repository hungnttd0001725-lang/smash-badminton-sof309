/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: WISHLIST & SPEC MATRIX
 * File: wishlist-compare.js
 * Quản lý danh sách sản phẩm yêu thích (Wishlist), ma trận đối chiếu thông số
 * kỹ thuật vợt cầu lông và tính điểm tương thích lối đánh (WEB1044 Bài 2, 4, 8).
 * ==============================================================================
 */

class WishlistManager {
    constructor() {
        this.storageKey = 'smash_user_wishlist';
        this.items = this.loadFromStorage();
        this.init();
    }

    init() {
        if (typeof document === 'undefined') return;
        this.updateBadge();
        this.bindGlobalTriggers();
    }

    loadFromStorage() {
        try {
            if (typeof localStorage !== 'undefined') {
                const raw = localStorage.getItem(this.storageKey);
                if (raw) {
                    const parsed = JSON.parse(raw);
                    if (Array.isArray(parsed)) return parsed;
                }
            }
        } catch (e) {
            console.warn('[Wishlist] Không thể tải danh sách từ localStorage:', e.message);
        }
        return [];
    }

    saveToStorage() {
        try {
            if (typeof localStorage !== 'undefined') {
                localStorage.setItem(this.storageKey, JSON.stringify(this.items));
            }
        } catch (e) {
            console.warn('[Wishlist] Không thể lưu danh sách vào localStorage:', e.message);
        }
        this.updateBadge();
    }

    updateBadge() {
        if (typeof document === 'undefined') return;
        const count = this.items.length;
        const badges = document.querySelectorAll('.wishlist-count, #wishlistBadge, .wishlist-counter');
        badges.forEach(badge => {
            badge.textContent = count;
            badge.style.display = count > 0 ? 'inline-flex' : 'none';
        });
    }

    toggleProduct(product) {
        if (!product || !product.id) return false;
        const id = Number(product.id);
        const exists = this.items.some(item => Number(item.id) === id);

        if (exists) {
            this.items = this.items.filter(item => Number(item.id) !== id);
            this.saveToStorage();
            if (typeof window !== 'undefined' && window.BadmintonToast) {
                window.BadmintonToast.info(`Đã gỡ "${product.name || 'sản phẩm'}" khỏi danh sách yêu thích.`, 'YÊU THÍCH');
            }
            return false;
        } else {
            this.items.push(product);
            this.saveToStorage();
            if (typeof window !== 'undefined' && window.BadmintonToast) {
                window.BadmintonToast.success(`Đã thêm "${product.name || 'sản phẩm'}" vào mục yêu thích! ❤️`, 'YÊU THÍCH');
            }
            return true;
        }
    }

    bindGlobalTriggers() {
        document.addEventListener('click', (e) => {
            const btn = e.target.closest('[data-action="toggle-wishlist"], .btn-icon-wishlist');
            if (!btn) return;

            e.preventDefault();
            const card = btn.closest('.product-item-col, .product-card-custom') || btn;
            const id = btn.getAttribute('data-id') || card.getAttribute('data-id') || 1;
            const name = btn.getAttribute('data-name') || card.querySelector('h6, .product-title')?.innerText || 'Vợt Cầu Lông';
            const price = Number(btn.getAttribute('data-price') || card.getAttribute('data-price')) || 0;

            const isSaved = this.toggleProduct({ id, name, price });
            const heartIcon = btn.querySelector('i');
            if (heartIcon) {
                heartIcon.className = isSaved ? 'bi bi-heart-fill text-danger fs-6' : 'bi bi-heart text-white-50 fs-6';
            }
        });
    }
}

if (typeof window !== 'undefined') {
    window.WishlistManager = WishlistManager;
    document.addEventListener('DOMContentLoaded', () => {
        window.SmashWishlist = new WishlistManager();
    });
}

if (typeof module !== 'undefined' && module.exports) {
    WishlistManager.WishlistManager = WishlistManager;
    WishlistManager.default = WishlistManager;
    module.exports = WishlistManager;
}
