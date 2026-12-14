/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: STORAGE
 * File: storage.js
 * Quản lý LocalStorage & SessionStorage với cơ chế fallback và an toàn lỗi.
 * ==============================================================================
 */

class StorageService {
    constructor() {
        this.memoryFallback = new Map();
        this.prefix = 'smash_';
    }

    _isAvailable(type = 'localStorage') {
        try {
            const storage = window[type];
            const testKey = '__storage_test__';
            storage.setItem(testKey, testKey);
            storage.removeItem(testKey);
            return true;
        } catch (e) {
            return false;
        }
    }

    get(key, defaultValue = null) {
        const fullKey = this.prefix + key;
        try {
            if (this._isAvailable('localStorage')) {
                const item = window.localStorage.getItem(fullKey);
                if (item === null) return defaultValue;
                return JSON.parse(item);
            }
        } catch (e) {
            console.warn('[Storage] Lỗi đọc từ localStorage, chuyển sang bộ nhớ tạm:', e);
        }
        return this.memoryFallback.has(fullKey) ? this.memoryFallback.get(fullKey) : defaultValue;
    }

    set(key, value) {
        const fullKey = this.prefix + key;
        try {
            if (this._isAvailable('localStorage')) {
                window.localStorage.setItem(fullKey, JSON.stringify(value));
                return true;
            }
        } catch (e) {
            console.warn('[Storage] Lỗi ghi vào localStorage:', e);
        }
        this.memoryFallback.set(fullKey, value);
        return true;
    }

    remove(key) {
        const fullKey = this.prefix + key;
        try {
            if (this._isAvailable('localStorage')) {
                window.localStorage.removeItem(fullKey);
            }
        } catch (ignored) {}
        this.memoryFallback.delete(fullKey);
    }

    clear() {
        try {
            if (this._isAvailable('localStorage')) {
                Object.keys(window.localStorage).forEach(k => {
                    if (k.startsWith(this.prefix)) {
                        window.localStorage.removeItem(k);
                    }
                });
            }
        } catch (ignored) {}
        this.memoryFallback.clear();
    }
}

// Khởi tạo Singleton
const storage = new StorageService();

// Các Key chuẩn của toàn bộ hệ thống
const STORAGE_KEYS = {
    THEME_VERSION: 'site_version',         // 'v1' hoặc 'v2'
    CART_DATA: 'user_cart',                // Mảng sản phẩm giỏ hàng
    RECENT_SEARCHES: 'recent_searches',    // Lịch sử tìm kiếm
    WISHLIST: 'wishlist_ids',              // ID sản phẩm yêu thích
    PRICE_MIN: 'filter_price_min',         // Giá Min thanh trượt
    PRICE_MAX: 'filter_price_max',         // Giá Max thanh trượt
    LAST_LOCATION: 'user_location',        // Tọa độ người dùng
    AI_CHAT_HISTORY: 'ai_chat_history'     // Lịch sử chat AI
};

if (typeof window !== 'undefined') {
    window.SmashStorage = storage;
    window.STORAGE_KEYS = STORAGE_KEYS;
}
