/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: RENDER
 * File: render.js
 * Quản lý vẽ động các thành phần giao diện (Thẻ sản phẩm, Toast thông báo, Modal).
 * ==============================================================================
 */

class UIRenderer {
    /**
     * Hiển thị thông báo Toast JavaScript rõ ràng, hiện đại bậc nhất
     * @param {Object} options
     * @param {string} options.title - Tiêu đề thông báo
     * @param {string} options.message - Nội dung chi tiết
     * @param {string} [options.type='success'] - 'success' | 'warning' | 'error' | 'info' | 'night' | 'day'
     * @param {number} [options.duration=5000] - Thời gian hiển thị (5 giây tự tắt)
     */
    static showToast({
        title = 'Thông báo hệ thống',
        message = '',
        type = 'success',
        duration = 5000
    } = {}) {
        let container = document.getElementById('smashToastContainer');
        if (!container) {
            container = document.createElement('div');
            container.id = 'smashToastContainer';
            container.style.cssText = `
                position: fixed;
                top: 24px;
                right: 24px;
                z-index: 99999;
                display: flex;
                flex-direction: column;
                gap: 12px;
                pointer-events: none;
                max-width: 420px;
                width: calc(100vw - 48px);
            `;
            document.body.appendChild(container);
        }

        const toast = document.createElement('div');
        toast.className = 'smash-toast-card';
        toast.style.cssText = `
            pointer-events: auto;
            border-radius: 16px;
            padding: 14px 18px;
            display: flex;
            align-items: flex-start;
            gap: 12px;
            box-shadow: 0 20px 40px -10px rgba(0, 0, 0, 0.6), 0 0 15px rgba(0, 245, 255, 0.2);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
            transform: translateX(120%);
            opacity: 0;
            border: 1.5px solid rgba(255, 255, 255, 0.15);
            font-family: system-ui, -apple-system, sans-serif;
            position: relative;
            overflow: hidden;
        `;

        let iconClass = 'bi-check-circle-fill';
        let bgGradient = 'linear-gradient(135deg, rgba(6, 78, 59, 0.95), rgba(15, 23, 42, 0.98))';
        let borderColor = '#10b981';
        let textColor = '#6ee7b7';

        switch (type) {
            case 'night':
                iconClass = 'bi-moon-stars-fill';
                bgGradient = 'linear-gradient(135deg, rgba(30, 27, 75, 0.95), rgba(15, 23, 42, 0.98))';
                borderColor = '#818cf8';
                textColor = '#c7d2fe';
                break;
            case 'day':
                iconClass = 'bi-brightness-high-fill';
                bgGradient = 'linear-gradient(135deg, rgba(254, 243, 199, 0.98), rgba(255, 255, 255, 0.98))';
                borderColor = '#f59e0b';
                textColor = '#b45309';
                toast.style.color = '#1e293b';
                break;
            case 'warning':
                iconClass = 'bi-exclamation-triangle-fill';
                bgGradient = 'linear-gradient(135deg, rgba(120, 53, 15, 0.95), rgba(15, 23, 42, 0.98))';
                borderColor = '#f59e0b';
                textColor = '#fde047';
                break;
            case 'error':
                iconClass = 'bi-x-octagon-fill';
                bgGradient = 'linear-gradient(135deg, rgba(127, 29, 29, 0.95), rgba(15, 23, 42, 0.98))';
                borderColor = '#ef4444';
                textColor = '#fca5a5';
                break;
            case 'info':
                iconClass = 'bi-info-circle-fill';
                bgGradient = 'linear-gradient(135deg, rgba(8, 51, 68, 0.95), rgba(15, 23, 42, 0.98))';
                borderColor = '#06b6d4';
                textColor = '#67e8f9';
                break;
            default:
                break;
        }

        toast.style.background = bgGradient;
        toast.style.borderColor = borderColor;

        toast.innerHTML = `
            <div style="font-size: 1.45rem; color: ${textColor}; line-height: 1; margin-top: 2px;">
                <i class="bi ${iconClass}"></i>
            </div>
            <div style="flex: 1; min-width: 0;">
                <div style="font-weight: 800; font-size: 0.92rem; color: ${type === 'day' ? '#0f172a' : '#ffffff'}; margin-bottom: 2px;">${title}</div>
                <div style="font-size: 0.84rem; color: ${type === 'day' ? '#334155' : 'rgba(255,255,255,0.85)'}; line-height: 1.35;">${message}</div>
            </div>
            <button type="button" class="btn-close-toast" style="background: none; border: none; color: rgba(255,255,255,0.6); font-size: 1.1rem; cursor: pointer; padding: 0; line-height: 1;">
                <i class="bi bi-x"></i>
            </button>
            <div class="toast-progress" style="position: absolute; bottom: 0; left: 0; height: 3px; background: ${borderColor}; width: 100%; transition: width ${duration}ms linear;"></div>
        `;

        container.appendChild(toast);

        // Animation slide in
        requestAnimationFrame(() => {
            toast.style.transform = 'translateX(0)';
            toast.style.opacity = '1';
            const progress = toast.querySelector('.toast-progress');
            if (progress) {
                setTimeout(() => { progress.style.width = '0%'; }, 50);
            }
        });

        // Close button
        const closeBtn = toast.querySelector('.btn-close-toast');
        const dismiss = () => {
            toast.style.transform = 'translateX(120%)';
            toast.style.opacity = '0';
            setTimeout(() => toast.remove(), 350);
        };
        if (closeBtn) closeBtn.addEventListener('click', dismiss);

        setTimeout(dismiss, duration);
    }

    /**
     * Render thẻ sản phẩm giống hệt giao diện mẫu của người dùng
     */
    static renderProductCard(p, contextPath = '') {
        const formattedPrice = new Intl.NumberFormat('vi-VN').format(p.price || 0) + ' đồng';
        return `
            <div class="col-sm-6 col-md-4 col-xl-3 mb-4 product-item-col" data-brand="${p.brand || ''}" data-price="${p.price || 0}">
                <div class="product-card-custom h-100 position-relative" style="background: #0f172a; border: 1.5px solid rgba(255, 255, 255, 0.08); border-radius: 18px; overflow: hidden; transition: all 0.25s ease;">
                    <div class="p-2 position-absolute top-0 start-0 z-2">
                        <span class="badge bg-success text-white fw-bold px-2 py-1 rounded-pill" style="font-size: 0.68rem;">
                            <i class="bi bi-shield-check me-1"></i>VIP 2026
                        </span>
                    </div>
                    <div class="p-2 position-absolute top-0 end-0 z-2">
                        <button type="button" class="btn btn-sm btn-icon-wishlist text-white-50 p-1 border-0 bg-transparent">
                            <i class="bi bi-heart fs-6"></i>
                        </button>
                    </div>

                    <!-- Ảnh sản phẩm -->
                    <a href="${contextPath}/product-detail?id=${p.id}" class="d-block product-img-wrapper text-center p-4 position-relative" style="background: radial-gradient(circle, #1e293b 0%, #0b1120 100%);">
                        <img src="${p.imgUrl || contextPath + '/assets/img/default-racket.png'}" 
                             alt="${p.name}" 
                             class="img-fluid" 
                             style="max-height: 180px; object-fit: contain; transition: transform 0.3s ease;">
                    </a>

                    <!-- Nội dung thẻ -->
                    <div class="p-3">
                        <div class="d-flex align-items-center gap-1.5 mb-2">
                            <span class="badge bg-dark border text-light px-2 py-0.5 rounded-pill" style="font-size: 0.72rem;">${p.brand || 'Vợt Cầu Lông'}</span>
                            <span class="badge bg-secondary-subtle text-secondary px-2 py-0.5 rounded-pill" style="font-size: 0.7rem;">${p.racketType || 'Cân bằng'}</span>
                        </div>
                        <h6 class="fw-bold text-white text-truncate mb-2" title="${p.name}" style="font-size: 0.92rem;">
                            <a href="${contextPath}/product-detail?id=${p.id}" class="text-white text-decoration-none">${p.name}</a>
                        </h6>
                        <div class="d-flex align-items-center gap-1 text-warning mb-2" style="font-size: 0.75rem;">
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <span class="text-secondary ms-1">(${p.reviewCount || 15})</span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mt-3 pt-2 border-top border-secondary border-opacity-25">
                            <span class="fw-black font-mono fs-6 text-success" style="color: #10b981 !important;">
                                ${formattedPrice}
                            </span>
                            <button type="button" 
                                    class="btn btn-sm btn-quick-cart text-white rounded-3 p-2 px-2.5" 
                                    onclick="window.SmashCart ? window.SmashCart.addItem(${p.id}) : null"
                                    style="background: #10b981; border: none;" 
                                    title="Thêm vào giỏ">
                                <i class="bi bi-cart-plus-fill"></i>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        `;
    }
}

const BadmintonToast = {
    show: (opts) => UIRenderer.showToast(opts),
    success: (msg, title = 'THÀNH CÔNG') => UIRenderer.showToast({ title, message: msg, type: 'success' }),
    error: (msg, title = 'LỖI') => UIRenderer.showToast({ title, message: msg, type: 'error' }),
    warning: (msg, title = 'CHÚ Ý') => UIRenderer.showToast({ title, message: msg, type: 'warning' }),
    info: (msg, title = 'THÔNG BÁO') => UIRenderer.showToast({ title, message: msg, type: 'info' }),
    day: (msg, title = 'BAN NGÀY (V1)') => UIRenderer.showToast({ title, message: msg, type: 'day' }),
    night: (msg, title = 'BAN ĐÊM (V2)') => UIRenderer.showToast({ title, message: msg, type: 'night' })
};

if (typeof window !== 'undefined') {
    window.SmashRenderer = UIRenderer;
    window.BadmintonRenderer = UIRenderer;
    window.BadmintonToast = BadmintonToast;
    window.BadmintonToastNotification = BadmintonToast;
}

