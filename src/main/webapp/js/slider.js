/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: SLIDER
 * File: slider.js
 * Bộ lọc thanh kéo khoảng giá Min - Max cách nhau 200K theo đúng mẫu giao diện.
 * ==============================================================================
 */

class PriceRangeSlider {
    /**
     * @param {Object} options
     * @param {string} options.containerId - ID vùng chứa thanh trượt
     * @param {number} [options.minPrice=200000] - Giá sàn (200.000 đồng)
     * @param {number} [options.maxPrice=6000000] - Giá trần mặc định (6.000.000 đồng)
     * @param {number} [options.step=200000] - Bước nhảy cách nhau 200K (200.000 đồng)
     * @param {Function} [options.onChange] - Hàm gọi khi giá thay đổi
     * @param {Function} [options.onReset] - Hàm gọi khi xóa bộ lọc
     */
    constructor({
        containerId = 'priceSliderContainer',
        minPrice = 200000,
        maxPrice = 6000000,
        step = 200000,
        onChange = null,
        onReset = null
    } = {}) {
        this.containerId = containerId;
        this.minPrice = Number(minPrice);
        this.maxPrice = Number(maxPrice);
        this.step = Number(step);
        this.currentMin = this.minPrice;
        this.currentMax = this.maxPrice;
        this.onChange = onChange;
        this.onReset = onReset;

        this.init();
    }

    formatVND(value) {
        return new Intl.NumberFormat('vi-VN').format(value) + ' đồng';
    }

    init() {
        const container = document.getElementById(this.containerId);
        if (!container) return;

        // Render HTML thanh kéo chuẩn xác như ảnh mẫu 2 của khách hàng
        container.innerHTML = `
            <div class="smash-price-slider-box my-3 p-3 rounded-4" style="background: rgba(15, 23, 42, 0.45); border: 1px solid rgba(255, 255, 255, 0.08);">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <span class="text-uppercase fw-bold text-white small" style="letter-spacing: 0.06em; font-size: 0.82rem;">
                        <i class="bi bi-sliders me-1 text-warning"></i>Khoảng Giá Tối Đa
                    </span>
                    <span class="badge bg-warning-subtle text-warning font-mono fw-bold px-2.5 py-1 rounded-pill" style="font-size: 0.75rem;">
                        Bước nhảy: ${this.formatVND(this.step)}
                    </span>
                </div>

                <!-- Thanh kéo Range Input -->
                <div class="position-relative py-2">
                    <input type="range" 
                           class="form-range smash-orange-range" 
                           id="maxPriceSliderInput"
                           min="${this.minPrice}" 
                           max="${this.maxPrice}" 
                           step="${this.step}" 
                           value="${this.currentMax}"
                           style="accent-color: #f97316; cursor: pointer; height: 7px; width: 100%;">
                    <div class="d-flex justify-content-between align-items-center mt-2 font-mono" style="font-size: 0.9rem;">
                        <span class="text-secondary fw-bold" id="sliderMinLabel">${this.formatVND(this.minPrice)}</span>
                        <span class="text-warning fw-black fs-6" id="sliderMaxLabel" style="color: #f97316 !important; text-shadow: 0 0 10px rgba(249, 115, 22, 0.5);">${this.formatVND(this.currentMax)}</span>
                    </div>
                </div>

                <!-- Nút Xóa Bộ Lọc (Hiển Thị Tất Cả) giống hệt ảnh mẫu 2 -->
                <button type="button" 
                        class="btn w-100 rounded-3 py-2 mt-3 fw-bold text-white d-flex align-items-center justify-content-center gap-2"
                        id="btnResetPriceSlider"
                        style="background: rgba(30, 41, 59, 0.9); border: 1.5px solid rgba(255, 255, 255, 0.15); font-size: 0.85rem; transition: all 0.25s ease;">
                    <i class="bi bi-arrow-repeat text-info fs-6"></i>
                    <span>Xóa Bộ Lọc (Hiển Thị Tất Cả)</span>
                </button>
            </div>
        `;

        this.bindEvents();
    }

    bindEvents() {
        const sliderInput = document.getElementById('maxPriceSliderInput');
        const maxLabel = document.getElementById('sliderMaxLabel');
        const resetBtn = document.getElementById('btnResetPriceSlider');

        if (!sliderInput) return;

        // Sự kiện rê chuột / kéo thay đổi giá trị theo thời gian thực
        const handleUpdate = (e) => {
            const val = Number(e.target.value);
            this.currentMax = val;
            if (maxLabel) {
                maxLabel.innerText = this.formatVND(val);
            }

            // Lưu vào Storage
            if (window.SmashStorage) {
                window.SmashStorage.set(window.STORAGE_KEYS.PRICE_MAX, val);
            }

            // Phát sự kiện qua EventBus
            if (window.SmashEvents) {
                window.SmashEvents.emit(window.SYSTEM_EVENTS.PRICE_SLIDER_MOVED, {
                    minPrice: this.currentMin,
                    maxPrice: val
                });
            }

            if (typeof this.onChange === 'function') {
                this.onChange(this.currentMin, val);
            }
        };

        sliderInput.addEventListener('input', handleUpdate);
        sliderInput.addEventListener('change', handleUpdate);

        // Nút đặt lại về giá trần mặc định 6.000.000 đồng
        if (resetBtn) {
            resetBtn.addEventListener('click', () => {
                sliderInput.value = this.maxPrice;
                this.currentMax = this.maxPrice;
                if (maxLabel) {
                    maxLabel.innerText = this.formatVND(this.maxPrice);
                }

                if (window.SmashStorage) {
                    window.SmashStorage.remove(window.STORAGE_KEYS.PRICE_MAX);
                }

                if (window.SmashEvents) {
                    window.SmashEvents.emit(window.SYSTEM_EVENTS.FILTER_RESET, {});
                }

                if (typeof this.onReset === 'function') {
                    this.onReset();
                } else if (typeof this.onChange === 'function') {
                    this.onChange(this.minPrice, this.maxPrice);
                }
            });

            // Hover effect cho nút reset
            resetBtn.addEventListener('mouseenter', () => {
                resetBtn.style.background = 'rgba(51, 65, 85, 1)';
                resetBtn.style.borderColor = '#38bdf8';
                resetBtn.style.transform = 'translateY(-1px)';
            });
            resetBtn.addEventListener('mouseleave', () => {
                resetBtn.style.background = 'rgba(30, 41, 59, 0.9)';
                resetBtn.style.borderColor = 'rgba(255, 255, 255, 0.15)';
                resetBtn.style.transform = 'none';
            });
        }
    }
}

if (typeof window !== 'undefined') {
    window.PriceRangeSlider = PriceRangeSlider;
    window.BadmintonPriceSlider = PriceRangeSlider;
}

