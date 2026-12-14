/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: COUNTDOWN & FLASH SALE
 * File: countdown.js (WEB1044 - Bài 5: DOM, Bài 6: Event, Bài 7: Timer/Date, Bài 8: Storage)
 * MÔ TẢ: Xử lý đồng hồ đếm ngược Flash Sale trên toàn bộ giao diện website.
 * QUY TẮC BẮT BUỘC: Khi mở trang web, Flash Sale CHỈ HIỂN THỊ khi Admin đã kích hoạt
 *                   và thiết lập giảm bao nhiêu % trong hệ thống, tuyệt đối không
 *                   tự động hiển thị khi chưa có lệnh từ Admin!
 * ==============================================================================
 */

class FlashSaleCountdown {
    constructor(containersOrSelector = ".countdown-box", options = {}) {
        // Thu thập danh sách các container đồng hồ trên toàn bộ giao diện (Hero Banner & Flash Sale Section)
        if (typeof containersOrSelector === "string") {
            this.containers = Array.from(document.querySelectorAll(containersOrSelector));
            if (this.containers.length === 0) {
                const el = document.getElementById(containersOrSelector.replace('#', ''));
                if (el) this.containers = [el];
            }
        } else if (Array.isArray(containersOrSelector)) {
            this.containers = containersOrSelector;
        } else if (containersOrSelector instanceof HTMLElement) {
            this.containers = [containersOrSelector];
        } else {
            this.containers = Array.from(document.querySelectorAll(".countdown-box, .banner-hero-clock, .flash-sale-countdown-mount"));
        }

        this.timerInterval = null;
        this.options = options;

        this.init();
    }

    init() {
        // Kiểm tra xem Admin đã kích hoạt Flash Sale trong hệ thống chưa (WEB1044 Bài 8: LocalStorage)
        const isActive = localStorage.getItem("flash_sale_active") === "true";
        const storedTarget = localStorage.getItem("flash_sale_target_time");
        const now = Date.now();

        // NẾU ADMIN CHƯA KÍCH HOẠT HOẶC ĐÃ HẾT HẠN -> ẨN TOÀN BỘ GIAO DIỆN FLASH SALE
        if (!isActive || !storedTarget || isNaN(parseInt(storedTarget, 10)) || parseInt(storedTarget, 10) <= now) {
            this.hideAllFlashSaleUI();
            return;
        }

        // KHI ADMIN ĐÃ KÍCH HOẠT -> HIỂN THỊ GIAO DIỆN VÀ BẮT ĐẦU ĐẾM NGƯỢC
        this.targetTime = parseInt(storedTarget, 10);
        this.targetDate = new Date(this.targetTime);
        this.discountPercent = localStorage.getItem("flash_sale_percent") || "50";
        this.voucherCode = localStorage.getItem("flash_sale_voucher") || "FLASHSALE50";
        this.saleTitle = localStorage.getItem("flash_sale_title") || "SIÊU SALE HÈ 2026";

        this.showAllFlashSaleUI();
        this.updateClock();

        if (this.timerInterval) clearInterval(this.timerInterval);
        this.timerInterval = setInterval(() => this.updateClock(), 1000);
    }

    /**
     * Ẩn toàn bộ các khối Flash Sale trên trang khi Admin chưa kích hoạt
     * (WEB1044 Bài 5: Thao tác style DOM)
     */
    hideAllFlashSaleUI() {
        const topBar = document.querySelector('.top-announcement-bar');
        if (topBar) topBar.style.display = 'none';

        const flashSections = document.querySelectorAll('.flash-sale-section, #flashSaleSection');
        flashSections.forEach(section => {
            section.style.display = 'none';
        });

        const bannerOverlays = document.querySelectorAll('.banner-countdown-overlay');
        bannerOverlays.forEach(overlay => {
            overlay.style.display = 'none';
        });
    }

    /**
     * Hiển thị toàn bộ giao diện Flash Sale khi Admin đã kích hoạt
     */
    showAllFlashSaleUI() {
        // 1. Cập nhật và hiển thị Top Announcement Bar
        const topBar = document.querySelector('.top-announcement-bar');
        if (topBar) {
            topBar.style.display = 'flex';
            topBar.innerHTML = `
                🔥 <strong>${this.saleTitle}</strong> – GIẢM ĐẾN <span class="badge bg-warning text-dark mx-1 fw-bold">${this.discountPercent}%</span> – Mã: 
                <span class="badge bg-danger text-white mx-1 font-mono">${this.voucherCode}</span>
                <span class="ms-2 d-none d-lg-inline">(Còn: <strong id="topAnnouncementCountdown">--:--:--</strong>)</span>
                <span class="ms-3 d-none d-sm-inline">MUA NGAY <i class="bi bi-arrow-right"></i></span>
            `;
        }

        // 2. Hiển thị Flash Sale Section
        const flashSections = document.querySelectorAll('.flash-sale-section, #flashSaleSection');
        flashSections.forEach(section => {
            section.style.display = 'block';
            const titleEl = section.querySelector('.flash-sale-title');
            if (titleEl) {
                titleEl.textContent = `${this.saleTitle} - GIẢM ĐẾN ${this.discountPercent}%`;
            }
            const subtitleEl = section.querySelector('.flash-sale-subtitle');
            if (subtitleEl) {
                subtitleEl.textContent = `Áp dụng mã ${this.voucherCode} khi thanh toán để được giảm ngay ${this.discountPercent}% giá trị đơn hàng`;
            }
        });

        // 3. Hiển thị Banner Countdown Overlay
        const bannerOverlays = document.querySelectorAll('.banner-countdown-overlay');
        bannerOverlays.forEach(overlay => {
            overlay.style.display = 'inline-flex';
        });
    }

    /**
     * Cập nhật thời gian từng giây (WEB1044 Bài 7: Timer & Date Object)
     */
    updateClock() {
        const now = new Date().getTime();
        const distance = this.targetDate.getTime() - now;

        // Xử lý khi hết thời gian Flash Sale
        if (distance <= 0) {
            clearInterval(this.timerInterval);
            localStorage.setItem("flash_sale_active", "false");

            this.containers.forEach(container => {
                if (container) {
                    container.innerHTML = `
                        <div class="countdown-expired">
                            <span class="expired-icon">⚡</span>
                            <strong>Phiên Flash Sale đã kết thúc!</strong>
                            <p>Đang chuẩn bị cho đợt khuyến mãi bùng nổ tiếp theo...</p>
                        </div>
                    `;
                }
            });

            const topBar = document.querySelector('.top-announcement-bar');
            if (topBar) {
                topBar.innerHTML = `⚡ <strong>Phiên Flash Sale đã kết thúc!</strong> Đang chuẩn bị cho đợt khuyến mãi bùng nổ tiếp theo...`;
            }
            return;
        }

        // Tính toán số Ngày, Giờ, Phút, Giây (WEB1044 Bài 1: Toán tử số học & Bài 3: Hàm)
        const days = Math.floor(distance / (1000 * 60 * 60 * 24));
        const hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
        const mins = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
        const secs = Math.floor((distance % (1000 * 60)) / 1000);

        // Cập nhật text trên Top Announcement Bar
        const topCountdownEl = document.getElementById('topAnnouncementCountdown');
        if (topCountdownEl) {
            const pad = (n) => n < 10 ? '0' + n : n;
            topCountdownEl.textContent = `${days > 0 ? days + 'd ' : ''}${pad(hours)}:${pad(mins)}:${pad(secs)}`;
        }

        // Cập nhật đồng bộ trên TOÀN BỘ các đồng hồ có trên giao diện (Cả Hero Banner & Flash Sale)
        this.containers.forEach(container => {
            if (!container) return;
            const daysEl = container.querySelector(".countdown-days, .cd-days, [data-countdown='days']");
            const hoursEl = container.querySelector(".countdown-hours, .cd-hours, #fsHours, [data-countdown='hours']");
            const minsEl = container.querySelector(".countdown-mins, .countdown-minutes, .cd-minutes, #fsMinutes, [data-countdown='minutes']");
            const secsEl = container.querySelector(".countdown-secs, .countdown-seconds, .cd-seconds, #fsSeconds, [data-countdown='seconds']");

            this.renderDigits(daysEl, days);
            this.renderDigits(hoursEl, hours);
            this.renderDigits(minsEl, mins);
            this.renderDigits(secsEl, secs);
        });

        // Hỗ trợ cập nhật trực tiếp widget ID đơn lẻ trên Home (WEB1044 Bài 5: getElementById)
        const fsH = document.getElementById('fsHours');
        const fsM = document.getElementById('fsMinutes');
        const fsS = document.getElementById('fsSeconds');
        if (fsH) this.renderDigits(fsH, hours);
        if (fsM) this.renderDigits(fsM, mins);
        if (fsS) this.renderDigits(fsS, secs);
    }

    /**
     * Render số với hiệu ứng động digit-tick khi nhảy giây (WEB1044 Bài 5 & 7)
     */
    renderDigits(element, value) {
        if (!element) return;
        const formatted = value < 10 ? "0" + value : value.toString();
        if (element.textContent !== formatted) {
            element.textContent = formatted;
            element.classList.add("digit-tick");
            setTimeout(() => element.classList.remove("digit-tick"), 300);
        }
    }

    /**
     * HÀM DÀNH CHO ADMIN: Kích hoạt Flash Sale giảm bao nhiêu %
     * Khi Admin bấm, dữ liệu được ghi vào LocalStorage và cập nhật tức thì trên website
     */
    static applyAdminFlashSale(optionsOrTitle, voucherCode, discountPercent, durationHours) {
        let title = "SIÊU SALE HÈ 2026";
        let voucher = "FLASHSALE50";
        let percent = 50;
        let hours = 24;

        if (typeof optionsOrTitle === "object" && optionsOrTitle !== null) {
            title = optionsOrTitle.title || title;
            voucher = optionsOrTitle.voucherCode || voucher;
            percent = Number(optionsOrTitle.discountPercent) || percent;
            hours = Number(optionsOrTitle.durationHours) || hours;
        } else if (typeof optionsOrTitle === "string") {
            title = optionsOrTitle || title;
            voucher = voucherCode || voucher;
            percent = Number(discountPercent) || percent;
            hours = Number(durationHours) || hours;
        }

        const now = Date.now();
        const targetTime = now + (hours * 3600 * 1000);

        // Lưu trạng thái kích hoạt vào LocalStorage (WEB1044 Bài 8)
        localStorage.setItem("flash_sale_active", "true");
        localStorage.setItem("flash_sale_target_time", targetTime.toString());
        localStorage.setItem("flash_sale_percent", percent.toString());
        localStorage.setItem("flash_sale_voucher", voucher.toUpperCase());
        localStorage.setItem("flash_sale_title", title);

        // Lưu object cấu hình đồng bộ
        const config = {
            active: true,
            title: title,
            voucherCode: voucher.toUpperCase(),
            discountPercent: percent,
            endTime: new Date(targetTime).toISOString()
        };

        if (window.BadmintonStorage) {
            window.BadmintonStorage.set('smash_flash_sale_config', config);
        }

        // Phát sự kiện toàn hệ thống (EventBus)
        if (window.BadmintonEvents) {
            window.BadmintonEvents.emit('FLASH_SALE_CONFIG_UPDATED', config);
        }
        if (window.BadmintonEventBus) {
            window.BadmintonEventBus.publish('FLASH_SALE_CONFIG_UPDATED', config);
        }

        // Thông báo cho Admin (WEB1044 Bài 5)
        if (window.BadmintonToast) {
            window.BadmintonToast.success(
                `Đã kích hoạt Flash Sale: ${title} (Giảm ${percent}% - Mã: ${voucher.toUpperCase()}) trong ${hours} giờ!`,
                'ADMIN FLASH SALE THÀNH CÔNG'
            );
        }

        // Khởi động lại đồng hồ ngay lập tức
        if (window.flashSaleTimer) {
            window.flashSaleTimer.init();
        } else {
            window.flashSaleTimer = new FlashSaleCountdown(".countdown-box");
        }

        return config;
    }

    /**
     * HÀM DÀNH CHO ADMIN: Tắt Flash Sale ngay lập tức
     */
    static stopAdminFlashSale() {
        localStorage.setItem("flash_sale_active", "false");
        localStorage.removeItem("flash_sale_target_time");

        if (window.BadmintonStorage) {
            window.BadmintonStorage.set('smash_flash_sale_config', { active: false });
        }

        if (window.flashSaleTimer) {
            window.flashSaleTimer.hideAllFlashSaleUI();
            if (window.flashSaleTimer.timerInterval) {
                clearInterval(window.flashSaleTimer.timerInterval);
            }
        }

        if (window.BadmintonToast) {
            window.BadmintonToast.info('Đã tắt chương trình Flash Sale trên toàn bộ trang web.', 'QUẢN TRỊ ADMIN');
        }
    }

    /**
     * Static helper cho phép gọi FlashSaleCountdown.init() hoặc BadmintonCountdown.init()
     */
    static init(containersOrSelector = ".countdown-box", options = {}) {
        if (!window.flashSaleTimer) {
            window.flashSaleTimer = new FlashSaleCountdown(containersOrSelector, options);
        } else {
            window.flashSaleTimer.init();
        }
        return window.flashSaleTimer;
    }
}

// Khởi chạy khi DOM sẵn sàng - Tự động đồng bộ và kiểm tra quyền hiển thị
document.addEventListener("DOMContentLoaded", () => {
    window.flashSaleTimer = new FlashSaleCountdown(".countdown-box");

    // Lắng nghe sự kiện cập nhật cấu hình từ Admin
    if (window.BadmintonEvents) {
        window.BadmintonEvents.on('FLASH_SALE_CONFIG_UPDATED', () => {
            if (window.flashSaleTimer) window.flashSaleTimer.init();
        });
    }
    if (window.BadmintonEventBus) {
        window.BadmintonEventBus.subscribe('FLASH_SALE_CONFIG_UPDATED', () => {
            if (window.flashSaleTimer) window.flashSaleTimer.init();
        });
    }
});

// Expose ra window để các module khác tương tác
if (typeof window !== "undefined") {
    window.FlashSaleCountdown = FlashSaleCountdown;
    window.BadmintonCountdown = FlashSaleCountdown;
    window.BadmintonCountdown.init = FlashSaleCountdown.init;
}
