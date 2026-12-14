/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: EVENTS
 * File: events.js
 * Quản lý Event Bus giao tiếp sự kiện bất đồng bộ giữa các thành phần giao diện.
 * ==============================================================================
 */

class EventBus {
    constructor() {
        this.listeners = new Map();
    }

    /**
     * Đăng ký lắng nghe sự kiện
     * @param {string} event - Tên sự kiện
     * @param {Function} callback - Hàm xử lý
     */
    on(event, callback) {
        if (!this.listeners.has(event)) {
            this.listeners.set(event, new Set());
        }
        this.listeners.get(event).add(callback);
        // Trả về hàm hủy đăng ký nhanh
        return () => this.off(event, callback);
    }

    /**
     * Hủy đăng ký lắng nghe
     */
    off(event, callback) {
        if (this.listeners.has(event)) {
            this.listeners.get(event).delete(callback);
        }
    }

    /**
     * Phát sự kiện kèm dữ liệu
     * @param {string} event - Tên sự kiện
     * @param {*} data - Dữ liệu truyền đi
     */
    emit(event, data) {
        if (this.listeners.has(event)) {
            this.listeners.get(event).forEach(cb => {
                try {
                    cb(data);
                } catch (err) {
                    console.error(`[EventBus] Lỗi xử lý callback sự kiện '${event}':`, err);
                }
            });
        }
    }
}

// Khởi tạo EventBus dùng chung toàn website
const smashEvents = new EventBus();

// Danh mục tên sự kiện chuẩn
const SYSTEM_EVENTS = {
    THEME_CHANGED: 'theme:changed',           // Khi người dùng bấm nút Mặt trời / Mặt trăng
    CART_UPDATED: 'cart:updated',             // Khi số lượng hoặc giá trị giỏ hàng thay đổi
    CART_ITEM_ADDED: 'cart:item-added',       // Khi thêm sản phẩm mới
    CART_ITEM_REMOVED: 'cart:item-removed',   // Khi xóa sản phẩm
    PRICE_SLIDER_MOVED: 'price:slider-moved', // Khi rê chuột/kéo thanh trượt khoảng giá
    FILTER_APPLIED: 'filter:applied',         // Khi bấm lọc
    FILTER_RESET: 'filter:reset',             // Khi bấm xóa bộ lọc
    TOAST_SHOW: 'toast:show',                 // Yêu cầu hiển thị thông báo JavaScript
    LOCATION_FOUND: 'location:found',         // Khi lấy được vị trí GPS
    AI_MESSAGE_SENT: 'ai:message-sent',       // Khi gửi tin nhắn tới AI
    AI_REPLY_RECEIVED: 'ai:reply-received'    // Khi nhận phản hồi từ AI Copilot
};

if (typeof window !== 'undefined') {
    window.SmashEvents = smashEvents;
    window.SYSTEM_EVENTS = SYSTEM_EVENTS;
}
