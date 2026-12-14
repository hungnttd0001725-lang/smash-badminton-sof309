/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: CUSTOMER DEBT
 * File: debt.js (WEB1044 - Bài 2, 3, 5: Tính toán số dư nợ, Thao tác DOM)
 * MÔ TẢ: Quản lý công nợ khách hàng, đối chiếu hóa đơn điện tử, tính hạn mức
 *        và cảnh báo công nợ quá hạn trực quan bằng JavaScript.
 * ==============================================================================
 */

(function (window, document) {
    'use strict';

    class CustomerDebtManager {
        constructor() {
            this.debtLimit = 20000000; // 20 Triệu VND
            this.init();
        }

        init() {
            this._calculateTotalDebt();
            this._setupDebtPaymentModal();
        }

        _calculateTotalDebt() {
            const debtCells = document.querySelectorAll('.debt-amount-cell, [data-debt]');
            if (!debtCells || debtCells.length === 0) return;

            const amounts = Array.from(debtCells).map(cell => {
                const val = cell.getAttribute('data-debt') || cell.textContent.replace(/[^\d]/g, '');
                return Number(val) || 0;
            });

            const totalDebt = amounts.reduce((sum, curr) => sum + curr, 0);
            const displayEl = document.getElementById('totalDebtSummaryDisplay');
            if (displayEl) {
                displayEl.textContent = new Intl.NumberFormat('vi-VN').format(totalDebt) + ' đồng';
            }

            // Thanh tiến trình hạn mức nợ
            const progressEl = document.getElementById('debtLimitProgressBar');
            if (progressEl) {
                const percent = Math.min(100, Math.round((totalDebt / this.debtLimit) * 100));
                progressEl.style.width = percent + '%';
                progressEl.className = `progress-bar ${percent > 80 ? 'bg-danger' : percent > 50 ? 'bg-warning' : 'bg-success'}`;
            }
        }

        _setupDebtPaymentModal() {
            const payForm = document.getElementById('debtPaymentForm');
            if (!payForm) return;

            payForm.addEventListener('submit', (e) => {
                const amountInput = payForm.querySelector('[name="paymentAmount"]');
                const amount = Number(amountInput?.value) || 0;

                if (amount <= 0) {
                    e.preventDefault();
                    if (window.BadmintonToast) window.BadmintonToast.warning('Vui lòng nhập số tiền thanh toán hợp lệ lớn hơn 0 đồng.', 'THANH TOÁN CÔNG NỢ');
                }
            });
        }
    }

    if (typeof window !== 'undefined') {
        window.CustomerDebtManager = CustomerDebtManager;
        document.addEventListener('DOMContentLoaded', () => {
            window.BadmintonDebt = new CustomerDebtManager();
        });
    }

})(window, document);
