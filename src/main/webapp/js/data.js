/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: DATA
 * File: data.js
 * Quản lý API endpoints, dữ liệu mặc định và lớp giao tiếp mạng (HTTP Client).
 * ==============================================================================
 */

const APP_CONFIG = {
    BASE_URL: (function() {
        if (typeof window === 'undefined') return '';
        const path = window.location.pathname;
        const ctx = path.substring(0, path.indexOf('/', 1));
        return (ctx && ctx.length > 1) ? ctx : '';
    })(),
    PRICE_STEP: 200000,         // Bước nhảy thanh trượt giá 200.000 đồng (200K)
    PRICE_MIN: 200000,          // Giá Min thanh kéo ban đầu: 200.000 đồng
    PRICE_MAX: 6000000,         // Giá Max thanh kéo ban đầu: 6.000.000 đồng (như ảnh 2)
    PRICE_ABSOLUTE_MAX: 10000000 // Trần giá tối đa
};

const API_ENDPOINTS = {
    AI_COPILOT: `${APP_CONFIG.BASE_URL}/api/ai-copilot`,
    CART_API: `${APP_CONFIG.BASE_URL}/cart`,
    PRODUCTS_API: `${APP_CONFIG.BASE_URL}/products`,
    SWITCH_VERSION: `${APP_CONFIG.BASE_URL}/switch-version`,
    PROVINCES: `${APP_CONFIG.BASE_URL}/api/provinces`
};

/**
 * Lớp gọi API với CSRF và xử lý phản hồi an toàn
 */
class ApiService {
    static getCsrfToken() {
        const meta = document.querySelector('meta[name="csrf-token"]') 
                  || document.querySelector('input[name="csrfToken"]');
        return meta ? (meta.content || meta.value) : '';
    }

    /**
     * Gửi yêu cầu GET
     */
    static async get(url, params = {}) {
        const u = new URL(url, window.location.origin);
        Object.keys(params).forEach(k => {
            if (params[k] !== undefined && params[k] !== null) {
                u.searchParams.append(k, params[k]);
            }
        });
        const resp = await fetch(u.toString(), {
            method: 'GET',
            headers: {
                'Accept': 'application/json, text/html, */*'
            }
        });
        return resp;
    }

    /**
     * Gửi yêu cầu POST dạng form hoặc JSON
     */
    static async post(url, data = {}, isJson = false) {
        const headers = {};
        let body;

        const csrf = this.getCsrfToken();
        if (csrf && !data.csrfToken) {
            data.csrfToken = csrf;
        }

        if (isJson) {
            headers['Content-Type'] = 'application/json; charset=UTF-8';
            body = JSON.stringify(data);
        } else {
            const formData = new URLSearchParams();
            Object.keys(data).forEach(k => formData.append(k, data[k]));
            headers['Content-Type'] = 'application/x-www-form-urlencoded; charset=UTF-8';
            body = formData.toString();
        }

        const resp = await fetch(url, {
            method: 'POST',
            headers: headers,
            body: body
        });
        return resp;
    }

    /**
     * Gọi API AI Copilot thông minh kèm ngữ cảnh trang
     */
    static async askAiCopilot(query, extraContext = {}) {
        const payload = {
            query: query,
            currentPage: window.location.pathname,
            pageTitle: document.title,
            ...extraContext
        };
        try {
            const resp = await this.post(API_ENDPOINTS.AI_COPILOT, payload, false);
            if (!resp.ok) throw new Error(`HTTP ${resp.status}`);
            return await resp.json();
        } catch (err) {
            console.error('[API] Lỗi gọi AI Copilot:', err);
            return {
                reply: 'Xin lỗi bạn, hiện tại AI Copilot đang bảo trì kết nối cơ sở dữ liệu. Bạn có thể sử dụng thanh tìm kiếm hoặc liên hệ Hotline để được hỗ trợ tức thì!',
                suggestions: ['Tìm vợt công', 'Xem giỏ hàng', 'Cách đặt hàng']
            };
        }
    }
}

// Showroom Danh sách cửa hàng toàn quốc
const SHOWROOMS = [
    { id: 1, name: 'Chi nhánh Hà Nội - Smash Hoàn Kiếm', address: '123 Phố Huế, P. Phạm Đình Hổ, Q. Hai Bà Trưng, Hà Nội', lat: 21.0168, lng: 105.8522, phone: '024.3988.6677' },
    { id: 2, name: 'Chi nhánh TP.HCM - Smash Quận 1', address: '456 Lê Lợi, P. Bến Nghé, Quận 1, TP. Hồ Chí Minh', lat: 10.7769, lng: 106.7009, phone: '028.3822.8899' },
    { id: 3, name: 'Chi nhánh Đà Nẵng - Smash Hải Châu', address: '78 Nguyễn Văn Linh, P. Nam Dương, Q. Hải Châu, Đà Nẵng', lat: 16.0611, lng: 108.2178, phone: '0236.3655.4433' }
];

if (typeof window !== 'undefined') {
    window.APP_CONFIG = APP_CONFIG;
    window.API_ENDPOINTS = API_ENDPOINTS;
    window.SmashApi = ApiService;
    window.BadmintonApi = ApiService;
    window.ApiService = ApiService;
    window.SHOWROOMS = SHOWROOMS;
}
