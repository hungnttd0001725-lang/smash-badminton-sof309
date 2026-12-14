/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: ADMIN MANAGEMENT
 * File: admin.js (WEB1044 - Tổng hợp 8 bài: DOM, Event, AJAX, Storage, Array Functions)
 * MÔ TẢ: Xử lý logic bảng điều khiển quản trị, áp dụng mã Flash Sale,
 *        duyệt đơn hàng, thống kê số liệu và quản trị sản phẩm thời gian thực.
 * ==============================================================================
 */

(function (window, document) {
    'use strict';

    class AdminDashboardManager {
        constructor() {
            this.orders = [];
            this.products = [];
            this.init();
        }

        init() {
            this._setupFlashSaleControls();
            this._setupQuickOrderActions();
            this._setupProductSearchFilter();
            this._setupMetricsCalculator();
        }

        /**
         * Xử lý Admin áp dụng Flash Sale và mã giảm giá trên toàn hệ thống
         */
        _setupFlashSaleControls() {
            const form = document.getElementById('adminFlashSaleForm') || document.querySelector('.js-flash-sale-form');
            if (!form) return;

            form.addEventListener('submit', (e) => {
                e.preventDefault();

                const titleInput = form.querySelector('[name="saleTitle"], #flashSaleTitle');
                const voucherInput = form.querySelector('[name="voucherCode"], #flashSaleVoucher');
                const percentInput = form.querySelector('[name="discountPercent"], #flashSalePercent');
                const hoursInput = form.querySelector('[name="durationHours"], #flashSaleHours');

                const title = titleInput ? titleInput.value.trim() : 'SIÊU SALE CẦU LÔNG 2026';
                const voucher = voucherInput ? voucherInput.value.trim() : 'BADMINTON50';
                const percent = percentInput ? Number(percentInput.value) : 30;
                const hours = hoursInput ? Number(hoursInput.value) : 24;

                if (!voucher) {
                    if (window.BadmintonToast) {
                        window.BadmintonToast.warning('Vui lòng nhập mã giảm giá Flash Sale!', 'LỖI BIỂU MẪU');
                    }
                    return;
                }

                // Kích hoạt Countdown trên toàn hệ thống
                if (window.FlashSaleCountdown) {
                    window.FlashSaleCountdown.applyAdminFlashSale({
                        title: title,
                        voucherCode: voucher,
                        discountPercent: percent,
                        durationHours: hours
                    });
                }
            });

            // Nút dừng Flash Sale ngay lập tức
            const stopBtn = document.getElementById('btnStopFlashSale') || document.querySelector('.js-stop-flash-sale');
            if (stopBtn) {
                stopBtn.addEventListener('click', (e) => {
                    e.preventDefault();
                    if (window.FlashSaleCountdown) {
                        window.FlashSaleCountdown.stopAdminFlashSale();
                    }
                });
            }
        }

        /**
         * Duyệt đơn hàng nhanh, đổi trạng thái qua AJAX / Fetch API (WEB1044 Bài 8)
         */
        _setupQuickOrderActions() {
            document.addEventListener('click', async (e) => {
                const actionBtn = e.target.closest('[data-admin-action]');
                if (!actionBtn) return;

                const action = actionBtn.getAttribute('data-admin-action');
                const orderId = actionBtn.getAttribute('data-order-id');

                if (action === 'approve-order') {
                    e.preventDefault();
                    await this.updateOrderStatus(orderId, 'DA_XAC_NHAN', actionBtn);
                } else if (action === 'ship-order') {
                    e.preventDefault();
                    await this.updateOrderStatus(orderId, 'DANG_GIAO', actionBtn);
                } else if (action === 'cancel-order') {
                    e.preventDefault();
                    if (confirm(`Bạn có chắc chắn muốn hủy đơn hàng #${orderId}?`)) {
                        await this.updateOrderStatus(orderId, 'DA_HUY', actionBtn);
                    }
                }
            });
        }

        async updateOrderStatus(orderId, newStatus, btnElement) {
            try {
                if (btnElement) {
                    btnElement.disabled = true;
                    btnElement.innerHTML = `<span class="spinner-border spinner-border-sm me-1"></span> Đang xử lý...`;
                }

                const response = await fetch('/admin/orders', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: new URLSearchParams({
                        action: 'updateStatus',
                        orderId: orderId,
                        status: newStatus
                    })
                });

                if (response.ok) {
                    if (window.BadmintonToast) {
                        window.BadmintonToast.success(`Đã cập nhật đơn hàng #${orderId} sang trạng thái: ${newStatus}`, 'QUẢN TRỊ ĐƠN HÀNG');
                    }

                    // Cập nhật DOM trực tiếp (DOM Manipulation - Bài 5)
                    const row = btnElement ? btnElement.closest('tr') : null;
                    if (row) {
                        const statusBadge = row.querySelector('.order-status-badge');
                        if (statusBadge) {
                            statusBadge.className = `order-status-badge badge bg-${newStatus === 'DA_HUY' ? 'danger' : 'success'}`;
                            statusBadge.textContent = newStatus;
                        }
                    }
                }
            } catch (err) {
                console.error('[Admin] Error updating status:', err);
                if (window.BadmintonToast) {
                    window.BadmintonToast.error('Không thể cập nhật trạng thái đơn hàng.', 'LỖI HỆ THỐNG');
                }
            } finally {
                if (btnElement) btnElement.disabled = false;
            }
        }

        /**
         * Tìm kiếm & lọc nhanh sản phẩm trong bảng admin không cần tải lại trang (WEB1044 Bài 5 & 6)
         */
        _setupProductSearchFilter() {
            const searchInput = document.getElementById('adminProductSearchInput');
            if (!searchInput) return;

            searchInput.addEventListener('input', (e) => {
                const keyword = e.target.value.toLowerCase().trim();
                const tableRows = document.querySelectorAll('.admin-product-table tbody tr');

                tableRows.forEach(row => {
                    const text = row.innerText.toLowerCase();
                    row.style.display = text.includes(keyword) ? '' : 'none';
                });
            });
        }

        /**
         * Thống kê số liệu doanh thu sử dụng Array Functions (map, filter, reduce - Bài 2 & 3)
         */
        _setupMetricsCalculator() {
            const priceCells = document.querySelectorAll('.revenue-metric-cell');
            if (!priceCells || priceCells.length === 0) return;

            const values = Array.from(priceCells).map(cell => {
                const raw = cell.textContent.replace(/[^\d]/g, '');
                return Number(raw) || 0;
            });

            const totalRevenue = values.reduce((acc, curr) => acc + curr, 0);
            const totalEl = document.getElementById('adminTotalRevenueDisplay');
            if (totalEl) {
                totalEl.textContent = new Intl.NumberFormat('vi-VN').format(totalRevenue) + ' đồng';
            }
        }
        /**
         * Áp dụng Flash Sale trực tiếp từ code/console
         */
        static applyFlashSale(title, voucher, percent, hours) {
            if (typeof FlashSaleCountdown !== 'undefined' && FlashSaleCountdown.applyAdminFlashSale) {
                return FlashSaleCountdown.applyAdminFlashSale(title, voucher, percent, hours);
            }
            return false;
        }

        applyFlashSale(title, voucher, percent, hours) {
            return AdminDashboardManager.applyFlashSale(title, voucher, percent, hours);
        }

        static stopFlashSale() {
            if (typeof FlashSaleCountdown !== 'undefined' && FlashSaleCountdown.stopAdminFlashSale) {
                return FlashSaleCountdown.stopAdminFlashSale();
            }
            return false;
        }

        stopFlashSale() {
            return AdminDashboardManager.stopFlashSale();
        }
    }

    if (typeof window !== 'undefined') {
        window.AdminDashboardManager = AdminDashboardManager;
        window.AdminFlashSaleManager = AdminDashboardManager;
        document.addEventListener('DOMContentLoaded', () => {
            window.BadmintonAdmin = new AdminDashboardManager();
        });
    }

})(window, document);
